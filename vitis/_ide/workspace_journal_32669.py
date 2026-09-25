# 2026-09-23T10:36:12.308898555
import vitis

client = vitis.create_client()
client.set_workspace(path="vitis")

platform = client.get_component(name="kr260_pfm")
status = platform.build()

comp = client.get_component(name="vadd_host")
comp.build(target="hw")

status = platform.build()

status = platform.build()

vitis.dispose()

