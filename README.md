# IoT Classroom Mobile App - Demo Chapter 4.2

**Tác giả:** Nguyễn Trung Kiệt - TDMU  
**Mô tả:** Ứng dụng mobile IoT Classroom hoàn chỉnh được xây dựng bằng Flutter, hỗ trợ quản lý thiết bị IoT, giám sát dữ liệu real-time, phân tích và cảnh báo thông minh.

## 📱 Tổng quan

IoT Classroom Mobile App là một ứng dụng Flutter đa nền tảng được thiết kế để quản lý và giám sát hệ thống IoT trong môi trường giáo dục. Ứng dụng cung cấp giao diện trực quan để theo dõi dữ liệu sensor, điều khiển thiết bị và phân tích xu hướng.

### ✨ Tính năng chính

- **Dashboard Real-time**: Hiển thị dữ liệu sensor trực tiếp với biểu đồ động
- **Device Management**: Quản lý và điều khiển các thiết bị IoT
- **Alert System**: Hệ thống cảnh báo thông minh với ngưỡng tùy chỉnh
- **Analytics**: Phân tích xu hướng và phát hiện bất thường
- **Settings**: Cấu hình nguồn dữ liệu và thông số hệ thống
- **Multi-platform**: Hỗ trợ Android, iOS và Web

## 🛠 Yêu cầu hệ thống

### Phần mềm cần thiết

1. **Flutter SDK 3.35.4+**
   - Download từ: https://flutter.dev/docs/get-started/install
   - Hoặc sử dụng script tự động: `install-flutter-simple.ps1`

2. **Dart SDK** (đi kèm với Flutter)

3. **IDE/Editor**
   - VS Code với Flutter extension (khuyên dùng)
   - Android Studio
   - IntelliJ IDEA

4. **Platform-specific tools**
   - **Android**: Android SDK, Android Studio
   - **iOS**: Xcode (chỉ macOS)
   - **Web**: Chrome browser

### Yêu cầu phần cứng

- **RAM**: Tối thiểu 8GB (khuyên dùng 16GB+)
- **Storage**: Ít nhất 10GB trống
- **CPU**: Multi-core processor
- **Internet**: Kết nối ổn định để tải packages

## 🚀 Cài đặt

### Bước 1: Cài đặt Flutter

#### Tự động (Windows)
```powershell
# Chạy script tự động
.\mobile_app\install-flutter-simple.ps1
```

#### Thủ công
1. Tải Flutter SDK từ trang chủ
2. Giải nén vào thư mục (ví dụ: `D:\flutter`)
3. Thêm `D:\flutter\bin` vào PATH
4. Chạy `flutter doctor` để kiểm tra

### Bước 2: Clone repository

```bash
git clone https://github.com/nguyentrungkiet/demo_chuong4_2.git
cd demo_chuong4_2/mobile_app
```

### Bước 3: Cài đặt dependencies

```bash
flutter pub get
```

### Bước 4: Kiểm tra cấu hình

```bash
flutter doctor
```

Đảm bảo tất cả checkmarks ✓ hiển thị xanh.

## 📋 Cấu hình

### Environment Variables

Tạo file `.env` trong thư mục `mobile_app/`:

```env
# MQTT Configuration
MQTT_WS_URL=wss://broker.emqx.io:8084/mqtt
MQTT_CLIENT_ID=iot_classroom_app
MQTT_USERNAME=your_username
MQTT_PASSWORD=your_password

# WebSocket Configuration  
WS_URL=ws://localhost:8080
WS_RECONNECT_INTERVAL=5000

# App Configuration
DEBUG_MODE=true
LOG_LEVEL=info
```

### MQTT Broker Setup

1. **Sử dụng broker public** (demo):
   - URL: `wss://broker.emqx.io:8084/mqtt`
   - Không cần authentication

2. **Sử dụng broker riêng**:
   - Cập nhật `MQTT_WS_URL` trong env
   - Cấu hình username/password

### WebSocket Server (Optional)

Nếu muốn sử dụng WebSocket thay vì MQTT:

```javascript
// server.js - Node.js WebSocket server example
const WebSocket = require('ws');
const wss = new WebSocket.Server({ port: 8080 });

wss.on('connection', (ws) => {
  console.log('Client connected');
  
  // Send mock data every 2 seconds
  const interval = setInterval(() => {
    const data = {
      deviceId: 'sensor_01',
      temperature: 20 + Math.random() * 15,
      humidity: 40 + Math.random() * 40,
      timestamp: new Date().toISOString()
    };
    ws.send(JSON.stringify(data));
  }, 2000);
  
  ws.on('close', () => {
    clearInterval(interval);
    console.log('Client disconnected');
  });
});
```

## 🏃‍♂️ Chạy ứng dụng

### Web (Chrome)

```bash
flutter run -d chrome
```

### Android

```bash
# Kết nối thiết bị Android hoặc khởi động emulator
flutter run -d android
```

### iOS (macOS only)

```bash
flutter run -d ios
```

### Build release

```bash
# Web
flutter build web

# Android APK
flutter build apk

# iOS (macOS only)
flutter build ios
```

## 📱 Hướng dẫn sử dụng

### 1. Dashboard

- **Mục đích**: Trang chủ hiển thị tổng quan hệ thống
- **Tính năng**:
  - Hiển thị dữ liệu real-time từ sensors
  - Biểu đồ nhiệt độ, độ ẩm theo thời gian
  - Trạng thái kết nối thiết bị
  - Metric cards với số liệu tổng hợp

### 2. Devices

- **Mục đích**: Quản lý và điều khiển thiết bị IoT
- **Tính năng**:
  - Danh sách tất cả thiết bị đã kết nối
  - Điều khiển LED, relay, pump
  - Cài đặt ngưỡng cảnh báo
  - Monitor trạng thái thiết bị

### 3. Alerts

- **Mục đích**: Quản lý cảnh báo và thông báo
- **Tính năng**:
  - Danh sách cảnh báo theo mức độ
  - Filter theo thời gian, loại cảnh báo
  - Chi tiết từng alert
  - Mark as read/unread

### 4. Analytics

- **Mục đích**: Phân tích dữ liệu và xu hướng
- **Tính năng**:
  - Biểu đồ phân tích theo khoảng thời gian
  - Phát hiện anomaly
  - Export dữ liệu CSV/JSON
  - Báo cáo tự động

### 5. Settings

- **Mục đích**: Cấu hình hệ thống
- **Tính năng**:
  - Chuyển đổi nguồn dữ liệu (MQTT/WebSocket)
  - Cài đặt refresh interval
  - Export/Import cấu hình
  - Theme và ngôn ngữ

## 🔧 Troubleshooting

### Lỗi thường gặp

#### 1. Flutter command not found
```bash
# Kiểm tra PATH
echo $PATH  # Linux/Mac
echo $env:PATH  # Windows PowerShell

# Thêm Flutter vào PATH
export PATH="$PATH:[PATH_TO_FLUTTER]/flutter/bin"  # Linux/Mac
```

#### 2. Pub get failed
```bash
# Clear cache và retry
flutter clean
flutter pub cache repair
flutter pub get
```

#### 3. Web platform not supported
```bash
# Enable web support
flutter config --enable-web
flutter create --platforms web .
```

#### 4. MQTT connection failed
- Kiểm tra internet connection
- Verify MQTT broker URL
- Check firewall settings
- App sẽ tự động fallback sang mock data

#### 5. Build errors
```bash
# Clean và rebuild
flutter clean
flutter pub get
flutter run
```

### Performance Issues

1. **Slow startup**: 
   - Chạy `flutter run --release` cho performance tốt hơn
   - Check available RAM

2. **High memory usage**:
   - Restart app periodically
   - Clear browser cache (for web)

3. **Laggy animations**:
   - Enable hardware acceleration
   - Close other apps

## 📁 Cấu trúc project

```
mobile_app/
├── lib/
│   ├── core/              # Core utilities, config
│   ├── models/            # Data models
│   ├── providers/         # Riverpod state management
│   ├── routing/           # App navigation
│   ├── screens/           # UI screens
│   ├── services/          # Business logic services
│   └── widgets/           # Reusable UI components
├── test/                  # Unit tests
├── web/                   # Web platform files
├── android/               # Android platform files
├── ios/                   # iOS platform files
└── pubspec.yaml          # Dependencies
```

### Key Components

- **Models**: Telemetry, Device, Alert data structures
- **Providers**: State management với Riverpod
- **Services**: MQTT, WebSocket, Background processing
- **Screens**: 5 main screens với bottom navigation
- **Widgets**: Reusable components (charts, cards, tiles)

## 🧪 Testing

### Unit Tests

```bash
# Chạy tất cả tests
flutter test

# Test specific file
flutter test test/models/telemetry_test.dart

# Test với coverage
flutter test --coverage
```

### Integration Tests

```bash
# Android
flutter drive --target=test_driver/app.dart

# Web
flutter drive --target=test_driver/app.dart -d web-server
```

## 📦 Dependencies chính

### Production Dependencies

- **flutter_riverpod**: State management
- **go_router**: Navigation
- **mqtt_client**: MQTT connectivity  
- **web_socket_channel**: WebSocket support
- **fl_chart**: Charts và visualizations
- **flutter_local_notifications**: Push notifications
- **shared_preferences**: Local storage
- **logger**: Logging system

### Development Dependencies

- **flutter_test**: Testing framework
- **flutter_lints**: Code analysis
- **mockito**: Mocking for tests

## 🚀 Deployment

### Web Deployment

1. **Build**:
   ```bash
   flutter build web --release
   ```

2. **Deploy**:
   - Copy `build/web/` contents to web server
   - Configure routing for SPA
   - Enable HTTPS

### Android Deployment

1. **Setup signing**:
   - Tạo keystore
   - Cấu hình `android/app/build.gradle`

2. **Build**:
   ```bash
   flutter build apk --release
   flutter build appbundle --release
   ```

3. **Deploy**:
   - Upload to Google Play Console
   - Hoặc distribute APK directly

### iOS Deployment

1. **Setup**:
   - Xcode project configuration
   - Apple Developer account
   - Provisioning profiles

2. **Build**:
   ```bash
   flutter build ios --release
   ```

3. **Deploy**:
   - Archive in Xcode
   - Upload to App Store Connect

## 🤝 Contributing

### Development Setup

1. Fork repository
2. Create feature branch
3. Make changes
4. Add tests
5. Submit pull request

### Code Standards

- Follow Flutter/Dart conventions
- Use meaningful variable names
- Comment complex logic
- Add tests for new features
- Keep functions small and focused

### Git Workflow

```bash
# Create feature branch
git checkout -b feature/new-feature

# Make changes and commit
git add .
git commit -m "feat: add new dashboard widget"

# Push and create PR
git push origin feature/new-feature
```

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 👨‍💻 Tác giả

**Nguyễn Trung Kiệt**  
Đại học Thủ Dầu Một (TDMU)  
Email: kietnguyen@tdmu.edu.vn  
GitHub: [@nguyentrungkiet](https://github.com/nguyentrungkiet)

## 🙏 Acknowledgments

- Flutter team cho framework tuyệt vời
- Riverpod cho state management solution
- FL Chart cho beautiful charts
- EMQX cho public MQTT broker
- TDMU cho môi trường học tập

## 📞 Support

Nếu gặp vấn đề hoặc có câu hỏi:

1. Check [Issues](https://github.com/nguyentrungkiet/demo_chuong4_2/issues)
2. Tạo new issue với detailed description
3. Contact: kietnguyen@tdmu.edu.vn

---

**Phiên bản**: 1.0.0  
**Cập nhật cuối**: September 22, 2025  
**Status**: ✅ Production Ready