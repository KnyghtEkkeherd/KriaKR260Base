# 2026-09-22T07:12:03.271328306
import vitis

client = vitis.create_client()
client.set_workspace(path="vitis")

cfg = client.get_config_file(path="/home/ws/vitis/vadd_vadd/hls_config.cfg")

cfg.set_values(key="syn.file", values=["/opt/Xilinx/2026.1/Vitis/installed_examples/vadd/src/cmdlineparser.cpp", "/opt/Xilinx/2026.1/Vitis/installed_examples/vadd/src/cmdlineparser.h", "/opt/Xilinx/2026.1/Vitis/installed_examples/vadd/src/host.cpp", "/opt/Xilinx/2026.1/Vitis/installed_examples/vadd/src/logger.cpp", "/opt/Xilinx/2026.1/Vitis/installed_examples/vadd/src/logger.h", "/opt/Xilinx/2026.1/Vitis/installed_examples/vadd/src/vadd.cpp"])

proj = client.get_sys_project(name="vadd")

proj.build_container(target = "hw",build_comps = False, container_name = "vadd")

status = proj.clean(target="hw")

proj.build_container(target = "hw",build_comps = False, container_name = "vadd")

cfg.set_value(section="hls", key="syn.top", value="vadd")

cfg.set_values(key="syn.file", values=["/opt/Xilinx/2026.1/Vitis/installed_examples/vadd/src/cmdlineparser.cpp", "/opt/Xilinx/2026.1/Vitis/installed_examples/vadd/src/cmdlineparser.h", "/opt/Xilinx/2026.1/Vitis/installed_examples/vadd/src/host.cpp", "/opt/Xilinx/2026.1/Vitis/installed_examples/vadd/src/logger.cpp", "/opt/Xilinx/2026.1/Vitis/installed_examples/vadd/src/vadd.cpp"])

cfg.set_values(key="syn.blackbox.file", values=[])

cfg.set_values(key="syn.file", values=["/opt/Xilinx/2026.1/Vitis/installed_examples/vadd/src/cmdlineparser.h", "/opt/Xilinx/2026.1/Vitis/installed_examples/vadd/src/host.cpp", "/opt/Xilinx/2026.1/Vitis/installed_examples/vadd/src/logger.cpp", "/opt/Xilinx/2026.1/Vitis/installed_examples/vadd/src/vadd.cpp"])

cfg.set_values(key="syn.blackbox.file", values=[])

cfg.set_values(key="syn.file", values=["/opt/Xilinx/2026.1/Vitis/installed_examples/vadd/src/host.cpp", "/opt/Xilinx/2026.1/Vitis/installed_examples/vadd/src/logger.cpp", "/opt/Xilinx/2026.1/Vitis/installed_examples/vadd/src/vadd.cpp"])

cfg.set_values(key="syn.blackbox.file", values=[])

cfg.set_values(key="syn.file", values=["/opt/Xilinx/2026.1/Vitis/installed_examples/vadd/src/logger.cpp", "/opt/Xilinx/2026.1/Vitis/installed_examples/vadd/src/vadd.cpp"])

cfg.set_values(key="syn.blackbox.file", values=[])

cfg.set_values(key="syn.file", values=["/opt/Xilinx/2026.1/Vitis/installed_examples/vadd/src/vadd.cpp"])

cfg.set_values(key="syn.blackbox.file", values=[])

comp = client.get_component(name="vadd_vadd")
comp.run(operation="SYNTHESIS")

proj.build_container(target = "hw",build_comps = False, container_name = "vadd")

