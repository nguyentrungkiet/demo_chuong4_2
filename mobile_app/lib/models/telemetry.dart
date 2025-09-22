import 'package:meta/meta.dart';

@immutable
class Telemetry {
  final String deviceId;
  final DateTime timestamp;
  final double temperature;
  final double humidity;
  final bool led;

  const Telemetry({
    required this.deviceId,
    required this.timestamp,
    required this.temperature,
    required this.humidity,
    required this.led,
  });

  factory Telemetry.fromJson(Map<String, dynamic> json) => Telemetry(
        deviceId: json['deviceId'] as String,
        timestamp: DateTime.parse(json['timestamp'] as String),
        temperature: (json['temperature'] as num).toDouble(),
        humidity: (json['humidity'] as num).toDouble(),
        led: json['led'] as bool,
      );

  Map<String, dynamic> toJson() => {
        'deviceId': deviceId,
        'timestamp': timestamp.toIso8601String(),
        'temperature': temperature,
        'humidity': humidity,
        'led': led,
      };
}
