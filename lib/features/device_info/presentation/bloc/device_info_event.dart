import 'package:equatable/equatable.dart';

abstract class DeviceInfoEvent extends Equatable {
  const DeviceInfoEvent();

  @override
  List<Object?> get props => [];
}

class FetchDeviceInfo extends DeviceInfoEvent {
  const FetchDeviceInfo();
}

