import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:permission_handler/permission_handler.dart';

final permissionCheckerProvider = Provider<PermissionChecker>(
  (ref) => const PermissionChecker(),
);

class PermissionChecker {
  const PermissionChecker();

  /// Ask only for what the current feature needs, at the moment it needs it.
  /// Each permission must also be declared in AndroidManifest.xml / Info.plist.
  Future<bool> request(List<Permission> permissions) async {
    final statuses = await permissions.request();
    return statuses.values.every(
      (status) => status.isGranted || status.isLimited,
    );
  }
}
