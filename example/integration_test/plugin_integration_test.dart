import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:plovlight_plugin/plovlight_plugin.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('toggleTorch does not throw on device with flash',
      (WidgetTester tester) async {
    // Turn on
    await expectLater(
      PlovlightPlugin.toggleTorch(enable: true),
      completes,
    );
    // Turn off
    await expectLater(
      PlovlightPlugin.toggleTorch(enable: false),
      completes,
    );
  });
}
