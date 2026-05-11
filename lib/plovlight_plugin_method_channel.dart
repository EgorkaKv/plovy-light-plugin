import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'plovlight_plugin_platform_interface.dart';

class MethodChannelPlovlightPlugin extends PlovlightPluginPlatform {
  @visibleForTesting
  final methodChannel = const MethodChannel('plovlight_plugin');

  @override
  Future<void> toggleTorch(bool enable) async {
    await methodChannel.invokeMethod<void>('toggleTorch', {'enable': enable});
  }
}
