import 'plovlight_plugin_platform_interface.dart';

class PlovlightPlugin {
  /// Turns the device flashlight on or off.
  ///
  /// Pass [enable] = `true` to turn on, `false` to turn off.
  /// Throws a [PlatformException] with code `NO_FLASH` if the device
  /// has no flash, or `CAMERA_ERROR` on a camera access failure.
  static Future<void> toggleTorch({required bool enable}) {
    return PlovlightPluginPlatform.instance.toggleTorch(enable);
  }
}
