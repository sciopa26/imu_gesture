# 2026-12-08T00:24:33.444142887
import vitis

client = vitis.create_client()
client.set_workspace(path="imu_gesture")

platform = client.create_platform_component(name = "cnn_ps",hw_design = "$COMPONENT_LOCATION/../imu_cnn/design_1_wrapper.xsa",os = "standalone",cpu = "ps7_cortexa9_0",domain_name = "standalone_ps7_cortexa9_0",compiler = "gcc")

comp = client.create_app_component(name="hello_world",platform = "$COMPONENT_LOCATION/../cnn_ps/export/cnn_ps/cnn_ps.xpfm",domain = "standalone_ps7_cortexa9_0",template = "hello_world")

platform = client.get_component(name="cnn_ps")
status = platform.build()

status = platform.build()

comp = client.get_component(name="hello_world")
comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

vitis.dispose()

