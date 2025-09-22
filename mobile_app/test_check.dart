// File test đơn giản để kiểm tra import và cấu trúc

// Import các file chính để kiểm tra syntax
import 'lib/main.dart';
import 'lib/app.dart';
import 'lib/routing/app_router.dart';

// Import các models
import 'lib/models/telemetry.dart';
import 'lib/models/control_command.dart';
import 'lib/models/alert_entry.dart';

// Import các providers
import 'lib/providers/source_provider.dart';
import 'lib/providers/device_provider.dart';
import 'lib/providers/telemetry_buffer_provider.dart';
import 'lib/providers/alerts_provider.dart';
import 'lib/providers/connection_provider.dart';
import 'lib/providers/data_stream_provider.dart';

// Import các screens
import 'lib/screens/dashboard_screen.dart';
import 'lib/screens/devices_screen.dart';
import 'lib/screens/alerts_screen.dart';
import 'lib/screens/settings_screen.dart';
import 'lib/screens/analytics_screen.dart';

// Import các services
import 'lib/services/mqtt_source.dart';
import 'lib/services/ws_source.dart';
import 'lib/services/notification_service.dart';
import 'lib/services/settings_service.dart';

void main() {
  print('All imports successful - no syntax errors!');
}