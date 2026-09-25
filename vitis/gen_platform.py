import vitis
client = vitis.create_client()
client.set_workspace(path="/home/ws/vitis")

adv_options = client.create_advanced_options_dict(
    dt_overlay="1",
    dt_zocl="1",
)

platform = client.create_platform_component(
    name="kr260_pfm_v2",
    hw_design="/home/ws/vitis/kr260_pfm/hw/kria_bd_wrapper.xsa",
    os="linux",
    cpu="psu_cortexa53",
    domain_name="linux_xrt",
    generate_dtb=True,
    advanced_options=adv_options,
)
platform.build()
