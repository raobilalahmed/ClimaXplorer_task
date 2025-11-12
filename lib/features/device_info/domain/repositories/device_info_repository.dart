import '../../data/models/device_info_model.dart';

abstract class DeviceInfoRepository {
  Future<DeviceInfo> getDeviceInfo();
}

