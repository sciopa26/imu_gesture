# 2026-12-17T11:33:45.738877403
import vitis

client = vitis.create_client()
client.set_workspace(path="imu_gesture")

platform = client.get_component(name="cnn_ps")
status = platform.build()

comp = client.get_component(name="cnn_program")
comp.build()

