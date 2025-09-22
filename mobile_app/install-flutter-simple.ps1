# Simple Flutter Install Script (No Admin Required)
# This script installs Flutter to user directory

$InstallPath = "$env:USERPROFILE\development"
$flutterUrl = "https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_3.16.0-stable.zip"
$downloadPath = "$env:TEMP\flutter.zip"
$flutterPath = "$InstallPath\flutter"

Write-Host "Flutter Installation Script (User Mode)" -ForegroundColor Green
Write-Host "=======================================" -ForegroundColor Green
Write-Host "Install location: $InstallPath" -ForegroundColor Cyan

try {
    # Create installation directory
    Write-Host "Creating directory: $InstallPath" -ForegroundColor Yellow
    New-Item -ItemType Directory -Force -Path $InstallPath | Out-Null

    # Check if Flutter already exists
    if (Test-Path "$flutterPath\bin\flutter.bat") {
        Write-Host "Flutter already installed!" -ForegroundColor Green
    } else {
        # Download Flutter
        Write-Host "Downloading Flutter SDK (this may take a few minutes)..." -ForegroundColor Yellow
        Invoke-WebRequest -Uri $flutterUrl -OutFile $downloadPath -UseBasicParsing

        # Extract Flutter
        Write-Host "Extracting Flutter SDK..." -ForegroundColor Yellow
        Expand-Archive -Path $downloadPath -DestinationPath $InstallPath -Force

        # Clean up download
        Remove-Item $downloadPath -Force
        Write-Host "Flutter extracted successfully!" -ForegroundColor Green
    }

    # Add to user PATH
    $flutterBin = "$flutterPath\bin"
    $userPath = [Environment]::GetEnvironmentVariable("Path", "User")
    
    if ($userPath -notlike "*$flutterBin*") {
        Write-Host "Adding Flutter to user PATH..." -ForegroundColor Yellow
        [Environment]::SetEnvironmentVariable("Path", "$userPath;$flutterBin", "User")
        Write-Host "Flutter added to PATH!" -ForegroundColor Green
    } else {
        Write-Host "Flutter already in PATH!" -ForegroundColor Green
    }

    # Refresh PATH for current session
    $env:Path = [Environment]::GetEnvironmentVariable("Path", "User") + ";" + [Environment]::GetEnvironmentVariable("Path", "Machine")

    Write-Host ""
    Write-Host "SUCCESS: Flutter installation completed!" -ForegroundColor Green
    Write-Host "Location: $flutterPath" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Next steps:" -ForegroundColor Yellow
    Write-Host "1. Close and reopen your terminal" -ForegroundColor White
    Write-Host "2. Run: flutter doctor" -ForegroundColor White
    Write-Host "3. Run: flutter pub get" -ForegroundColor White
    Write-Host "4. Run: flutter run" -ForegroundColor White
    Write-Host ""

    # Try to run flutter doctor
    Write-Host "Testing Flutter installation..." -ForegroundColor Yellow
    & "$flutterPath\bin\flutter.bat" --version

} catch {
    Write-Error "Installation failed: $_"
    Write-Host "Please try manual installation from: https://docs.flutter.dev/get-started/install/windows" -ForegroundColor Red
}