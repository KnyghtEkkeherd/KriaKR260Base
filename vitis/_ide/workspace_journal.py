# 2026-09-21T18:31:21.001320372
import vitis

client = vitis.create_client()
client.set_workspace(path="vitis")

advanced_options = client.create_advanced_options_dict(dt_overlay="1")

platform = client.create_platform_component(name = "kr260_pfm",hw_design = "$COMPONENT_LOCATION/../../kria_bd_wrapper.xsa",os = "linux",cpu = "psu_cortexa53",domain_name = "linux_psu_cortexa53",advanced_options = advanced_options)

platform = client.get_component(name="kr260_pfm")
domain = platform.get_domain(name="linux_psu_cortexa53")

status = domain.generate_bif()

