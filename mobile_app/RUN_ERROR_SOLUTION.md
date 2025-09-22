# ❌ CHẠY THỬ APP - THIẾU FLUTTER SDK

## 🔍 Vấn đề hiện tại
Bạn đã chạy `flutter run` nhưng gặp lỗi vì **Flutter SDK chưa được cài đặt** trên hệ thống.

```
flutter : The term 'flutter' is not recognized...
```

## 🚀 GIẢI PHÁP - 3 CÁCH CÀI FLUTTER

### 🎯 CÁCH 1: TỰ ĐỘNG (KHUYẾN NGHỊ)
Chạy script PowerShell này **với quyền Administrator**:

```powershell
# Mở PowerShell as Administrator, rồi chạy:
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
.\install-flutter.ps1
```

### 🎯 CÁCH 2: THỦ CÔNG
1. **Download Flutter:**
   - Truy cập: https://docs.flutter.dev/get-started/install/windows
   - Download file: `flutter_windows_3.16.0-stable.zip`

2. **Cài đặt:**
   ```powershell
   # Tạo thư mục
   New-Item -ItemType Directory -Force -Path "C:\development"
   
   # Giải nén Flutter vào C:\development\flutter
   # (Dùng WinRAR/7-Zip để giải nén)
   ```

3. **Thêm vào PATH:**
   ```powershell
   # Thêm C:\development\flutter\bin vào PATH
   $env:Path += ";C:\development\flutter\bin"
   ```

### 🎯 CÁCH 3: PACKAGE MANAGER
Nếu có **Chocolatey**:
```powershell
choco install flutter
```

## ✅ KIỂM TRA SAU KHI CÀI

### 1. Restart Terminal
Đóng và mở lại PowerShell/Command Prompt

### 2. Kiểm tra Flutter
```bash
flutter --version
flutter doctor
```

### 3. Cài Android licenses (nếu cần)
```bash
flutter doctor --android-licenses
```

### 4. Quay lại project và chạy
```bash
cd D:\SourceCode\chapter4_2\mobile_app
flutter pub get
flutter run
```

## 📱 CHẠY APP

Sau khi cài Flutter thành công:

```bash
# Bước 1: Cài dependencies
flutter pub get

# Bước 2: Kiểm tra thiết bị
flutter devices

# Bước 3: Chạy app (debug mode)
flutter run

# Hoặc build APK
flutter build apk --debug
```

## 🔧 YÊU CẦU BỔ SUNG

### Để chạy trên Android:
- **Android Studio** hoặc **Android SDK**
- **Java Development Kit (JDK)**
- **Android emulator** hoặc **thiết bị thật**

### Để chạy trên web:
- **Chrome browser**
- Chạy: `flutter run -d chrome`

## 🎯 QUICK START

1. **Cài Flutter** (chọn 1 trong 3 cách trên)
2. **Restart terminal**
3. **Chạy lệnh:**
   ```bash
   cd D:\SourceCode\chapter4_2\mobile_app
   flutter doctor
   flutter pub get
   flutter run
   ```

## 📞 SUPPORT

Nếu gặp vấn đề:
1. Chạy: `.\check-flutter.bat` để kiểm tra môi trường
2. Xem file: `FLUTTER_SETUP.md` để biết chi tiết
3. Chạy: `flutter doctor -v` để xem thông tin chi tiết

---

**⏱️ Thời gian cài đặt:** 5-10 phút  
**💾 Dung lượng:** ~1.5GB cho Flutter SDK  
**🎯 Sau khi cài:** App sẽ chạy ngay lập tức!