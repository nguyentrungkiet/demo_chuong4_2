# 🚀 HƯỚNG DẪN CÀI ĐẶT FLUTTER

## ❌ Lỗi hiện tại
Flutter SDK chưa được cài đặt trên hệ thống của bạn.

## 📥 CÁCH CÀI ĐẶT FLUTTER

### Bước 1: Download Flutter SDK
1. Truy cập: https://docs.flutter.dev/get-started/install/windows
2. Download Flutter SDK for Windows
3. Hoặc download trực tiếp: https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_3.16.0-stable.zip

### Bước 2: Giải nén và cài đặt
```powershell
# Tạo thư mục cho Flutter
New-Item -ItemType Directory -Force -Path "C:\development"

# Giải nén Flutter SDK vào C:\development\flutter
# (Sau khi download, giải nén file zip)
```

### Bước 3: Thêm Flutter vào PATH
```powershell
# Mở PowerShell as Administrator và chạy:
$env:Path += ";C:\development\flutter\bin"

# Hoặc thêm vĩnh viễn:
[Environment]::SetEnvironmentVariable("Path", $env:Path + ";C:\development\flutter\bin", "Machine")
```

### Bước 4: Kiểm tra cài đặt
```powershell
flutter doctor
```

## 🏃‍♂️ SCRIPT TỰ ĐỘNG (WINDOWS)

Chạy script này trong PowerShell as Administrator:

```powershell
# Download và cài đặt Flutter tự động
$flutterUrl = "https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_3.16.0-stable.zip"
$downloadPath = "$env:TEMP\flutter.zip"
$installPath = "C:\development"

# Tạo thư mục cài đặt
New-Item -ItemType Directory -Force -Path $installPath

# Download Flutter
Write-Host "Downloading Flutter SDK..."
Invoke-WebRequest -Uri $flutterUrl -OutFile $downloadPath

# Giải nén
Write-Host "Extracting Flutter SDK..."
Expand-Archive -Path $downloadPath -DestinationPath $installPath -Force

# Thêm vào PATH
$flutterBin = "$installPath\flutter\bin"
$currentPath = [Environment]::GetEnvironmentVariable("Path", "Machine")
if ($currentPath -notlike "*$flutterBin*") {
    [Environment]::SetEnvironmentVariable("Path", "$currentPath;$flutterBin", "Machine")
    Write-Host "Added Flutter to PATH"
}

# Làm mới PATH cho session hiện tại
$env:Path = [Environment]::GetEnvironmentVariable("Path", "Machine")

Write-Host "Flutter installation completed!"
Write-Host "Please restart your terminal and run: flutter doctor"
```

## ⚡ CÁCH NHANH - SỬ DỤNG CHOCOLATEY

Nếu có Chocolatey:
```powershell
# Cài đặt Flutter qua Chocolatey
choco install flutter

# Hoặc sử dụng winget
winget install --id=Google.Flutter --source=winget
```

## 🔧 SAU KHI CÀI FLUTTER

### 1. Kiểm tra môi trường:
```bash
flutter doctor
```

### 2. Cài đặt Android toolchain:
```bash
flutter doctor --android-licenses
```

### 3. Quay lại project và chạy:
```bash
cd D:\SourceCode\chapter4_2\mobile_app
flutter pub get
flutter run
```

## 📱 YÊU CẦU BỔ SUNG

### Android Development:
- Android Studio hoặc Android SDK
- Java/Kotlin development kit

### VS Code Extensions:
- Flutter extension
- Dart extension

---

**Sau khi cài đặt Flutter, hãy restart terminal và chạy lại project!**