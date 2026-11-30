# 2026-10-28T12:07:08.950614582
import vitis

client = vitis.create_client()
client.set_workspace(path="vitis")

proj = client.get_sys_project(name="vadd")

proj = proj.update_platform(platform="$COMPONENT_LOCATION/../kr260_pfm_v3/export/kr260_pfm_v3/kr260_pfm_v3.xpfm")

comp = client.get_component(name="vadd_vadd")
comp.run(operation="IMPLEMENTATION")

proj.build(target = "hw",comp_name = ["vadd_vadd", "vadd_host"],build_comps = False)

vitis.dispose()

