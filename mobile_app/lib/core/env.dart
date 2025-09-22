import 'package:flutter/foundation.dart';

class Env {
  static const mqttWsUrl = String.fromEnvironment(
    'MQTT_WS_URL',
    defaultValue: 'wss://broker.emqx.io:8084/mqtt',
  );
  static const wsMockUrl = String.fromEnvironment(
    'WS_MOCK_URL',
    defaultValue: 'ws://localhost:8080',
  );
}
