# 2026-09-25T10:56:40.583776427
import vitis

client = vitis.create_client()
client.set_workspace(path="vitis")

advanced_options = client.create_advanced_options_dict(dt_overlay="1",dt_zocl="1")

platform = client.create_platform_component(name = "kr260_pfm_v3",hw_design = "$COMPONENT_LOCATION/../../vivado/kr260/kr_bd_wrapper.xsa",os = "linux",cpu = "psu_cortexa53",domain_name = "linux_xrt",advanced_options = advanced_options)

platform = client.get_component(name="kr260_pfm_v3")
status = platform.build()

vitis.dispose()

