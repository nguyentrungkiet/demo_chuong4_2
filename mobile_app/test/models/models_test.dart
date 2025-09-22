import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_app/models/telemetry.dart';
import 'package:mobile_app/models/control_command.dart';
import 'package:mobile_app/models/alert_entry.dart';

void main() {
  group('Model Tests', () {
    test('Telemetry fromJson and toJson', () {
      final json = {
        'deviceId': 'ESP32-001',
        'timestamp': '2024-01-01T10:00:00.000Z',
        'temperature': 25.5,
        'humidity': 60.0,
        'led': true,
      };
      
      final telemetry = Telemetry.fromJson(json);
      expect(telemetry.deviceId, 'ESP32-001');
      expect(telemetry.temperature, 25.5);
      expect(telemetry.humidity, 60.0);
      expect(telemetry.led, true);
      
      final backToJson = telemetry.toJson();
      expect(backToJson['deviceId'], 'ESP32-001');
      expect(backToJson['temperature'], 25.5);
    });
    
    test('ControlCommand toJson', () {
      final cmdLed = ControlCommand(led: true);
      final jsonLed = cmdLed.toJson();
      expect(jsonLed['led'], true);
      expect(jsonLed.containsKey('threshold'), false);
      
      final cmdThreshold = ControlCommand(threshold: 30.0);
      final jsonThreshold = cmdThreshold.toJson();
      expect(jsonThreshold['threshold'], 30.0);
      expect(jsonThreshold.containsKey('led'), false);
    });
    
    test('AlertEntry copyWith', () {
      final alert = AlertEntry(
        id: '1',
        deviceId: 'ESP32-001',
        timestamp: DateTime.now(),
        message: 'Test alert',
        acknowledged: false,
      );
      
      final acknowledged = alert.copyWith(acknowledged: true);
      expect(acknowledged.acknowledged, true);
      expect(acknowledged.id, alert.id);
      expect(acknowledged.message, alert.message);
    });
  });
}