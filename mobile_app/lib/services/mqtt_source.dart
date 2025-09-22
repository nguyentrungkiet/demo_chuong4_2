import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_server_client.dart';
import '../core/env.dart';
import '../models/telemetry.dart';
import '../models/control_command.dart';

class MqttSource {
  late MqttServerClient _client;
  StreamController<Telemetry>? _telemetryController;
  bool _isConnected = false;
  
  Stream<Telemetry> get telemetryStream => _telemetryController!.stream;
  bool get isConnected => _isConnected;

  Future<void> connect() async {
    try {
      // Check if running on web platform
      if (kIsWeb) {
        print('MQTT not supported on web platform, using fallback...');
        throw UnsupportedError('MQTT not supported on web platform');
      }
      
      final uri = Uri.parse(Env.mqttWsUrl);
      _client = MqttServerClient.withPort(uri.host, 'flutter_client_${DateTime.now().millisecondsSinceEpoch}', uri.port);
      
      _client.logging(on: false);
      _client.useWebSocket = true;
      _client.websocketProtocols = ['mqtt'];
      _client.keepAlivePeriod = 20;
      _client.connectTimeoutPeriod = 10000;
      _client.onDisconnected = _onDisconnected;
      _client.onConnected = _onConnected;
      
      _telemetryController = StreamController<Telemetry>.broadcast();
      
      final connMessage = MqttConnectMessage()
          .withClientIdentifier(_client.clientIdentifier)
          .startClean()
          .withWillQos(MqttQos.atLeastOnce);
      _client.connectionMessage = connMessage;
      
      print('Connecting to MQTT: ${uri.host}:${uri.port}');
      await _client.connect();
      
      if (_client.connectionStatus?.state == MqttConnectionState.connected) {
        print('MQTT Connected successfully');
        _isConnected = true;
        
        // Subscribe to telemetry topic
        _client.subscribe('iot/classroom/+/telemetry', MqttQos.atMostOnce);
        _client.updates!.listen(_onMessage);
      } else {
        throw Exception('MQTT connection failed: ${_client.connectionStatus?.returnCode}');
      }
    } catch (e) {
      print('MQTT connection error: $e');
      _isConnected = false;
      // Don't rethrow - let app continue with fallback
    }
  }

  void _onConnected() {
    print('MQTT client connected');
    _isConnected = true;
  }

  void _onDisconnected() {
    print('MQTT client disconnected');
    _isConnected = false;
    _telemetryController?.close();
  }

  void _onMessage(List<MqttReceivedMessage<MqttMessage>> events) {
    for (final event in events) {
      try {
        final rec = event.payload as MqttPublishMessage;
        final payload = MqttPublishPayload.bytesToStringAsString(rec.payload.message);
        
        if (payload.isNotEmpty) {
          final jsonData = jsonDecode(payload) as Map<String, dynamic>;
          final telemetry = Telemetry.fromJson(jsonData);
          _telemetryController?.add(telemetry);
          print('Received telemetry: ${telemetry.deviceId} - ${telemetry.temperature}°C');
        }
      } catch (e) {
        print('Error parsing MQTT message: $e');
      }
    }
  }

  void publishControl(String deviceId, ControlCommand cmd) {
    if (!_isConnected) {
      print('MQTT not connected, cannot send control command');
      return;
    }
    
    try {
      final topic = 'iot/classroom/$deviceId/control';
      final payload = jsonEncode(cmd.toJson());
      final builder = MqttClientPayloadBuilder();
      builder.addString(payload);
      
      _client.publishMessage(topic, MqttQos.atMostOnce, builder.payload!);
      print('Published control command to $topic: $payload');
    } catch (e) {
      print('Error publishing control command: $e');
    }
  }

  void disconnect() {
    _client.disconnect();
    _isConnected = false;
  }
}
