# 2026-09-22T07:51:27.302079010
import vitis

client = vitis.create_client()
client.set_workspace(path="vitis")

proj = client.get_sys_project(name="vadd")

proj.build_container(target = "hw",build_comps = False, container_name = "vadd")

client.delete_component(name="vadd_vadd")

client.delete_component(name="vadd_host")

client.delete_component(name="vadd_host")

client.delete_component(name="componentName")

client.delete_component(name="componentName")

comp = client.create_hls_component(name = "depth_kernel",platform = "$COMPONENT_LOCATION/../kr260_pfm/export/kr260_pfm/kr260_pfm.xpfm",cfg_file = ["hls_config.cfg"],template = "empty_hls_component")

cfg = client.get_config_file(path="/home/ws/vitis/depth_kernel/hls_config.cfg")

cfg.set_values(key="syn.file", values=["depth_kernel.cpp"])

cfg.set_value(section="hls", key="syn.top", value="depth_kernel")

comp = client.create_app_component(name="depth_host",platform = "$COMPONENT_LOCATION/../kr260_pfm/export/kr260_pfm/kr260_pfm.xpfm",domain = "linux_psu_cortexa53")

comp = client.get_component("depth_host")

status = comp.set_sysroot(sysroot="/home/ws/PetaLinux/sysroots/cortexa72-cortexa53-amd-linux")

comp = client.get_component("/home/ws/vitis/depth_host")

status = comp.update_sysroot_toolchain(sysroot_toolchain="/home/ws/PetaLinux/sysroots/cortexa72-cortexa53-amd-linux")

comp = client.get_component("/home/ws/vitis/depth_host")

status = comp.use_sysroot_toolchain(use_sysroot_toolchain=True)

platform = client.get_component(name="kr260_pfm")
status = platform.build()

comp = client.get_component(name="depth_host")
comp.build(target="x86sim")

status = platform.build()

comp.build(target="hw")

client.delete_component(name="depth_host")

proj = client.create_sys_project(name="vadd", platform="$COMPONENT_LOCATION/../kr260_pfm/export/kr260_pfm/kr260_pfm.xpfm", template="installed_examples/vadd", packaging_mode="petalinux")

client.delete_component(name="depth_kernel")

client.delete_component(name="componentName")

client.delete_component(name="componentName")

cfg = client.get_config_file(path="/home/ws/vitis/vadd_vadd/hls_config.cfg")

cfg.set_values(key="syn.file", values=[])

cfg.set_values(key="syn.blackbox.file", values=[])

vitis.dispose()

