class DeviceInfo {
  final String model;
  final String osVersion;
  final int batteryLevel;

  DeviceInfo({
    required this.model,
    required this.osVersion,
    required this.batteryLevel,
  });

  @override
  String toString() {
    return 'DeviceInfo(model: $model, osVersion: $osVersion, batteryLevel: $batteryLevel%)';
  }
}

