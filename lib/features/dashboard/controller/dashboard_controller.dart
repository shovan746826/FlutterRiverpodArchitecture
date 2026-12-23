import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/network/api_exception.dart';
import '../../../core/global/util/local_auth.dart';
import '../model/request/update_trx_request_body.dart';
import '../model/response/transaction_list_response_model.dart';
import '../repository/dashboard_repository.dart';

/// Loads the transactions and changes their status. Knows nothing about
/// widgets: the screens watch the state and show errors themselves.
class DashboardController
    extends AsyncNotifier<List<TransactionListResponseModel>> {
  /// Decisions made here, kept for APIs that do not return a status.
  final _decisions = <num, TransactionStatus>{};

  @override
  Future<List<TransactionListResponseModel>> build() async {
    final items = await ref
        .watch(dashboardRepositoryProvider)
        .getTransactionList();
    return [
      for (final item in items)
        item.copyWith(
          status:
              item.status ??
              _decisions[item.reference] ??
              TransactionStatus.pending,
        ),
    ];
  }

  /// Reloads while the current list stays on screen.
  Future<void> refresh() async {
    ref.invalidateSelf();
    try {
      await future;
    } catch (_) {
      // Already in `state`, where the screen picks it up.
    }
  }

  /// Returns false if the user cancelled. Throws [ApiException] on failure.
  Future<bool> updateStatus(num reference, TransactionStatus status) async {
    switch (await ref.read(localAuthProvider).authenticate()) {
      case LocalAuthResult.success:
        break;
      case LocalAuthResult.failed:
        return false;
      case LocalAuthResult.unavailable:
        throw const ApiException(
          'Set up fingerprint or face unlock on this device to continue.',
        );
    }

    await ref
        .read(dashboardRepositoryProvider)
        .updateTrxStatus(
          body: UpdateTrxRequestBody(tnxId: reference, action: status.apiValue),
        );

    if (!ref.mounted) return true;
    _decisions[reference] = status;
    state = AsyncData([
      for (final item in state.value ?? <TransactionListResponseModel>[])
        item.reference == reference ? item.copyWith(status: status) : item,
    ]);
    return true;
  }
}
