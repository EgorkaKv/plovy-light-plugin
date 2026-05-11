import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'plovlight_plugin_method_channel.dart';

abstract class PlovlightPluginPlatform extends PlatformInterface {
  PlovlightPluginPlatform() : super(token: _token);

  static final Object _token = Object();

  static PlovlightPluginPlatform _instance = MethodChannelPlovlightPlugin();

  static PlovlightPluginPlatform get instance => _instance;

  static set instance(PlovlightPluginPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<void> toggleTorch(bool enable) {
    throw UnimplementedError('toggleTorch() has not been implemented.');
  }
}
