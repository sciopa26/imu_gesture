# 2026-12-20T14:07:38.530011069
import vitis

client = vitis.create_client()
client.set_workspace(path="imu_gesture")

comp = client.get_component(name="snn_hls")
comp.run(operation="SYNTHESIS")

comp.run(operation="C_SIMULATION")

comp.run(operation="PACKAGE")

vitis.dispose()

