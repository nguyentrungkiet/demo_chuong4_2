import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_app/core/utils.dart';
import 'package:mobile_app/models/telemetry.dart';

void main() {
  test('evaluateAlert returns alert when temperature exceeds threshold', () {
    final telemetry = Telemetry(
      deviceId: 'dev1',
      timestamp: DateTime.now(),
      temperature: 40.0,
      humidity: 50.0,
      led: false,
    );
    final alert = evaluateAlert(telemetry, 30.0);
    expect(alert, isNotNull);
    expect(alert!.message, contains('Nhiệt độ vượt ngưỡng'));
  });

  test('evaluateAlert returns null when temperature is below threshold', () {
    final telemetry = Telemetry(
      deviceId: 'dev1',
      timestamp: DateTime.now(),
      temperature: 25.0,
      humidity: 50.0,
      led: false,
    );
    final alert = evaluateAlert(telemetry, 30.0);
    expect(alert, isNull);
  });
}
