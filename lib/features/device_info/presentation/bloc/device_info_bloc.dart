import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_device_info.dart';
import 'device_info_event.dart';
import 'device_info_state.dart';

class DeviceInfoBloc extends Bloc<DeviceInfoEvent, DeviceInfoState> {
  final GetDeviceInfo getDeviceInfo;

  DeviceInfoBloc(this.getDeviceInfo) : super(DeviceInfoInitial()) {
    on<FetchDeviceInfo>((event, emit) async {
      emit(DeviceInfoLoading());
      try {
        final deviceInfo = await getDeviceInfo();
        emit(DeviceInfoLoaded(deviceInfo));
      } catch (e) {
        emit(DeviceInfoError(e.toString()));
      }
    });
  }
}

