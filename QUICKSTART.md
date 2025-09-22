# Quick Start Guide - IoT Classroom Mobile App

**Tác giả:** Nguyễn Trung Kiệt - TDMU

## 🚀 Hướng dẫn nhanh (5 phút)

### Bước 1: Cài đặt Flutter

**Windows (PowerShell):**
```powershell
# Tự động cài đặt Flutter
cd mobile_app
.\install-flutter-simple.ps1
```

**Manual:**
1. Download Flutter từ https://flutter.dev/
2. Giải nén và thêm vào PATH
3. Chạy `flutter doctor`

### Bước 2: Clone và Setup

```bash
git clone https://github.com/nguyentrungkiet/demo_chuong4_2.git
cd demo_chuong4_2/mobile_app
flutter pub get
```

### Bước 3: Chạy App

```bash
# Web (Chrome)
flutter run -d chrome

# Android (nếu có device/emulator)
flutter run -d android
```

## ✅ Kiểm tra nhanh

App chạy thành công khi bạn thấy:
- ✅ Dashboard với metric cards
- ✅ Bottom navigation (5 tabs)
- ✅ Charts hiển thị dữ liệu mock
- ✅ Console log "Web platform detected, using WebSocket instead of MQTT"

## 🔧 Troubleshoot nhanh

### Lỗi thường gặp:

1. **Flutter command not found**
   ```bash
   # Restart terminal sau khi cài Flutter
   # Hoặc thêm Flutter path thủ công
   ```

2. **Pub get failed**
   ```bash
   flutter clean
   flutter pub get
   ```

3. **Chrome not found**
   ```bash
   # Cài đặt Chrome browser
   # Hoặc chạy: flutter run -d web-server
   ```

## 📱 Tính năng chính

1. **Dashboard**: Real-time metrics và charts
2. **Devices**: Device control (LED, pump, etc.)
3. **Alerts**: Hệ thống cảnh báo thông minh
4. **Analytics**: Data analysis và trends
5. **Settings**: Configuration management

## 💡 Tips

- App hoạt động offline với mock data
- Không cần MQTT server để demo
- Responsive design cho mọi screen size
- Hot reload: Nhấn 'r' trong terminal

---

**Xem README.md đầy đủ để biết thêm chi tiết!**