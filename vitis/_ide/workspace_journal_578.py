# 2026-09-22T07:40:51.732373170
import vitis

client = vitis.create_client()
client.set_workspace(path="vitis")

proj = client.get_sys_project(name="vadd")

proj.build_container(target = "hw",build_comps = False, container_name = "vadd")

