# 2026-09-21T19:01:30.069721247
import vitis

client = vitis.create_client()
client.set_workspace(path="vitis")

platform = client.get_component(name="kr260_pfm")
domain = platform.get_domain(name="linux_psu_cortexa53")

status = domain.set_boot_dir(path="$COMPONENT_LOCATION/../../xilinx-zynqmp-common-v2026.1")

status = platform.build()

