# Flutter Auto-Install Script for Windows
# Run this script as Administrator in PowerShell

param(
    [string]$InstallPath = "C:\development",
    [switch]$AddToPath = $true
)

Write-Host "🚀 Flutter Auto-Install Script" -ForegroundColor Green
Write-Host "=================================" -ForegroundColor Green

# Check if running as Administrator
if (-NOT ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")) {
    Write-Error "This script must be run as Administrator. Please restart PowerShell as Administrator."
    exit 1
}

# Flutter download URL (stable version)
$flutterUrl = "https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_3.16.0-stable.zip"
$downloadPath = "$env:TEMP\flutter.zip"
$flutterPath = "$InstallPath\flutter"

try {
    # Create installation directory
    Write-Host "📁 Creating installation directory: $InstallPath" -ForegroundColor Yellow
    New-Item -ItemType Directory -Force -Path $InstallPath | Out-Null

    # Check if Flutter already exists
    if (Test-Path "$flutterPath\bin\flutter.bat") {
        Write-Host "✅ Flutter already installed at $flutterPath" -ForegroundColor Green
    } else {
        # Download Flutter
        Write-Host "⬇️  Downloading Flutter SDK..." -ForegroundColor Yellow
        Write-Host "   URL: $flutterUrl" -ForegroundColor Gray
        Invoke-WebRequest -Uri $flutterUrl -OutFile $downloadPath -UseBasicParsing

        # Extract Flutter
        Write-Host "📦 Extracting Flutter SDK..." -ForegroundColor Yellow
        Expand-Archive -Path $downloadPath -DestinationPath $InstallPath -Force

        # Clean up download
        Remove-Item $downloadPath -Force
        Write-Host "✅ Flutter SDK extracted successfully" -ForegroundColor Green
    }

    # Add to PATH if requested
    if ($AddToPath) {
        $flutterBin = "$flutterPath\bin"
        $currentPath = [Environment]::GetEnvironmentVariable("Path", "Machine")
        
        if ($currentPath -notlike "*$flutterBin*") {
            Write-Host "🔧 Adding Flutter to system PATH..." -ForegroundColor Yellow
            [Environment]::SetEnvironmentVariable("Path", "$currentPath;$flutterBin", "Machine")
            Write-Host "✅ Flutter added to PATH" -ForegroundColor Green
        } else {
            Write-Host "✅ Flutter already in PATH" -ForegroundColor Green
        }

        # Refresh PATH for current session
        $env:Path = [Environment]::GetEnvironmentVariable("Path", "Machine")
    }

    Write-Host ""
    Write-Host "🎉 Flutter installation completed!" -ForegroundColor Green
    Write-Host "📍 Installation location: $flutterPath" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "🔄 Next steps:" -ForegroundColor Yellow
    Write-Host "   1. Restart your terminal/VS Code" -ForegroundColor White
    Write-Host "   2. Run: flutter doctor" -ForegroundColor White
    Write-Host "   3. Run: flutter doctor --android-licenses" -ForegroundColor White
    Write-Host "   4. Navigate to your project and run: flutter pub get" -ForegroundColor White
    Write-Host ""

} catch {
    Write-Error "❌ Installation failed: $_"
    exit 1
}

# Try to run flutter doctor if Flutter is in PATH
try {
    Write-Host "🔍 Running flutter doctor..." -ForegroundColor Yellow
    & "$flutterPath\bin\flutter.bat" doctor
} catch {
    Write-Host "⚠️  Please restart terminal and run 'flutter doctor' manually" -ForegroundColor Yellow
}