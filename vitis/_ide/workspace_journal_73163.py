# 2026-10-28T11:58:52.424988132
import vitis

client = vitis.create_client()
client.set_workspace(path="vitis")

platform = client.get_component(name="kr260_pfm")
status = platform.update_hw(hw_design = "$COMPONENT_LOCATION/../../kr_bd_wrapper.xsa")

client.delete_component(name="kr260_pfm_v3")

vitis.dispose()

