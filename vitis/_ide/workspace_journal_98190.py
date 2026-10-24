# 2026-09-25T12:06:24.810822063
import vitis

client = vitis.create_client()
client.set_workspace(path="vitis")

platform = client.get_component(name="kr260_pfm")
status = platform.build()

comp = client.get_component(name="vadd_host")
comp.build(target="hw")

