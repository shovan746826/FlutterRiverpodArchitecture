import 'package:bs23/features/dashboard/controller/dashboard_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../model/response/TransactionListResponseModel.dart';


var dashboardController = ChangeNotifierProvider((ref) {
  DashboardController controller = DashboardController();
  return controller;
});

final getTransactionListProvider = StateNotifierProvider<TransactionListNotifier, AsyncValue<List<TransactionListResponseModel>>>((ref) {
  return TransactionListNotifier(DashboardController());
});

class TransactionListNotifier extends StateNotifier<AsyncValue<List<TransactionListResponseModel>>> {
  TransactionListNotifier(this.controller) : super(const AsyncValue.data([]));
  DashboardController controller;

  getTransactionList() async {
    if((state.value ?? []).isEmpty) {
      state = const AsyncValue.loading(); // Set loading state before fetching data
    }
    try {
      final newItems = await controller.getTransactionList();
      if((state.value ?? []).isEmpty) {
        state = AsyncValue.data(newItems);
      }else{
        state = state.whenData((items) => [...items, ...newItems]);
      }
    } catch (e, stack) {
      state = AsyncValue.error(e, stack); // Handle errors properly
    }
  }

  searchTransactionList(String keyword) async {
    if((state.value ?? []).isEmpty) {
      state = const AsyncValue.loading(); // Set loading state before fetching data
    }
    try {
      final newItems = await controller.searchTransaction(keyword);
      state = AsyncValue.data(newItems);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack); // Handle errors properly
    }
  }

  void clearState() {
    state = const AsyncValue.data([]);
  }
}


var searchEnableProvider = StateProvider.autoDispose<bool>((ref) => false);

var searchFilterListProvider = StateProvider.autoDispose<List<TransactionListResponseModel>>((ref) => []);