@echo off
echo 🚀 Flutter Environment Check
echo ===========================

echo.
echo Checking Flutter installation...

where flutter >nul 2>&1
if %errorlevel% == 0 (
    echo ✅ Flutter found in PATH
    echo.
    echo Running flutter doctor...
    flutter doctor
    echo.
    echo Running flutter pub get...
    flutter pub get
    echo.
    echo ✅ Ready to run: flutter run
) else (
    echo ❌ Flutter NOT found in PATH
    echo.
    echo 📥 Please install Flutter first:
    echo    1. Download from: https://docs.flutter.dev/get-started/install/windows
    echo    2. Or run: install-flutter.ps1 (as Administrator)
    echo    3. Or use: winget install Google.Flutter
    echo.
    echo 🔧 Manual installation steps:
    echo    1. Download Flutter SDK zip
    echo    2. Extract to C:\development\flutter
    echo    3. Add C:\development\flutter\bin to PATH
    echo    4. Restart terminal and run this script again
)

echo.
pause