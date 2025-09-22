import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:async';
import '../core/config.dart';
import 'telemetry_buffer_provider.dart';

final onlineStatusProvider = StateNotifierProvider.family<OnlineStatusNotifier, bool, String>(
  (ref, deviceId) => OnlineStatusNotifier(ref, deviceId),
);

class OnlineStatusNotifier extends StateNotifier<bool> {
  final Ref ref;
  final String deviceId;
  Timer? _timer;

  OnlineStatusNotifier(this.ref, this.deviceId) : super(false) {
    _listen();
  }

  void _listen() {
    ref.listen<List<dynamic>>(
      telemetryBufferProvider(deviceId).select((b) => b.values),
      (prev, next) {
        _timer?.cancel();
        state = true;
        _timer = Timer(AppConfig.offlineTimeout, () => state = false);
      },
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
