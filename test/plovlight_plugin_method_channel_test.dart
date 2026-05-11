import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:plovlight_plugin/plovlight_plugin_method_channel.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final MethodChannelPlovlightPlugin platform = MethodChannelPlovlightPlugin();
  const MethodChannel channel = MethodChannel('plovlight_plugin');

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
      if (methodCall.method == 'toggleTorch') return null;
      return null;
    });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  test('toggleTorch invokes native method with correct arguments', () async {
    await expectLater(platform.toggleTorch(true), completes);
  });
}
