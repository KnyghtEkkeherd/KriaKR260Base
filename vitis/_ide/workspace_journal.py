# 2026-10-23T21:36:53.515557621
import vitis

client = vitis.create_client()
client.set_workspace(path="vitis")

proj = client.get_sys_project(name="vadd")

proj = proj.update_platform(platform="/opt/Xilinx/2026.1/Vitis/base_platforms/kv260_base/kv260_base.xpfm")

proj = proj.update_platform(platform="$COMPONENT_LOCATION/../kr260_pfm_v3/export/kr260_pfm_v3/kr260_pfm_v3.xpfm")

comp = client.get_component(name="vadd_vadd")
comp.run(operation="SYNTHESIS")

proj.build_container(target = "hw",comp_name = ["vadd_vadd"],build_comps = False, container_name = "vadd")

vitis.dispose()

