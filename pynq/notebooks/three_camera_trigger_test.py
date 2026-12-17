"""Hardware-trigger test: both FLIRs at 60 fps + Femto Bolt depth at 30 fps.

preview():  all three shown at 1 fps (left FLIR | Femto depth | right FLIR), frames counted at full rate.
record(n):  no preview: the first n triggered frames of each FLIR, plus the Femto depth frames that arrive
            in the same window, go into RAM allocated before the trigger starts, and are written to disk
            only after the PWM stops. Output (recordings/<date_time>/ unless out_dir is given):
              left.npy, right.npy (n, H, W) uint8 Mono8; femto.npy (m, 720, 1280) uint16 depth aligned to color
              <name>_timestamps.csv: frame_id, device_ts, host_monotonic_ns, pulse_monotonic_ns (one row per frame)
              meta.json: rates, exposure, depth scale (mm per unit), dropped counts, clock units/offset
            Left and right row i come from the same trigger pulse only if neither dropped a frame:
            pair them by frame_id (it counts every pulse the camera saw).

FPGA design: xmutil app "app_trigger", built from kr_bd_wrapper_trigger.xsa (vivado/kr260, pins in kria260.xdc).
  axi_timer_0 @ 0x8001_0000, 100 MHz: pwm0 -> FLIR left (PMOD1 H12) + right (PMOD1 D10) -> camera Line3
  axi_timer_2 @ 0x8004_0000, 100 MHz: pwm0 -> ToF (PMOD2 J11)
  (axi_timer_1 @ 0x8003_0000 captures the exposure-active lines; not used here)
The Femto Bolt sits on the NUC; its depth (aligned to the color camera, 1280x720 Y16) arrives over TCP
from bolt_sender (branch kr260_nuc of KriaKR260_ROS2). The ToF pulse goes to the Bolt's sync port VSYNC_IN:
with `bolt_sender --secondary` the Bolt captures one depth frame per pulse (so nothing arrives before the
PWM starts); without it the Bolt free-runs at ~30 fps and only the host timestamps relate it to the FLIRs.
Femto VSYNC_IN is 1.8 V unless SYNC_VCC (sync port pin 1) is fed 3.3 V: the PMOD drives 3.3 V.

Do NOT load it with pynq.Overlay: on this board that hangs the PL/PS (see depth_kernel_test.ipynb).
Load it the same way as app_test_depth, then run the notebook three_camera_trigger_test.ipynb
(Jupyter runs as root, which /dev/mem needs):
  KR260 terminal: sudo rmmod zocl; sudo rmdir /sys/kernel/config/device-tree/overlays/pynq 2>/dev/null
                  sudo xmutil unloadapp && sudo xmutil loadapp app_trigger && sudo modprobe zocl
  NUC:   ~/KriaKR260_ROS2/bolt_stream/build/bolt_sender --secondary --fps <tof_hz>   (stop bolt_receiver: same port)
  Stop preview: interrupt the kernel (stops the PWM and releases the cameras). record() stops by itself.
Afterwards, to get the FLIR FPGA pipeline back, load app_test_depth the same way.
app_trigger = /lib/firmware/xilinx/app_trigger/{app_trigger.bit.bin, app_trigger.dtbo, shell.json}
  (copy in app_trigger/ next to this file):
  bit.bin: bootgen -arch zynqmp -process_bitstream bin on the .bit inside the xsa;
  dtbo:    app_test_depth.dtbo with firmware-name changed (same PS clocks 99.999 MHz, AFI, intc, zocl).
"""
import contextlib
import json
import os
import socket
import struct
import threading
import mmap
import time

import cv2
import numpy as np
import PySpin

APP = "app_trigger"
OVERLAYS = "/sys/kernel/config/device-tree/overlays"
FLIR_TIMER, TOF_TIMER = 0x80010000, 0x80040000  # axi_timer_0, axi_timer_2 (Vivado address editor)
FLIRS = {"left": "19516901", "right": "19516894"}
ORDER = ("left", "femto", "right")  # as mounted: Femto between the FLIRs
FLIR_HZ, TOF_HZ = 60, 30  # defaults; preview() and record() take flir_hz / tof_hz
TOF_RATES = (5, 15, 25, 30)  # Femto Bolt depth modes; VSYNC_IN must pulse at exactly the stream rate (Orbbec)
PULSE_S = 100e-6          # FLIR trigger pulse width; FLIR triggers on the rising edge
TOF_PULSE_S = 2e-3        # Femto VSYNC_IN: rising edge, high > 1 ms (Orbbec Femto Bolt sync docs)
EXPOSURE_US = 5000.0      # < 16.6 ms, or 60 fps is impossible
TIMER_CLK_HZ = 99_999_000  # clk_wiz_0 clk_out1 (kr_bd.hwh FREQ_HZ)
PORT = 5600
FEMTO_SHAPE = (720, 1280)  # bolt_sender: depth aligned to the 1280x720 color camera
HEADER = struct.Struct("<IIQQfI4I4I")  # bolt_stream protocol.cpp WireHeader
MAGIC, VERSION, MAX_IMAGE_BYTES = 0x31465342, 1, 64 << 20
assert HEADER.size == 64


class MMIO:
    """32-bit register access through /dev/mem (the access path proven on this board)."""

    def __init__(self, base, size=0x10000):
        fd = os.open("/dev/mem", os.O_RDWR | os.O_SYNC)
        self.m = mmap.mmap(fd, size, offset=base)
        os.close(fd)

    def write(self, off, val):
        struct.pack_into("<I", self.m, off, val)

    def read(self, off):
        return struct.unpack_from("<I", self.m, off)[0]


def require_app():
    # Touching 0x8001_0000.. without this design in the PL hangs the AXI bus and the whole board.
    loaded = os.listdir(OVERLAYS) if os.path.isdir(OVERLAYS) else []
    assert any(d.startswith(APP) for d in loaded), f"load {APP} with xmutil first (loaded: {loaded})"


def pwm_counts(hz, high_s, clk_hz=TIMER_CLK_HZ):
    # AXI Timer PG079, PWM mode counting down: period = (TLR0 + 2) / clk, high time = (TLR1 + 2) / clk.
    tlr0, tlr1 = round(clk_hz / hz) - 2, round(clk_hz * high_s) - 2
    assert 0 < tlr1 < tlr0 < 2**32
    return tlr0, tlr1


assert pwm_counts(60, 100e-6) == (1_666_648, 9_998)  # 60 Hz: 16.667 ms period, 100 us high


def start_pwm(mmio, hz, high_s=PULSE_S):
    UDT, GENT, ARHT, LOAD, PWM, ENALL = 1 << 1, 1 << 2, 1 << 4, 1 << 5, 1 << 9, 1 << 10
    tlr0, tlr1 = pwm_counts(hz, high_s)
    mmio.write(0x00, 0)          # TCSR0: stop
    mmio.write(0x10, 0)          # TCSR1
    mmio.write(0x04, tlr0)       # TLR0: period
    mmio.write(0x14, tlr1)       # TLR1: high time
    mmio.write(0x00, LOAD)
    mmio.write(0x10, LOAD)
    mode = UDT | GENT | ARHT | PWM
    mmio.write(0x10, mode)
    mmio.write(0x00, mode | ENALL)  # ENALL starts both counters together


def stop_pwm(mmio):
    mmio.write(0x00, 0)
    mmio.write(0x10, 0)


def stop_after_pulse(mmio):
    """Stop the PWM and return the CLOCK_MONOTONIC ns of its last pulse (rising edge).

    In PWM mode the output goes high when timer 0 reloads (PG079), and TCR0 (0x08) counts down from TLR0 since.
    """
    tlr0 = mmio.read(0x04)
    while True:
        t = time.monotonic_ns()
        c = mmio.read(0x08)
        if c > TIMER_CLK_HZ // 1000:  # > 1 ms to the next pulse: stopping now cannot let one more through
            stop_pwm(mmio)
            return t - (tlr0 - c) * 10**9 // TIMER_CLK_HZ
        time.sleep(0.002)


def period_ns(hz):
    return round(TIMER_CLK_HZ / hz) * 1e9 / TIMER_CLK_HZ  # (TLR0 + 2) clocks, see pwm_counts


class Stream:
    """Preview: counts frames at full rate and keeps a copy of the newest one when asked (1 per second)."""

    def __init__(self):
        self.frames, self.dropped, self.latest, self.want, self.scale = 0, 0, None, True, 1.0
        self.connected = False
        self.lock = threading.Lock()

    def put(self, fid, dev_ts, host_ns, img):
        self.frames += 1
        if self.want:
            img = img.copy()
            with self.lock:
                self.latest, self.want = img, False

    def take(self):
        with self.lock:
            img, self.want = self.latest, True
        return img


class Recorder:
    """Record: copies the first n frames into RAM allocated up front (no disk I/O, no preview while recording)."""

    def __init__(self, n, shape, dtype, armed=True):
        self.img = np.empty((n, *shape), dtype)
        self.img.fill(0)  # touch every page now, not as page faults during recording
        self.ts = np.zeros((n, 3), np.int64)  # frame_id, device_ts, host_monotonic_ns
        self.frames, self.dropped, self.seen, self.scale, self.connected = 0, 0, 0, 1.0, False
        self.last_fid = None  # newest frame id, also after the buffer is full: anchors the pulse times
        self.armed, self.done = armed, threading.Event()

    def put(self, fid, dev_ts, host_ns, img):
        self.seen += 1
        self.last_fid = fid
        i = self.frames
        if not self.armed or i == len(self.img):
            return
        self.img[i] = img
        self.ts[i] = fid, dev_ts, host_ns
        self.frames = i + 1
        if self.frames == len(self.img):
            self.done.set()

    def pulses(self, last_pulse_ns, period):
        # Each frame id counts one trigger pulse, and the newest frame came from the last pulse before the stop.
        return last_pulse_ns - np.rint((self.last_fid - self.ts[:self.frames, 0]) * period).astype(np.int64)

    def save(self, path, pulse_ns):
        np.save(path + ".npy", self.img[:self.frames])
        np.savetxt(path + "_timestamps.csv", np.column_stack([self.ts[:self.frames], pulse_ns]), fmt="%d",
                   delimiter=",", header="frame_id,device_ts,host_monotonic_ns,pulse_monotonic_ns", comments="")


_r = Recorder(2, (1,), np.uint8)
for _k in range(3):
    _r.put(_k, 10 * _k, 100 * _k, np.array([_k], np.uint8))
assert _r.frames == 2 and _r.done.is_set() and _r.img[1, 0] == 1 and list(_r.ts[1]) == [1, 10, 100]
assert _r.last_fid == 2 and list(_r.pulses(1000, 100.0)) == [800, 900]  # ids 0, 1 were 2 and 1 pulses before id 2
del _r, _k


def setup_flir(cam):
    cam.Init()
    if cam.IsStreaming():  # left running by a crashed process
        cam.EndAcquisition()
    cam.TriggerMode.SetValue(PySpin.TriggerMode_Off)  # trigger settings only change while off
    cam.AcquisitionMode.SetValue(PySpin.AcquisitionMode_Continuous)
    lim = cam.DeviceLinkThroughputLimit  # same 90 MB/s cap as flir_camera_utils.hpp
    lim.SetValue(min(max(90_000_000, lim.GetMin()), lim.GetMax()) // max(lim.GetInc(), 1) * max(lim.GetInc(), 1))
    cam.PixelFormat.SetValue(PySpin.PixelFormat_Mono8)
    cam.ExposureAuto.SetValue(PySpin.ExposureAuto_Off)
    cam.ExposureTime.SetValue(EXPOSURE_US)
    cam.GainAuto.SetValue(PySpin.GainAuto_Continuous)
    cam.AcquisitionFrameRateEnable.SetValue(False)  # the FPGA pulse sets the rate
    cam.TriggerSelector.SetValue(PySpin.TriggerSelector_FrameStart)
    cam.TriggerSource.SetValue(PySpin.TriggerSource_Line3)
    cam.TriggerActivation.SetValue(PySpin.TriggerActivation_RisingEdge)
    cam.TriggerOverlap.SetValue(PySpin.TriggerOverlap_ReadOut)
    cam.TriggerMode.SetValue(PySpin.TriggerMode_On)
    cam.BeginAcquisition()


def flir_loop(cam, s, run):
    last_id = None
    while run.is_set():
        try:
            img = cam.GetNextImage(1000)
        except PySpin.SpinnakerException:  # no trigger for 1 s
            continue
        host_ns = time.monotonic_ns()
        if img.IsIncomplete():
            s.dropped += 1
        else:
            fid = img.GetFrameID()
            if last_id is not None and fid > last_id + 1:
                s.dropped += fid - last_id - 1
            last_id = fid
            s.put(fid, img.GetTimeStamp(), host_ns, img.GetNDArray())
        img.Release()


def recv_exact(conn, buf):
    view, got = memoryview(buf), 0
    while got < len(buf):
        n = conn.recv_into(view[got:])
        if n == 0:
            raise ConnectionError("sender closed")
        got += n


def femto_loop(s, run):
    srv = socket.socket()
    srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    srv.bind(("", PORT))
    srv.listen(1)
    srv.settimeout(1.0)
    hdr = bytearray(HEADER.size)
    last_seq = None
    while run.is_set():
        try:
            conn, _ = srv.accept()
        except socket.timeout:
            continue
        conn.settimeout(2.0)
        s.connected = True
        try:
            while run.is_set():
                recv_exact(conn, hdr)
                magic, ver, seq, ts, scale, _, df, dw, dh, dn, cf, cw, chh, cn = HEADER.unpack(hdr)
                if magic != MAGIC or ver != VERSION or dn > MAX_IMAGE_BYTES or cn > MAX_IMAGE_BYTES \
                        or dn != dw * dh * 2:
                    raise ConnectionError("bad header")
                depth = bytearray(dn)
                recv_exact(conn, depth)
                if cn:
                    recv_exact(conn, bytearray(cn))  # color: not sent by the current sender
                host_ns = time.monotonic_ns()
                if last_seq is not None and seq > last_seq + 1:
                    s.dropped += seq - last_seq - 1
                last_seq = seq
                s.scale = scale
                s.put(seq, ts, host_ns, np.frombuffer(depth, np.uint16).reshape(dh, dw))
        except (ConnectionError, socket.timeout):
            pass
        conn.close()
    srv.close()


@contextlib.contextmanager
def rig(make_streams, flir_hz=FLIR_HZ, tof_hz=TOF_HZ):
    """Arms both FLIRs on the FPGA trigger and listens for the Femto.

    Yields (streams, start); start() switches the PWM on. Always stops the PWM and releases the cameras.
    """
    require_app()
    assert 0 < flir_hz <= 60, "FLIR trigger rate: up to 60 Hz (5 ms exposure + readout)"
    assert tof_hz in TOF_RATES, f"Femto rate must be one of {TOF_RATES} and match bolt_sender --fps"
    flir_timer, tof_timer = MMIO(FLIR_TIMER), MMIO(TOF_TIMER)
    system = PySpin.System.GetInstance()
    cam_list = system.GetCameras()
    cams = {}
    for c in cam_list:
        serial = c.TLDevice.DeviceSerialNumber.GetValue()
        for side, want in FLIRS.items():
            if serial == want:
                cams[side] = c
    assert set(cams) == set(FLIRS), f"FLIRs found: {sorted(cams)}"
    run = threading.Event()
    run.set()
    threads = []
    try:
        for side in FLIRS:
            setup_flir(cams[side])
        streams = make_streams(cams)  # after Init: needs the camera image size
        threads = [threading.Thread(target=flir_loop, args=(cams[k], streams[k], run), daemon=True)
                   for k in FLIRS]
        threads.append(threading.Thread(target=femto_loop, args=(streams["femto"], run), daemon=True))
        for t in threads:
            t.start()

        def start():  # cameras are armed: start the pulses
            start_pwm(flir_timer, flir_hz)
            start_pwm(tof_timer, tof_hz, TOF_PULSE_S)

        def stop():  # -> CLOCK_MONOTONIC ns of the last pulse of each timer
            return {"flir": stop_after_pulse(flir_timer), "tof": stop_after_pulse(tof_timer)}
        yield streams, start, stop
    finally:
        stop_pwm(flir_timer)
        stop_pwm(tof_timer)
        run.clear()
        for t in threads:
            t.join(timeout=3)
        for c in cams.values():
            if c.IsStreaming():
                c.EndAcquisition()
            c.TriggerMode.SetValue(PySpin.TriggerMode_Off)
            c.DeInit()
        c = None  # PySpin: drop every camera reference before ReleaseInstance
        cams.clear()
        cam_list.Clear()
        system.ReleaseInstance()


def tile(imgs, scale, lines):
    h = 512
    out = []
    for k in ORDER:
        img = imgs[k]
        if k != "femto":
            img = cv2.resize(img, (640, h)) if img is not None else np.zeros((h, 640), np.uint8)
            out.append(cv2.cvtColor(img, cv2.COLOR_GRAY2BGR))
        elif img is not None:
            mm = img.astype(np.float32) * scale
            vis = cv2.applyColorMap(np.clip(mm / 5000 * 255, 0, 255).astype(np.uint8), cv2.COLORMAP_JET)
            vis[img == 0] = 0  # no depth: black
            vis = cv2.resize(vis, (640, 360))  # 16:9
            out.append(cv2.copyMakeBorder(vis, (h - 360) // 2, h - 360 - (h - 360) // 2, 0, 0,
                                          cv2.BORDER_CONSTANT))
        else:
            out.append(np.zeros((h, 640, 3), np.uint8))
    out = np.hstack(out)
    for i, text in enumerate(lines):
        cv2.putText(out, text, (10 + 640 * i, 30), cv2.FONT_HERSHEY_SIMPLEX, 0.8, (0, 255, 0), 2)
    return out


def make_display():
    import ipywidgets
    from IPython.display import display
    img_w = ipywidgets.Image(format="jpeg")
    text_w = ipywidgets.Label()
    display(ipywidgets.VBox([ipywidgets.Label("left FLIR | Femto depth (0-5 m, black = no depth) | right FLIR"),
                             img_w, text_w]))

    def show(img, text):
        img_w.value = cv2.imencode(".jpg", img)[1].tobytes()
        text_w.value = text
    return show


def preview(flir_hz=FLIR_HZ, tof_hz=TOF_HZ):
    """Trigger the FLIRs at flir_hz and the Femto at tof_hz (bolt_sender --secondary --fps tof_hz); show at 1 fps."""
    show = make_display()
    with rig(lambda cams: {k: Stream() for k in ORDER}, flir_hz, tof_hz) as (streams, start, _):
        start()
        print(f"PWM on: FLIR {flir_hz} Hz, ToF {tof_hz} Hz. Kernel > Interrupt to stop.")
        last = {k: 0 for k in streams}
        t0 = time.monotonic()
        try:
            while True:
                time.sleep(1.0)
                dt, t0 = time.monotonic() - t0, time.monotonic()
                fps = {k: (s.frames - last[k]) / dt for k, s in streams.items()}
                last = {k: s.frames for k, s in streams.items()}
                lines = [f"{k} {fps[k]:.1f} fps, dropped {streams[k].dropped}" for k in ORDER]
                show(tile({k: streams[k].take() for k in ORDER}, streams["femto"].scale, lines),
                     " | ".join(lines))
        except KeyboardInterrupt:
            pass


def available_bytes():
    with open("/proc/meminfo") as f:
        return next(int(line.split()[1]) * 1024 for line in f if line.startswith("MemAvailable:"))


def record(n=300, out_dir=None, flir_hz=FLIR_HZ, tof_hz=TOF_HZ):
    """Record the first n triggered frames of each FLIR (n / flir_hz s) and the Femto frames in that window."""
    out_dir = out_dir or os.path.join("recordings", time.strftime("%Y%m%d_%H%M%S"))
    n_femto = n * tof_hz // flir_hz + 30  # Femto frames in the same window; margin for jitter

    def make(cams):
        shapes = {k: (cams[k].Height.GetValue(), cams[k].Width.GetValue()) for k in FLIRS}
        need = sum(n * h * w for h, w in shapes.values()) + n_femto * FEMTO_SHAPE[0] * FEMTO_SHAPE[1] * 2
        avail = available_bytes()
        assert need < avail - (512 << 20), f"needs {need >> 20} MB RAM, {avail >> 20} MB free: record fewer frames"
        rec = {k: Recorder(n, shapes[k], np.uint8) for k in FLIRS}
        rec["femto"] = Recorder(n_femto, FEMTO_SHAPE, np.uint16, armed=False)
        return rec

    with rig(make, flir_hz, tof_hz) as (rec, start, stop):
        t = time.monotonic()
        while not rec["femto"].connected:  # not frames: a secondary Femto sends none before the pulses
            assert time.monotonic() - t < 15, "no Femto connection: start bolt_sender on the NUC"
            time.sleep(0.05)
        time.sleep(0.5)  # a free-running Femto: let the connect-time backlog pass
        rec["femto"].dropped = 0  # count only drops inside the recording
        wall_minus_mono = time.time_ns() - time.monotonic_ns()
        rec["femto"].armed = True
        start()
        for k in FLIRS:
            assert rec[k].done.wait(n / flir_hz + 5), f"{k}: only {rec[k].frames}/{n} frames (trigger wiring?)"
        last_pulse = stop()
        time.sleep(0.5)  # frames still in flight from the last pulses
        rec["femto"].armed = False
        dropped = {k: r.dropped for k, r in rec.items()}
    os.makedirs(out_dir)
    delay_ms = {}
    for k, r in rec.items():
        if k == "femto":  # keeps capturing on its own clock after the pulses stop: the newest frame is no anchor
            r.save(os.path.join(out_dir, k), np.full(r.frames, -1, np.int64))
            continue
        pulse = r.pulses(last_pulse["flir"], period_ns(flir_hz))
        r.save(os.path.join(out_dir, k), pulse)
        d = (r.ts[:r.frames, 2] - pulse) / 1e6
        delay_ms[k] = {"median": round(float(np.median(d)), 2), "min": round(float(d.min()), 2),
                       "max": round(float(d.max()), 2)}
    meta = {
        "flir_hz": flir_hz, "tof_hz": tof_hz, "exposure_us": EXPOSURE_US,
        "frames": {k: r.frames for k, r in rec.items()}, "dropped": dropped,
        "femto_depth_scale_mm": rec["femto"].scale,
        "device_ts_units": {"left": "ns, camera clock", "right": "ns, camera clock", "femto": "us, device clock"},
        "host_clock": "KR260 CLOCK_MONOTONIC ns; add realtime_minus_monotonic_ns for Unix time",
        "realtime_minus_monotonic_ns": wall_minus_mono,
        "pulse_to_host_delay_ms": delay_ms,
        "pulse_monotonic_ns": "FLIR: rising edge of the trigger pulse that made the frame (KR260 clock), from the "
                              "timer counter at stop and the frame ids (checked against the camera clock: frame "
                              "timestamp = pulse + 5.03 ms). Femto: -1, unknown (it keeps capturing after the "
                              "pulses stop, so frame ids do not map to pulses; measured ~100-130 ms pulse->KR260)",
    }
    with open(os.path.join(out_dir, "meta.json"), "w") as f:
        json.dump(meta, f, indent=1)
    print(f"saved {out_dir}: frames {meta['frames']}, dropped {dropped}")
    print(f"delay from trigger pulse to frame in this process, ms: {delay_ms}")
    return out_dir
