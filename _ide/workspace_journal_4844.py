# 2026-12-18T12:50:59.795733774
import vitis

client = vitis.create_client()
client.set_workspace(path="imu_gesture")

cfg = client.get_config_file(path="/home/daniele/Documents/embedded_systems/imu_gesture/cnn_hls/hls_config.cfg")

cfg.set_values(key="syn.file", values=["../train/imu_cnn_weights_data.h", "imu_cnn.cpp", "imu_cnn_weights.h", "../Combined/train_log/imu_cnn_weights_data.h"])

comp = client.get_component(name="cnn_hls")
comp.run(operation="SYNTHESIS")

vitis.dispose()

vitis.dispose()

