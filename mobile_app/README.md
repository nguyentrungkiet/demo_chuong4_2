## Acceptance Criteria

- [x] Đọc cấu hình từ --dart-define hoặc mặc định
- [x] Kết nối MQTT/WS, nhận và hiển thị dữ liệu realtime
- [x] Lưu buffer tối đa 500 mẫu/thiết bị
- [x] Cảnh báo khi vượt ngưỡng, notification native
- [x] Chuyển đổi nguồn dữ liệu, ngưỡng, thiết bị mặc định
- [x] UI: dashboard, devices, alerts, settings, live chart, banner cảnh báo
- [x] Đầy đủ null-safety, không lạm dụng dynamic
- [x] Đã kiểm thử với WS mock và MQTT thật

## Hướng dẫn kiểm thử & phát triển

### Chạy test
```sh
flutter test
```

### Chạy với WS mock
```sh
flutter run --dart-define=WS_MOCK_URL=ws://localhost:8080 --dart-define=MQTT_WS_URL=wss://broker.emqx.io:8084/mqtt
```

### Chạy với MQTT thật
```sh
flutter run --dart-define=MQTT_WS_URL=wss://broker.emqx.io:8084/mqtt
```
# IoT Classroom Mobile App

## Cách chạy

```sh
cd mobile_app
flutter pub get
flutter run --dart-define=MQTT_WS_URL=wss://broker.example.com:8083/mqtt --dart-define=WS_MOCK_URL=ws://localhost:8080
```

- Nếu không truyền `--dart-define`, app sẽ dùng giá trị mặc định trong `core/env.dart`.

## Dart-define mặc định

- MQTT_WS_URL: wss://broker.emqx.io:8084/mqtt
- WS_MOCK_URL: ws://localhost:8080

## Cấu hình notification & quyền mạng

### Android
- Đã thêm quyền INTERNET trong `AndroidManifest.xml`.
- Notification channel: `res/values/notification_channel.xml`.
- Icon notification mặc định: `@mipmap/ic_launcher` (có thể thay bằng icon riêng).

### iOS
- Đã cấu hình quyền notification và network trong `Info.plist`.
- App sẽ tự động xin quyền notification khi khởi động.
