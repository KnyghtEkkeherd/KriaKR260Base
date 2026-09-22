# 2026-09-21T21:19:42.187907855
import vitis

client = vitis.create_client()
client.set_workspace(path="vitis")

proj = client.get_sys_project(name="vadd")

proj.build(target = "hw",build_comps = False)

proj.build_container(target = "hw",build_comps = False, container_name = "vadd")

proj.build_container(target = "hw",build_comps = False, container_name = "vadd")

status = proj.clean(target="hw")

proj.build_container(target = "hw",build_comps = False, container_name = "vadd")

proj.build_container(target = "hw",build_comps = False, container_name = "vadd")

platform = client.get_component(name="kr260_pfm")
status = platform.build()

comp = client.get_component(name="vadd_host")
comp.build(target="hw")

comp = client.get_component(name="vadd_vadd")
comp.run(operation="C_SIMULATION")

vitis.dispose()

