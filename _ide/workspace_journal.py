# 2026-12-15T12:42:01.738350741
import vitis

client = vitis.create_client()
client.set_workspace(path="imu_gesture")

comp = client.get_component(name="cnn_hls")
comp.run(operation="SYNTHESIS")

comp.run(operation="C_SIMULATION")

comp.run(operation="SYNTHESIS")

comp.run(operation="C_SIMULATION")

comp.run(operation="SYNTHESIS")

comp.run(operation="C_SIMULATION")

comp.run(operation="PACKAGE")

status = client.export_projects(components = ["cnn_hls"], system_projects = [], include_build_dir = False, dest = "/home/daniele/Documents/embedded_systems/imu_gesture/archive.zip")

comp.run(operation="PACKAGE")

platform = client.get_component(name="cnn_ps")
status = platform.update_hw(hw_design = "$COMPONENT_LOCATION/../imu_cnn/design_1_wrapper.xsa")

status = platform.build()

status = platform.build()

comp = client.get_component(name="hello_world")
comp.build()

vitis.dispose()

