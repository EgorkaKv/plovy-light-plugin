import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'plovlight_plugin_method_channel.dart';

abstract class PlovlightPluginPlatform extends PlatformInterface {
  /// Constructs a PlovlightPluginPlatform.
  PlovlightPluginPlatform() : super(token: _token);

  static final Object _token = Object();

  static PlovlightPluginPlatform _instance = MethodChannelPlovlightPlugin();

  /// The default instance of [PlovlightPluginPlatform] to use.
  ///
  /// Defaults to [MethodChannelPlovlightPlugin].
  static PlovlightPluginPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [PlovlightPluginPlatform] when
  /// they register themselves.
  static set instance(PlovlightPluginPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
