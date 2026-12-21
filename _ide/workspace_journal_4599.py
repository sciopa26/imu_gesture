# 2026-12-20T20:02:15.396959830
import vitis

client = vitis.create_client()
client.set_workspace(path="imu_gesture")

platform = client.get_component(name="cnn_ps")
status = platform.build()

comp = client.get_component(name="cnn_program")
comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

vitis.dispose()

