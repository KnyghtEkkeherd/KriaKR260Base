"""Hardware-trigger test: both FLIRs at 60 fps + Femto Bolt depth at 30 fps, all three shown at 1 fps.

FPGA design: xmutil app "app_trigger", built from kr_bd_wrapper_trigger.xsa (vivado/kr260, pins in kria260.xdc).
  axi_timer_0 @ 0x8001_0000, 100 MHz: pwm0 -> FLIR left (PMOD1 H12) + right (PMOD1 D10) -> camera Line3
  axi_timer_2 @ 0x8004_0000, 100 MHz: pwm0 -> ToF (PMOD2 J11)
  (axi_timer_1 @ 0x8003_0000 captures the exposure-active lines; not used here)
The Femto Bolt sits on the NUC; its depth (aligned to the color camera, 1280x720 Y16) arrives over TCP
from bolt_sender (branch kr260_nuc of KriaKR260_ROS2). The ToF pulse is generated, but the Bolt only
follows it if bolt_sender puts it in a hardware-sync mode; today it free-runs at 30 fps.

Do NOT load it with pynq.Overlay: on this board that hangs the PL/PS (see depth_kernel_test.ipynb).
Load it the same way as app_test_depth, then run the notebook three_camera_trigger_test.ipynb
(Jupyter runs as root, which /dev/mem needs):
  KR260 terminal: sudo rmmod zocl; sudo rmdir /sys/kernel/config/device-tree/overlays/pynq 2>/dev/null
                  sudo xmutil unloadapp && sudo xmutil loadapp app_trigger && sudo modprobe zocl
  NUC:   ~/KriaKR260_ROS2/bolt_stream/build/bolt_sender   (stop bolt_receiver: it uses the same port)
  Stop: interrupt the kernel (stops the PWM and releases the cameras).
Afterwards, to get the FLIR FPGA pipeline back, load app_test_depth the same way.
app_trigger = /lib/firmware/xilinx/app_trigger/{app_trigger.bit.bin, app_trigger.dtbo, shell.json}:
  bit.bin: bootgen -arch zynqmp -process_bitstream bin on the .bit inside the xsa;
  dtbo:    app_test_depth.dtbo with firmware-name changed (same PS clocks 99.999 MHz, AFI, intc, zocl).
"""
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
FLIR_HZ, TOF_HZ = 60, 30
PULSE_S = 100e-6          # trigger pulse width; FLIR triggers on the rising edge
EXPOSURE_US = 5000.0      # < 16.6 ms, or 60 fps is impossible
TIMER_CLK_HZ = 99_999_000  # clk_wiz_0 clk_out1 (kr_bd.hwh FREQ_HZ)
PORT = 5600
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


class Stream:
    """Counts frames at full rate and keeps a copy of the newest one when asked (1 per second)."""

    def __init__(self, name):
        self.name, self.frames, self.dropped, self.latest, self.want = name, 0, 0, None, True
        self.lock = threading.Lock()

    def offer(self, make_copy):
        self.frames += 1
        if self.want:
            img = make_copy()
            with self.lock:
                self.latest, self.want = img, False

    def take(self):
        with self.lock:
            img, self.want = self.latest, True
        return img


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
        if img.IsIncomplete():
            s.dropped += 1
        else:
            fid = img.GetFrameID()
            if last_id is not None and fid > last_id + 1:
                s.dropped += fid - last_id - 1
            last_id = fid
            s.offer(lambda: img.GetNDArray().copy())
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
        try:
            while run.is_set():
                recv_exact(conn, hdr)
                magic, ver, seq, ts, scale, _, df, dw, dh, dn, cf, cw, chh, cn = HEADER.unpack(hdr)
                if magic != MAGIC or ver != VERSION or dn > MAX_IMAGE_BYTES or cn > MAX_IMAGE_BYTES:
                    raise ConnectionError("bad header")
                depth = bytearray(dn)
                recv_exact(conn, depth)
                if cn:
                    recv_exact(conn, bytearray(cn))  # color: not sent by the current sender
                if last_seq is not None and seq > last_seq + 1:
                    s.dropped += seq - last_seq - 1
                last_seq = seq
                s.offer(lambda: (np.frombuffer(depth, np.uint16).reshape(dh, dw), scale))
        except (ConnectionError, socket.timeout):
            pass
        conn.close()
    srv.close()


def tile(flir, depth, lines):
    h = 512
    imgs = []
    for img in flir:
        imgs.append(cv2.resize(img, (640, h)) if img is not None else np.zeros((h, 640), np.uint8))
    imgs = [cv2.cvtColor(i, cv2.COLOR_GRAY2BGR) for i in imgs]
    if depth is not None:
        d, scale = depth
        mm = d.astype(np.float32) * scale
        vis = cv2.applyColorMap(np.clip(mm / 5000 * 255, 0, 255).astype(np.uint8), cv2.COLORMAP_JET)
        vis[d == 0] = 0  # no depth: black
        vis = cv2.resize(vis, (640, 360))  # 16:9
        vis = cv2.copyMakeBorder(vis, 0, h - 360, 0, 0, cv2.BORDER_CONSTANT)
    else:
        vis = np.zeros((h, 640, 3), np.uint8)
    out = np.hstack(imgs + [vis])
    for i, text in enumerate(lines):
        cv2.putText(out, text, (10 + 640 * i, 30), cv2.FONT_HERSHEY_SIMPLEX, 0.8, (0, 255, 0), 2)
    return out


def make_display():
    import ipywidgets
    from IPython.display import display
    img_w = ipywidgets.Image(format="jpeg")
    text_w = ipywidgets.Label()
    display(ipywidgets.VBox([ipywidgets.Label("left FLIR | right FLIR | Femto depth (0-5 m, black = no depth)"),
                             img_w, text_w]))

    def show(img, text):
        img_w.value = cv2.imencode(".jpg", img)[1].tobytes()
        text_w.value = text
    return show


def main():
    require_app()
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
    streams = {k: Stream(k) for k in ("left", "right", "femto")}
    run = threading.Event()
    run.set()
    threads = []
    show = make_display()
    try:
        for side in ("left", "right"):
            setup_flir(cams[side])
        threads = [threading.Thread(target=flir_loop, args=(cams[k], streams[k], run), daemon=True)
                   for k in ("left", "right")]
        threads.append(threading.Thread(target=femto_loop, args=(streams["femto"], run), daemon=True))
        for t in threads:
            t.start()
        start_pwm(flir_timer, FLIR_HZ)  # cameras are armed: start the pulses
        start_pwm(tof_timer, TOF_HZ)
        print(f"PWM on: FLIR {FLIR_HZ} Hz, ToF {TOF_HZ} Hz. Kernel > Interrupt to stop.")
        last = {k: 0 for k in streams}
        t0 = time.monotonic()
        while True:
            time.sleep(1.0)
            dt, t0 = time.monotonic() - t0, time.monotonic()
            fps = {k: (s.frames - last[k]) / dt for k, s in streams.items()}
            last = {k: s.frames for k, s in streams.items()}
            lines = [f"{k} {fps[k]:.1f} fps, dropped {streams[k].dropped}" for k in ("left", "right", "femto")]
            show(tile([streams["left"].take(), streams["right"].take()], streams["femto"].take(), lines),
                 " | ".join(lines))
    except KeyboardInterrupt:
        pass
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
