
import 'plovlight_plugin_platform_interface.dart';

class PlovlightPlugin {
  Future<String?> getPlatformVersion() {
    return PlovlightPluginPlatform.instance.getPlatformVersion();
  }
}
