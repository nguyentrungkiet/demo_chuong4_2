# Build Release Guide

## Android APK/AAB

### 1. Tạo keystore cho signing
```bash
keytool -genkey -v -keystore upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

### 2. Tạo key.properties
```
storePassword=your_store_password
keyPassword=your_key_password
keyAlias=upload
storeFile=upload-keystore.jks
```

### 3. Build commands
```bash
# Build APK
flutter build apk --release --dart-define=MQTT_WS_URL=wss://your-broker.com:8084/mqtt --dart-define=WS_MOCK_URL=ws://your-mock.com:8080

# Build AAB (cho Google Play)
flutter build appbundle --release --dart-define=MQTT_WS_URL=wss://your-broker.com:8084/mqtt

# Build với flavor (dev/prod)
flutter build apk --release --flavor prod --dart-define=MQTT_WS_URL=wss://prod-broker.com:8084/mqtt
```

## iOS IPA

### 1. Cấu hình signing trong Xcode
- Mở ios/Runner.xcworkspace
- Chọn team development
- Cấu hình Bundle ID

### 2. Build iOS
```bash
flutter build ios --release --dart-define=MQTT_WS_URL=wss://your-broker.com:8084/mqtt
```

## Build Scripts

### build.sh (Linux/Mac)
```bash
#!/bin/bash
echo "Building IoT Classroom App..."

# Build Android
flutter build apk --release \
  --dart-define=MQTT_WS_URL=wss://broker.emqx.io:8084/mqtt \
  --dart-define=WS_MOCK_URL=ws://localhost:8080 \
  --target-platform android-arm,android-arm64,android-x64

echo "Android APK built successfully!"
echo "Output: build/app/outputs/flutter-apk/app-release.apk"
```

### build.bat (Windows)
```batch
@echo off
echo Building IoT Classroom App...

flutter build apk --release ^
  --dart-define=MQTT_WS_URL=wss://broker.emqx.io:8084/mqtt ^
  --dart-define=WS_MOCK_URL=ws://localhost:8080 ^
  --target-platform android-arm,android-arm64,android-x64

echo Android APK built successfully!
echo Output: build\app\outputs\flutter-apk\app-release.apk
pause
```