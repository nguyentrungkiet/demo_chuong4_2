# ⚠️ COPILOT: READ ME FIRST — Flutter IoT Mobile Dashboard (ESP32-C3/S3)

<!-- COPILOT: ALWAYS READ THIS FILE FIRST BEFORE WRITING ANY CODE -->

**Bạn là GitHub Copilot.** Hãy đọc kỹ file này **trước** khi tạo mã nguồn cho dự án.

## 1) Mục tiêu demo
- Ứng dụng **di động Flutter** (Android/iOS) để:
  - **Giám sát thời gian thực** các giá trị **nhiệt độ** và **độ ẩm** từ thiết bị ESP32-C3/S3.
  - **Điều khiển LED** (bật/tắt) theo từng thiết bị.
  - **Cảnh báo vượt ngưỡng** (banner trong app + **local notification**).
- Hỗ trợ **hai chế độ dữ liệu**:
  1) **MQTT over WebSocket** (broker ví dụ Mosquitto `ws://host:9001`).
  2) **WS mock** (WebSocket đến server mô phỏng khi dạy/offline).
- Code sạch, có README hướng dẫn, có mô hình **state management** rõ ràng.

## 2) Phạm vi thiết bị & cảm biến
- Bo: **ESP32-C3** hoặc **ESP32-S3**.
- LED: 1 GPIO (mặc định `GPIO2`, cấu hình trong firmware).
- Cảm biến: **DHT22** (nhiệt độ, độ ẩm).
- Không có phần cứng? Dùng **WS mock** từ server hoặc **data simulator** trong app (tùy chọn).

## 3) Kiến trúc & Công nghệ
- **Flutter** (>=3.22), **Dart**.
- **State management**: khuyến nghị **Riverpod** (hoặc Bloc nếu hợp lý).
- **Realtime**:
  - MQTT: package `mqtt_client` (WebSocket).
  - WS mock: package `web_socket_channel`.
- **Biểu đồ**: `fl_chart`.
- **Local notifications**: `flutter_local_notifications` (Android/iOS).
- **Persistence nhẹ**: `shared_preferences` (lưu ngưỡng, lựa chọn nguồn dữ liệu, thiết bị mặc định).
- **Routing**: `go_router` (hoặc `flutter` Navigator 2.0).
- **Lập cấu hình runtime**: `--dart-define` (URL, ngưỡng mặc định).

## 4) Chuẩn dữ liệu & Topics (giống web dashboard)
- **Telemetry** (thiết bị → app)
  - Topic: `iot/classroom/<deviceId>/telemetry`
  - JSON:
    ```json
    {
      "ts": 1690000000000,
      "temperature": 31.5,
      "humidity": 52.3,
      "led": false,
      "deviceId": "c3-01"
    }
    ```
- **Control** (app → thiết bị)
  - Topic: `iot/classroom/<deviceId>/control`
  - JSON ví dụ:
    ```json
    { "led": true, "threshold": { "temperatureHigh": 32, "humidityLow": 35 } }
    ```

## 5) Model (Dart) — yêu cầu Copilot tạo
```dart
class Telemetry {
  final String deviceId;
  final int ts; // epoch ms
  final double? temperature;
  final double? humidity;
  final bool? led;
  const Telemetry({required this.deviceId, required this.ts, this.temperature, this.humidity, this.led});
  factory Telemetry.fromJson(Map<String, dynamic> j) => Telemetry(
    deviceId: j['deviceId'] as String,
    ts: (j['ts'] as num).toInt(),
    temperature: (j['temperature'] as num?)?.toDouble(),
    humidity: (j['humidity'] as num?)?.toDouble(),
    led: j['led'] as bool?,
  );
  Map<String, dynamic> toJson() => {
    'deviceId': deviceId, 'ts': ts, 'temperature': temperature, 'humidity': humidity, 'led': led,
  };
}

class ControlCommand {
  final String deviceId;
  final bool? led;
  final double? temperatureHigh;
  final double? humidityLow;
  const ControlCommand({required this.deviceId, this.led, this.temperatureHigh, this.humidityLow});
  Map<String, dynamic> toJson() => {
    'deviceId': deviceId,
    if (led != null) 'led': led,
    if (temperatureHigh != null || humidityLow != null)
      'threshold': {'temperatureHigh': temperatureHigh, 'humidityLow': humidityLow},
  };
}

class AlertEntry {
  final String id;
  final String deviceId;
  final String metric; // "temperature" | "humidity"
  final double value;
  final double threshold;
  final int ts;
  bool acknowledged;
  AlertEntry({required this.id, required this.deviceId, required this.metric, required this.value, required this.threshold, required this.ts, this.acknowledged=false});
}
