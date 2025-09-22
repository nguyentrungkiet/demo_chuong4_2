import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../widgets/device_tile.dart';
import '../providers/device_provider.dart';
import '../providers/telemetry_buffer_provider.dart';
import '../providers/thresholds_provider.dart';
import '../providers/online_status_provider.dart';
import '../providers/data_stream_provider.dart';
import '../models/control_command.dart';

class DevicesScreen extends ConsumerWidget {
  const DevicesScreen({super.key});
  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final devices = ref.watch(devicesProvider);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Devices'),
        automaticallyImplyLeading: false,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: devices.length,
        itemBuilder: (context, index) {
          final deviceId = devices[index];
          return Consumer(
            builder: (context, ref, _) {
              final telemetryBuffer = ref.watch(telemetryBufferProvider(deviceId));
              final threshold = ref.watch(thresholdsProvider(deviceId));
              final isOnline = ref.watch(onlineStatusProvider(deviceId));
              
              // Lấy dữ liệu LED hiện tại từ telemetry gần nhất
              final currentLed = telemetryBuffer.values.isNotEmpty 
                  ? telemetryBuffer.values.last.led 
                  : false;
              
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: DeviceTile(
                  deviceId: deviceId,
                  led: currentLed,
                  threshold: threshold,
                  isOnline: isOnline,
                  onLedChanged: (value) {
                    // TODO: Gửi command điều khiển LED qua active source
                    _sendControlCommand(ref, deviceId, ControlCommand(led: value));
                  },
                  onThresholdChanged: (value) {
                    // Cập nhật threshold cho device này
                    ref.read(thresholdsProvider(deviceId).notifier).state = value;
                    // TODO: Gửi command cập nhật threshold
                    _sendControlCommand(ref, deviceId, ControlCommand(threshold: value));
                  },
                ),
              );
            },
          );
        },
      ),
      
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 1,
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pushReplacementNamed(context, '/');
              break;
            case 1:
              // Already on devices
              break;
            case 2:
              Navigator.pushReplacementNamed(context, '/alerts');
              break;
            case 3:
              Navigator.pushReplacementNamed(context, '/settings');
              break;
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.devices),
            label: 'Devices',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.warning),
            label: 'Alerts',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
  
  void _sendControlCommand(WidgetRef ref, String deviceId, ControlCommand command) {
    // Tích hợp với DataStreamService để gửi command
    final dataStream = ref.read(dataStreamProvider);
    dataStream.sendControlCommand(deviceId, command);
    print('Sending command to $deviceId: ${command.toJson()}');
  }
}
