# 2026-12-18T13:10:44.300524255
import vitis

client = vitis.create_client()
client.set_workspace(path="imu_gesture")

comp = client.get_component(name="cnn_hls")
comp.run(operation="C_SIMULATION")

comp.run(operation="PACKAGE")

platform = client.get_component(name="cnn_ps")
status = platform.update_hw(hw_design = "$COMPONENT_LOCATION/../imu_cnn/design_1_wrapper.xsa")

status = platform.build()

status = platform.build()

comp = client.get_component(name="cnn_program")
comp.build()

vitis.dispose()

