import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'package:web_socket_channel/web_socket_channel.dart';
import '../core/env.dart';
import '../models/telemetry.dart';
import '../models/control_command.dart';

class WsSource {
  WebSocketChannel? _channel;
  StreamController<Telemetry>? _telemetryController;
  Timer? _mockDataTimer;
  bool _isConnected = false;
  
  Stream<Telemetry> get telemetryStream => _telemetryController!.stream;
  bool get isConnected => _isConnected;

  Future<void> connect() async {
    try {
      _telemetryController = StreamController<Telemetry>.broadcast();
      
      print('Connecting to WebSocket: ${Env.wsMockUrl}');
      _channel = WebSocketChannel.connect(Uri.parse(Env.wsMockUrl));
      
      _channel!.stream.listen(
        (event) {
          try {
            final jsonData = jsonDecode(event) as Map<String, dynamic>;
            final telemetry = Telemetry.fromJson(jsonData);
            _telemetryController?.add(telemetry);
            print('Received WS telemetry: ${telemetry.deviceId} - ${telemetry.temperature}°C');
          } catch (e) {
            print('Error parsing WS message: $e');
          }
        },
        onDone: () {
          print('WebSocket connection closed');
          _isConnected = false;
          _stopMockData();
          _telemetryController?.close();
        },
        onError: (dynamic error) {
          print('WebSocket error: $error');
          _isConnected = false;
          _startMockData(); // Fallback to mock data if connection fails
        },
      );
      
      _isConnected = true;
      print('WebSocket connected successfully');
      
      // Nếu không có dữ liệu thật, tạo mock data
      await Future<void>.delayed(const Duration(seconds: 2));
      if (_isConnected) {
        _startMockData();
      }
    } catch (e) {
      print('WebSocket connection failed: $e');
      _isConnected = false;
      _startMockData(); // Fallback to mock data
    }
  }

  void _startMockData() {
    _stopMockData();
    
    final random = Random();
    final devices = ['ESP32-001', 'ESP32-002', 'ESP32-003'];
    
    print('Starting mock data generation...');
    _mockDataTimer = Timer.periodic(const Duration(seconds: 2), (timer) {
      for (final deviceId in devices) {
        final telemetry = Telemetry(
          deviceId: deviceId,
          timestamp: DateTime.now(),
          temperature: 20 + random.nextDouble() * 20, // 20-40°C
          humidity: 40 + random.nextDouble() * 40,    // 40-80%
          led: random.nextBool(),
        );
        
        _telemetryController?.add(telemetry);
      }
    });
  }

  void _stopMockData() {
    _mockDataTimer?.cancel();
    _mockDataTimer = null;
  }

  void sendControl(String deviceId, ControlCommand cmd) {
    try {
      final msg = jsonEncode({
        'deviceId': deviceId,
        'type': 'control',
        ...cmd.toJson(),
      });
      
      if (_isConnected && _channel != null) {
        _channel!.sink.add(msg);
        print('Sent WS control command to $deviceId: ${cmd.toJson()}');
      } else {
        print('WebSocket not connected, simulating control command: $deviceId - ${cmd.toJson()}');
      }
    } catch (e) {
      print('Error sending control command: $e');
    }
  }

  void disconnect() {
    _stopMockData();
    _channel?.sink.close();
    _isConnected = false;
  }
}
