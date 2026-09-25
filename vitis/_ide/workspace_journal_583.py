# 2026-09-24T09:37:16.420621463
import vitis

client = vitis.create_client()
client.set_workspace(path="vitis")

platform = client.get_component(name="kr260_pfm")
status = platform.update_hw(emu_design = "$COMPONENT_LOCATION/../../vivado/kr260/kr_bd_wrapper.xsa")

status = platform.build()

client.delete_component(name="kr260_pfm")

advanced_options = client.create_advanced_options_dict(dt_overlay="1")

platform = client.create_platform_component(name = "kr260_pfm",hw_design = "$COMPONENT_LOCATION/../../vivado/kr260/kr_bd_wrapper.xsa",os = "linux",cpu = "psu_cortexa53",domain_name = "linux_psu_cortexa53",advanced_options = advanced_options)

domain = platform.get_domain(name="linux_psu_cortexa53")

status = domain.generate_bif()

status = platform.build()

client.delete_component(name="kr260_pfm_v2")

status = platform.build()

comp = client.get_component(name="vadd_vadd")
comp.run(operation="SYNTHESIS")

proj = client.get_sys_project(name="vadd")

proj.build_container(target = "hw",build_comps = False, container_name = "vadd")

proj.build_container(target = "hw",comp_name = ["vadd_vadd"],build_comps = False, container_name = "vadd")

proj.build(target = "hw",comp_name = ["vadd_vadd", "vadd_host"],build_comps = False)

proj.build_container(target = "hw",build_comps = False, container_name = "vadd")

status = proj.clean(target="hw")

proj.build_container(target = "hw",comp_name = ["vadd_vadd"],build_comps = False, container_name = "vadd")

status = proj.clean(target="hw")

proj.build(target = "hw",comp_name = ["vadd_host", "vadd_vadd"],build_comps = False)

status = proj.clean(target="hw")

proj.build(target = "hw",comp_name = ["vadd_host", "vadd_vadd"],build_comps = False)

