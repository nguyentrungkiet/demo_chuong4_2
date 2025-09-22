import 'package:flutter_riverpod/flutter_riverpod.dart';

// Provider cho thiết bị được chọn hiện tại
final selectedDeviceProvider = StateProvider<String?>((ref) => null);

// Provider cho danh sách thiết bị (mock data ban đầu)
final devicesProvider = StateProvider<List<String>>((ref) => ['ESP32-001', 'ESP32-002', 'ESP32-003']);