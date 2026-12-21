# 2026-12-16T13:25:52.881289770
import vitis

client = vitis.create_client()
client.set_workspace(path="imu_gesture")

# 2026-12-16T13:25:52.881587918
import vitis

client = vitis.create_client()
client.set_workspace(path="imu_gesture")

comp = client.create_hls_component(name = "snn_hls",part = "xc7z020clg400-1",cfg_file = ["hls_config.cfg"],template = "empty_hls_component")

cfg = client.get_config_file(path="/home/daniele/Documents/embedded_systems/imu_gesture/snn_hls/hls_config.cfg")

cfg.set_values(key="syn.file", values=["imu_snn.cpp"])

cfg.set_values(key="tb.file", values=["imu_snn_tb.cpp"])

cfg.set_values(key="syn.file", values=["imu_snn.cpp", "imu_snn_weights.h"])

cfg.set_values(key="syn.file", values=["imu_snn.cpp", "imu_snn_weights.h", "imu_snn_weights_data.h"])

comp = client.get_component(name="snn_hls")
comp.run(operation="SYNTHESIS")

cfg.set_value(section="hls", key="syn.top", value="imu_snn")

comp.run(operation="SYNTHESIS")

comp.run(operation="C_SIMULATION")

cfg.set_value(section="hls", key="package.output.file", value="/home/daniele/Documents/embedded_systems/imu_gesture/snn_hls/cnn")

cfg.set_value(section="hls", key="package.output.file", value="/home/daniele/Documents/embedded_systems/imu_gesture/snn_hls/snn")

comp.run(operation="SYNTHESIS")

comp.run(operation="C_SIMULATION")

comp.run(operation="PACKAGE")

platform = client.create_platform_component(name = "snn_ps",hw_design = "$COMPONENT_LOCATION/../imu_snn/design_1_wrapper.xsa",os = "standalone",cpu = "ps7_cortexa9_0",domain_name = "standalone_ps7_cortexa9_0",compiler = "gcc")

comp = client.get_component(name="hello_world")
status = comp.update_platform(platform="$COMPONENT_LOCATION/../snn_ps/export/snn_ps/snn_ps.xpfm")

platform = client.get_component(name="snn_ps")
status = platform.build()

status = platform.build()

comp.build()

status = comp.update_platform(platform="$COMPONENT_LOCATION/../cnn_ps/export/cnn_ps/cnn_ps.xpfm")

platform = client.get_component(name="cnn_ps")
status = platform.build()

comp.build()

comp = client.create_app_component(name="snn_program",platform = "$COMPONENT_LOCATION/../snn_ps/export/snn_ps/snn_ps.xpfm",domain = "standalone_ps7_cortexa9_0",template = "hello_world")

comp = client.create_app_component(name="cnn_program",platform = "$COMPONENT_LOCATION/../cnn_ps/export/cnn_ps/cnn_ps.xpfm",domain = "standalone_ps7_cortexa9_0",template = "hello_world")

status = platform.build()

comp = client.get_component(name="cnn_program")
comp.build()

platform = client.get_component(name="snn_ps")
status = platform.build()

comp = client.get_component(name="snn_program")
comp.build()

client.delete_component(name="hello_world")

comp = client.get_component(name="cnn_hls")
comp.run(operation="SYNTHESIS")

comp.run(operation="SYNTHESIS")

comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="PACKAGE")

platform = client.get_component(name="cnn_ps")
status = platform.update_hw(hw_design = "$COMPONENT_LOCATION/../imu_cnn/design_1_wrapper.xsa")

status = platform.build()

status = platform.build()

comp = client.get_component(name="cnn_program")
comp.build()

vitis.dispose()

