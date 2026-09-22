# 2026-09-21T19:01:30.069721247
import vitis

client = vitis.create_client()
client.set_workspace(path="vitis")

platform = client.get_component(name="kr260_pfm")
domain = platform.get_domain(name="linux_psu_cortexa53")

status = domain.set_boot_dir(path="$COMPONENT_LOCATION/../../xilinx-zynqmp-common-v2026.1")

status = platform.build()

proj = client.create_sys_project(name="vadd", platform="$COMPONENT_LOCATION/../kr260_pfm/export/kr260_pfm/kr260_pfm.xpfm", template="installed_examples/vadd", packaging_mode="petalinux")

proj = client.get_sys_project(name="vadd")

proj.build_container(target = "hw",build_comps = False, container_name = "vadd")

proj.build(target = "hw",build_comps = False)

proj.build(target = "hw",build_comps = False)

proj.build(target = "hw",build_comps = False)

vitis.dispose()

