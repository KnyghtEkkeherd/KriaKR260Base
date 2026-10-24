# 2026-10-23T21:20:50.967504054
import vitis

client = vitis.create_client()
client.set_workspace(path="vitis")

platform = client.get_component(name="kr260_pfm")
status = platform.update_hw(hw_design = "$COMPONENT_LOCATION/../../kr_bd_wrapper.xsa")

status = platform.update_hw(hw_design = "$COMPONENT_LOCATION/../../kr_bd_wrapper.xsa")

client.delete_component(name="kr260_pfm_v3")

client.delete_component(name="componentName")

vitis.dispose()

