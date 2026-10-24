# 2026-10-24T09:52:44.275211876
import vitis

client = vitis.create_client()
client.set_workspace(path="ws")

platform = client.get_component(name="kr260_pfm_v3")
status = platform.build()

comp = client.get_component(name="vadd_host")
comp.build(target="hw")

status = platform.build()

comp.build(target="hw")

comp = client.get_component(name="vadd_vadd")
comp.run(operation="SYNTHESIS")

status = platform.build()

status = platform.build()

comp = client.get_component(name="vadd_host")
comp.build(target="hw")

status = platform.build()

comp.build(target="hw")

status = comp.clean(target="hw")

status = platform.build()

comp.build(target="hw")

status = platform.build()

comp.build(target="hw")

status = platform.build()

comp.build(target="hw")

comp = client.get_component(name="vadd_vadd")
comp.run(operation="IMPLEMENTATION")

status = platform.build()

comp = client.get_component(name="vadd_host")
comp.build(target="hw")

comp = client.get_component(name="vadd_vadd")
comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

vitis.dispose()

