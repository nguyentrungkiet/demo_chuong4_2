@echo off
echo 🚀 Running IoT Classroom Mobile App
echo ====================================

echo Setting up environment...
set FLUTTER_PATH=D:\Downdload\flutter_windows_3.35.4-stable\flutter\bin

echo Changing to project directory...
cd /d "D:\SourceCode\chapter4_2\mobile_app"

echo Current directory: %CD%

echo Checking if pubspec.yaml exists...
if exist pubspec.yaml (
    echo ✅ Found pubspec.yaml
) else (
    echo ❌ pubspec.yaml not found!
    pause
    exit /b 1
)

echo.
echo 🌐 Running Flutter app on Chrome...
"%FLUTTER_PATH%\flutter.bat" run -d chrome

pause