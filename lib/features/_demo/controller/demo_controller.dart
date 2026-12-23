import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../model/response/demo_item.dart';
import '../repository/demo_repository.dart';

/// Holds the state and the actions. No BuildContext, dialogs or navigation.
class DemoController extends AsyncNotifier<List<DemoItem>> {
  /// Loads the first state. Loading and error states come from Riverpod.
  @override
  Future<List<DemoItem>> build() =>
      ref.watch(demoRepositoryProvider).getItems();

  /// An action: call the API, then set the new state.
  Future<void> delete(int id) async {
    await ref.read(demoRepositoryProvider).deleteItem(id);
    if (!ref.mounted) return; // The screen was closed meanwhile.
    final items = state.value ?? <DemoItem>[];
    state = AsyncData(items.where((item) => item.id != id).toList());
  }
}
