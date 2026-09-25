# 2026-09-24T09:08:52.917176778
import vitis

client = vitis.create_client()
client.set_workspace(path="vitis")

platform = client.get_component(name="kr260_pfm")
status = platform.update_hw(hw_design = "$COMPONENT_LOCATION/../../vivado/kr260/kr_bd_wrapper.xsa")

vitis.dispose()

