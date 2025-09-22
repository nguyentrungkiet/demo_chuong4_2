# IoT Classroom Mobile App

## Tính năng chính

### 📊 Dashboard & Monitoring
- Realtime telemetry monitoring (nhiệt độ, độ ẩm, LED)
- Live charts với fl_chart
- Device selection và connection status
- Metric cards với statistics

### 🔧 Device Management
- Danh sách thiết bị với trạng thái online/offline
- Điều khiển LED từ xa
- Chỉnh ngưỡng cảnh báo theo thiết bị
- Expandable device tiles

### 🚨 Alert System
- Cảnh báo thông minh khi vượt ngưỡng
- Native notifications (Android/iOS)
- Alert list với acknowledge functionality
- Badge notifications trên navigation

### 📈 Analytics (Mới!)
- Advanced analytics với multi-tab interface
- Temperature/humidity trend analysis
- Anomaly detection với background processing
- Export data ra CSV/JSON
- Share reports

### ⚙️ Settings & Configuration
- Chọn nguồn dữ liệu (MQTT/WebSocket Mock)
- Cấu hình URL connection
- Persistent settings với SharedPreferences
- Reset to defaults

### 🚀 Performance Optimizations
- Optimized telemetry buffer (500 samples/device)
- Background data processing với Isolates
- Efficient chart rendering
- Memory management

## Cách chạy

```sh
cd mobile_app
flutter pub get
flutter run --dart-define=MQTT_WS_URL=wss://broker.emqx.io:8084/mqtt --dart-define=WS_MOCK_URL=ws://localhost:8080
```

## Build Release

### Android APK
```sh
flutter build apk --release --dart-define=MQTT_WS_URL=wss://your-broker.com:8084/mqtt
```

### Android AAB (Google Play)
```sh
flutter build appbundle --release --dart-define=MQTT_WS_URL=wss://your-broker.com:8084/mqtt
```

### iOS
```sh
flutter build ios --release --dart-define=MQTT_WS_URL=wss://your-broker.com:8084/mqtt
```

## Kiến trúc

### State Management
- **Riverpod** cho reactive state management
- **Provider pattern** cho dependency injection
- **Family providers** cho device-specific state

### Data Flow
- **MQTT over WebSocket** cho realtime data
- **WebSocket Mock** cho development
- **Background processing** cho analytics
- **Local persistence** cho settings

### UI Architecture
- **Material Design** components
- **Responsive layouts** cho các screen size
- **Bottom navigation** với alert badges
- **Modular widgets** cho reusability

## Dependencies chính

- `flutter_riverpod`: State management
- `go_router`: Navigation
- `mqtt_client`: MQTT connectivity
- `fl_chart`: Advanced charting
- `flutter_local_notifications`: Native notifications
- `shared_preferences`: Local storage
- `path_provider` + `share_plus`: Data export

## Production Features ✅

- [x] **Build release** configuration
- [x] **Performance optimizations** với background processing
- [x] **Advanced analytics** với anomaly detection
- [x] **Data export** CSV/JSON với share functionality
- [x] **Production-ready** error handling
- [x] **Memory optimization** và efficient rendering
- [x] **Professional UI/UX** với Material Design

---

**App này đã sẵn sàng cho production deployment!** 🚀

Để chạy thử ngay:
1. `flutter pub get`
2. `flutter run` (sử dụng mock data)
3. Hoặc kết nối MQTT broker thật với `--dart-define`