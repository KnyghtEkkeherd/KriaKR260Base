# 2026-09-22T14:23:50.618760946
import vitis

client = vitis.create_client()
client.set_workspace(path="vitis")

cfg = client.get_config_file(path="/home/ws/vitis/vadd_vadd/hls_config.cfg")

cfg.set_values(key="syn.file", values=["/home/ws/depth_kernel.cpp"])

cfg.set_value(section="hls", key="syn.top", value="depth_kernel")

proj = client.get_sys_project(name="vadd")

proj.build_container(target = "hw",build_comps = False, container_name = "vadd")

proj.build_container(target = "hw",build_comps = False, container_name = "vadd")

proj.build_container(target = "hw",build_comps = False, container_name = "vadd")

proj.build_container(target = "hw",build_comps = False, container_name = "vadd")

cfg.set_values(key="syn.file", values=["/home/ws/depth_kernel.cpp", "./src/depth_kernel.cpp"])

cfg.set_value(section="hls", key="syn.top", value="")

cfg.set_value(section="hls", key="syn.top", value="depth_kernel")

proj.build_container(target = "hw",build_comps = False, container_name = "vadd")

proj.build_container(target = "hw",build_comps = False, container_name = "vadd")

status = proj.clean(target="hw")

proj.build_container(target = "hw",build_comps = False, container_name = "vadd")

proj.build_container(target = "hw",build_comps = False, container_name = "vadd")

status = proj.clean(target="hw")

proj.build_container(target = "hw",build_comps = False, container_name = "vadd")

proj.build_container(target = "hw",build_comps = False, container_name = "vadd")

proj.build_container(target = "hw",build_comps = False, container_name = "vadd")

comp = client.get_component(name="vadd_vadd")
comp.run(operation="SYNTHESIS")

status = proj.clean(target="hw")

proj.build_container(target = "hw",build_comps = False, container_name = "vadd")

comp.run(operation="SYNTHESIS")

comp.run(operation="SYNTHESIS")

status = proj.clean(target="hw")

proj.build_container(target = "hw",build_comps = False, container_name = "vadd")

vitis.dispose()

