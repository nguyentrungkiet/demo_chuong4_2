import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_app/providers/alerts_provider.dart';
import 'package:mobile_app/models/alert_entry.dart';

void main() {
  group('Alerts Provider Tests', () {
    test('should add alert to list', () {
      final container = ProviderContainer();
      final alertsNotifier = container.read(alertsProvider.notifier);
      
      final alert = AlertEntry(
        id: '1',
        deviceId: 'ESP32-001',
        timestamp: DateTime.now(),
        message: 'Test alert',
      );
      
      alertsNotifier.add(alert);
      
      final alerts = container.read(alertsProvider);
      expect(alerts.length, 1);
      expect(alerts.first.id, '1');
      expect(alerts.first.acknowledged, false);
      
      container.dispose();
    });
    
    test('should acknowledge alert', () {
      final container = ProviderContainer();
      final alertsNotifier = container.read(alertsProvider.notifier);
      
      final alert = AlertEntry(
        id: '1',
        deviceId: 'ESP32-001',
        timestamp: DateTime.now(),
        message: 'Test alert',
      );
      
      alertsNotifier.add(alert);
      alertsNotifier.acknowledge('1');
      
      final alerts = container.read(alertsProvider);
      expect(alerts.first.acknowledged, true);
      
      container.dispose();
    });
  });
}