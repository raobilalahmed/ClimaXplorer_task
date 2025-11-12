import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/device_info_bloc.dart';
import '../bloc/device_info_event.dart';
import '../bloc/device_info_state.dart';

class DeviceInfoPage extends StatelessWidget {
  const DeviceInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Device Info',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: BlocBuilder<DeviceInfoBloc, DeviceInfoState>(
        builder: (context, state) {
          if (state is DeviceInfoLoading) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.white),
            );
          } else if (state is DeviceInfoLoaded) {
            final deviceInfo = state.deviceInfo;

            return Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Device Information',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 32),
                  _buildInfoCard(
                    icon: Icons.phone_android,
                    title: 'Device Model',
                    value: deviceInfo.model,
                  ),
                  const SizedBox(height: 16),
                  _buildInfoCard(
                    icon: Icons.settings,
                    title: 'OS Version',
                    value: deviceInfo.osVersion,
                  ),
                  const SizedBox(height: 16),
                  _buildInfoCard(
                    icon: Icons.battery_charging_full,
                    title: 'Battery Level',
                    value: '${deviceInfo.batteryLevel}%',
                    child: Padding(
                      padding: const EdgeInsets.only(top: 12.0),
                      child: LinearProgressIndicator(
                        value: deviceInfo.batteryLevel / 100,
                        backgroundColor: Colors.grey[800],
                        valueColor: _getBatteryColor(deviceInfo.batteryLevel),
                      ),
                    ),
                  ),
                ],
              ),
            );
          } else if (state is DeviceInfoError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    color: Colors.red,
                    size: 64,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    state.message,
                    style: const TextStyle(color: Colors.white),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {
                      context.read<DeviceInfoBloc>().add(const FetchDeviceInfo());
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          } else {
            context.read<DeviceInfoBloc>().add(const FetchDeviceInfo());
            return const Center(
              child: CircularProgressIndicator(color: Colors.white),
            );
          }
        },
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String value,
    Widget? child,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.blue[400], size: 28),
              const SizedBox(width: 12),
              Text(
                title,
                style: TextStyle(
                  color: Colors.grey[400],
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          if (child != null) child,
        ],
      ),
    );
  }

  AlwaysStoppedAnimation<Color> _getBatteryColor(int level) {
    if (level > 50) {
      return const AlwaysStoppedAnimation<Color>(Colors.green);
    } else if (level > 20) {
      return const AlwaysStoppedAnimation<Color>(Colors.orange);
    } else {
      return const AlwaysStoppedAnimation<Color>(Colors.red);
    }
  }
}

