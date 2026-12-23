import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../controller/dashboard_controller.dart';
import '../controller/search_query_controller.dart';
import '../model/response/transaction_list_response_model.dart';

final dashboardControllerProvider =
    AsyncNotifierProvider.autoDispose<
      DashboardController,
      List<TransactionListResponseModel>
    >(DashboardController.new);

final searchQueryProvider =
    NotifierProvider.autoDispose<SearchQueryController, String>(
      SearchQueryController.new,
    );

/// The loaded transactions that match the search text.
final filteredTransactionsProvider =
    Provider.autoDispose<List<TransactionListResponseModel>>((ref) {
      final items = ref.watch(dashboardControllerProvider).value ?? [];
      final query = ref.watch(searchQueryProvider).trim().toLowerCase();
      if (query.isEmpty) return items;
      return items
          .where((e) => (e.merchantName ?? '').toLowerCase().contains(query))
          .toList();
    });

final transactionProvider = Provider.autoDispose
    .family<TransactionListResponseModel?, num?>((ref, reference) {
      final items = ref.watch(dashboardControllerProvider).value ?? [];
      for (final item in items) {
        if (item.reference == reference) return item;
      }
      return null;
    });
