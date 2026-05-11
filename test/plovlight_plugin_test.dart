import 'package:flutter_test/flutter_test.dart';
import 'package:plovlight_plugin/plovlight_plugin.dart';
import 'package:plovlight_plugin/plovlight_plugin_platform_interface.dart';
import 'package:plovlight_plugin/plovlight_plugin_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockPlovlightPluginPlatform
    with MockPlatformInterfaceMixin
    implements PlovlightPluginPlatform {
  bool? lastEnable;

  @override
  Future<void> toggleTorch(bool enable) async {
    lastEnable = enable;
  }
}

void main() {
  final PlovlightPluginPlatform initialPlatform =
      PlovlightPluginPlatform.instance;

  test('$MethodChannelPlovlightPlugin is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelPlovlightPlugin>());
  });

  test('toggleTorch delegates to platform instance', () async {
    final mock = MockPlovlightPluginPlatform();
    PlovlightPluginPlatform.instance = mock;

    await PlovlightPlugin.toggleTorch(enable: true);
    expect(mock.lastEnable, true);

    await PlovlightPlugin.toggleTorch(enable: false);
    expect(mock.lastEnable, false);
  });
}
