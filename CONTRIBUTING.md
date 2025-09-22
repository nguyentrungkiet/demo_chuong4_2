# Contributing to IoT Classroom Mobile App

**Tác giả:** Nguyễn Trung Kiệt - TDMU

Cảm ơn bạn đã quan tâm đến việc đóng góp cho dự án IoT Classroom Mobile App! Đây là hướng dẫn chi tiết về cách tham gia phát triển.

## 🤝 Cách đóng góp

### 1. Báo cáo lỗi (Bug Reports)

Khi gặp lỗi, vui lòng tạo issue với thông tin:

- **Mô tả lỗi**: Diễn tả chi tiết lỗi xảy ra
- **Các bước tái hiện**: Liệt kê từng bước để tái hiện lỗi
- **Môi trường**: OS, Flutter version, browser, device
- **Screenshots**: Đính kèm ảnh nếu có thể
- **Logs**: Console logs hoặc error messages

### 2. Đề xuất tính năng (Feature Requests)

Khi đề xuất tính năng mới:

- **Mô tả tính năng**: Giải thích rõ tính năng mong muốn
- **Lý do cần thiết**: Vì sao tính năng này hữu ích
- **Use cases**: Các trường hợp sử dụng cụ thể
- **Mockups**: Thiết kế UI nếu có thể

### 3. Code Contributions

#### Quy trình phát triển:

1. **Fork repository**
   ```bash
   # Fork trên GitHub UI
   # Clone fork về local
   git clone https://github.com/yourusername/demo_chuong4_2.git
   ```

2. **Tạo branch mới**
   ```bash
   git checkout -b feature/amazing-feature
   # hoặc
   git checkout -b bugfix/fix-issue-123
   ```

3. **Phát triển**
   ```bash
   # Làm thay đổi
   # Test kỹ lưởng
   flutter test
   ```

4. **Commit**
   ```bash
   git add .
   git commit -m "feat: add amazing new feature"
   ```

5. **Push và tạo PR**
   ```bash
   git push origin feature/amazing-feature
   # Tạo Pull Request trên GitHub
   ```

## 📋 Coding Standards

### Dart/Flutter Conventions

```dart
// ✅ Good
class TelemetryProvider extends StateNotifier<List<Telemetry>> {
  TelemetryProvider() : super([]);
  
  Future<void> fetchData() async {
    try {
      final data = await _service.getData();
      state = data;
    } catch (error) {
      logger.error('Failed to fetch data: $error');
      rethrow;
    }
  }
}

// ❌ Bad
class telemetryProvider extends StateNotifier {
  fetchData() {
    var data = service.getData();
    state = data;
  }
}
```

### Naming Conventions

- **Classes**: PascalCase (`TelemetryProvider`)
- **Variables/Functions**: camelCase (`fetchData`)
- **Constants**: UPPER_SNAKE_CASE (`DEFAULT_TIMEOUT`)
- **Files**: snake_case (`telemetry_provider.dart`)

### Code Organization

```dart
// Import order:
// 1. Dart core
import 'dart:async';
import 'dart:math';

// 2. Flutter
import 'package:flutter/material.dart';

// 3. Third-party packages
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

// 4. Internal imports
import '../models/telemetry.dart';
import '../services/mqtt_service.dart';
```

### Documentation

```dart
/// Service for handling MQTT connections and data streaming.
/// 
/// This service manages the connection to MQTT broker, subscribes to topics,
/// and provides real-time data streams for the application.
/// 
/// Example usage:
/// ```dart
/// final service = MqttService();
/// await service.connect();
/// final stream = service.telemetryStream;
/// ```
class MqttService {
  /// Connects to the MQTT broker with configured settings.
  /// 
  /// Throws [MqttConnectionException] if connection fails.
  Future<void> connect() async {
    // Implementation
  }
}
```

## 🧪 Testing Guidelines

### Unit Tests

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_app/models/telemetry.dart';

void main() {
  group('Telemetry Model', () {
    test('should create Telemetry from JSON', () {
      // Arrange
      final json = {
        'deviceId': 'sensor_01',
        'temperature': 25.5,
        'humidity': 60.0,
        'timestamp': '2025-09-22T10:00:00Z',
      };

      // Act
      final telemetry = Telemetry.fromJson(json);

      // Assert
      expect(telemetry.deviceId, equals('sensor_01'));
      expect(telemetry.temperature, equals(25.5));
      expect(telemetry.humidity, equals(60.0));
    });
  });
}
```

### Widget Tests

```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_app/widgets/metric_card.dart';

void main() {
  testWidgets('MetricCard displays title and value', (tester) async {
    // Arrange
    await tester.pumpWidget(
      MaterialApp(
        home: MetricCard(
          title: 'Temperature',
          value: '25.5°C',
          icon: Icons.thermostat,
        ),
      ),
    );

    // Assert
    expect(find.text('Temperature'), findsOneWidget);
    expect(find.text('25.5°C'), findsOneWidget);
    expect(find.byIcon(Icons.thermostat), findsOneWidget);
  });
}
```

## 🚀 Development Setup

### Required Tools

1. **Flutter SDK 3.35.4+**
2. **VS Code** với extensions:
   - Flutter
   - Dart
   - GitLens
   - Error Lens

3. **Git** với cấu hình:
   ```bash
   git config --global user.name "Your Name"
   git config --global user.email "your.email@example.com"
   ```

### Local Development

```bash
# Clone repository
git clone https://github.com/nguyentrungkiet/demo_chuong4_2.git
cd demo_chuong4_2/mobile_app

# Install dependencies
flutter pub get

# Run tests
flutter test

# Start development server
flutter run -d chrome

# Code analysis
flutter analyze
```

## 📝 Commit Message Format

Sử dụng [Conventional Commits](https://www.conventionalcommits.org/):

```
type(scope): description

[optional body]

[optional footer]
```

### Types:
- `feat`: Tính năng mới
- `fix`: Sửa lỗi
- `docs`: Thay đổi documentation
- `style`: Code formatting (không ảnh hưởng logic)
- `refactor`: Code refactoring
- `test`: Thêm/sửa tests
- `chore`: Maintenance tasks

### Examples:
```bash
feat(dashboard): add real-time temperature chart
fix(mqtt): resolve connection timeout issue
docs(readme): update installation instructions
style(widgets): format code according to dartfmt
refactor(providers): simplify state management logic
test(models): add unit tests for Telemetry class
chore(deps): update flutter_riverpod to latest version
```

## 🔍 Code Review Process

### Checklist cho reviewers:

- [ ] Code follows project conventions
- [ ] Tests are included and passing
- [ ] Documentation is updated
- [ ] No breaking changes (or properly documented)
- [ ] Performance implications considered
- [ ] Security implications considered

### Checklist cho contributors:

- [ ] Self-review completed
- [ ] Tests added/updated
- [ ] Documentation updated
- [ ] Commit messages follow convention
- [ ] Branch is up-to-date with main
- [ ] CI/CD passes

## 🐛 Issue Labels

- `bug`: Something isn't working
- `enhancement`: New feature or request
- `documentation`: Improvements or additions to docs
- `good first issue`: Good for newcomers
- `help wanted`: Extra attention is needed
- `question`: Further information is requested
- `wontfix`: This will not be worked on

## 🎯 Priority Levels

- **P0 - Critical**: Security issues, app crashes
- **P1 - High**: Major features, important bugs
- **P2 - Medium**: Minor features, UI improvements
- **P3 - Low**: Nice-to-have features

## 📞 Getting Help

### Discord/Slack Channels:
- `#general`: General discussions
- `#development`: Technical discussions
- `#help`: Questions and support

### Contact:
- **Email**: kietnguyen@tdmu.edu.vn
- **GitHub**: [@nguyentrungkiet](https://github.com/nguyentrungkiet)

### Office Hours:
- **Monday-Friday**: 9:00 AM - 5:00 PM (UTC+7)
- **Response time**: Usually within 24 hours

## 🙏 Recognition

Contributors will be recognized in:
- README.md acknowledgments
- CHANGELOG.md for each release
- GitHub contributors page

---

**Thank you for contributing to IoT Classroom Mobile App!** 🚀

**Author:** Nguyễn Trung Kiệt - TDMU  
**Repository:** https://github.com/nguyentrungkiet/demo_chuong4_2