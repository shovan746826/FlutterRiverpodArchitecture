import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/config/network/api_exception.dart';
import '../../../../core/global/util/global_function.dart';
import '../../provider/demo_provider.dart';

class DemoScreen extends ConsumerWidget {
  const DemoScreen({super.key});

  Future<void> _delete(BuildContext context, WidgetRef ref, int id) async {
    try {
      await ref.read(demoControllerProvider.notifier).delete(id);
      if (context.mounted) showMessage(context, 'Deleted');
    } catch (e) {
      if (context.mounted) showMessage(context, errorMessage(e));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(demoControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Demo')),
      body: items.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: TextButton(
            onPressed: () => ref.invalidate(demoControllerProvider),
            child: Text(
              '${errorMessage(error)}\nTap to retry',
              textAlign: TextAlign.center,
            ),
          ),
        ),
        data: (items) => ListView.builder(
          itemCount: items.length,
          itemBuilder: (context, index) => ListTile(
            title: Text(items[index].name),
            trailing: IconButton(
              tooltip: 'Delete',
              icon: const Icon(Icons.delete_outline),
              onPressed: () => _delete(context, ref, items[index].id),
            ),
          ),
        ),
      ),
    );
  }
}
