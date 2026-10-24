# 2026-10-24T09:41:52.416111342
import vitis

client = vitis.create_client()
client.set_workspace(path="ws")

platform = client.get_component(name="kr260_pfm_v3")
status = platform.build()

comp = client.get_component(name="stereo_host")
comp.build(target="hw")

vitis.dispose()

