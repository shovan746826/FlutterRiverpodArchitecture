import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';

/// Read with `await ref.read(appDeviceInfoProvider.future)`.
final appDeviceInfoProvider = FutureProvider<AppDeviceInfo>(
  (ref) => AppDeviceInfo.load(),
);

class AppDeviceInfo {
  const AppDeviceInfo({
    required this.appVersion,
    required this.os,
    required this.osVersion,
    required this.model,
    this.vendorId,
  });

  final String appVersion;
  final String os;
  final String osVersion;
  final String model;

  /// iOS only. Android has no equivalent in device_info_plus: its `id` is the
  /// build number, which many devices share.
  final String? vendorId;

  static Future<AppDeviceInfo> load() async {
    final appVersion = (await PackageInfo.fromPlatform()).version;
    final plugin = DeviceInfoPlugin();

    if (defaultTargetPlatform == TargetPlatform.iOS) {
      final info = await plugin.iosInfo;
      return AppDeviceInfo(
        appVersion: appVersion,
        os: 'ios',
        osVersion: info.systemVersion,
        model: info.model,
        vendorId: info.identifierForVendor,
      );
    }
    final info = await plugin.androidInfo;
    return AppDeviceInfo(
      appVersion: appVersion,
      os: 'android',
      osVersion: info.version.release,
      model: info.model,
    );
  }
}
