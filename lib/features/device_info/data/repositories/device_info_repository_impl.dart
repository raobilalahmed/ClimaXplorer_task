import '../../domain/repositories/device_info_repository.dart';
import '../models/device_info_model.dart';
import '../../../../core/platform/device_channel.dart';

class DeviceInfoRepositoryImpl implements DeviceInfoRepository {
  final DeviceChannel deviceChannel;

  DeviceInfoRepositoryImpl({required this.deviceChannel});

  @override
  Future<DeviceInfo> getDeviceInfo() async {
    try {
      final deviceInfo = await deviceChannel.getDeviceInfo();
      final batteryLevel = await deviceChannel.getBatteryLevel();

      return DeviceInfo(
        model: deviceInfo['model'] ?? 'Unknown',
        osVersion: deviceInfo['osVersion'] ?? 'Unknown',
        batteryLevel: batteryLevel,
      );
    } catch (e) {
      throw Exception('Error fetching device info: $e');
    }
  }
}

