import 'package:flutter_test/flutter_test.dart';
import 'package:plovlight_plugin/plovlight_plugin.dart';
import 'package:plovlight_plugin/plovlight_plugin_platform_interface.dart';
import 'package:plovlight_plugin/plovlight_plugin_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockPlovlightPluginPlatform
    with MockPlatformInterfaceMixin
    implements PlovlightPluginPlatform {
  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final PlovlightPluginPlatform initialPlatform = PlovlightPluginPlatform.instance;

  test('$MethodChannelPlovlightPlugin is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelPlovlightPlugin>());
  });

  test('getPlatformVersion', () async {
    PlovlightPlugin plovlightPlugin = PlovlightPlugin();
    MockPlovlightPluginPlatform fakePlatform = MockPlovlightPluginPlatform();
    PlovlightPluginPlatform.instance = fakePlatform;

    expect(await plovlightPlugin.getPlatformVersion(), '42');
  });
}
