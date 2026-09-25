# 2026-09-23T19:37:52.068923036
import vitis

client = vitis.create_client()
client.set_workspace(path="vitis")

platform = client.get_component(name="kr260_pfm")
status = platform.build()

comp = client.get_component(name="vadd_host")
comp.build(target="hw")

status = comp.clean(target="hw")

status = platform.build()

comp.build(target="hw")

status = comp.clean(target="hw")

status = platform.build()

comp.build(target="hw")

cfg = client.get_config_file(path="/home/ws/vitis/vadd/hw_link/vadd-link.cfg")

cfg.add_lines(values=["trace_memory=DDR"])

cfg.remove(section="profile", keysOrLines=["trace_memory"])

proj = client.get_sys_project(name="vadd")

status = proj.clean(target="hw")

proj.build_container(target = "hw",build_comps = False, container_name = "vadd")

vitis.dispose()

