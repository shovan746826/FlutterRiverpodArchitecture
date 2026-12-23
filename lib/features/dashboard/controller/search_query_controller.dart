import 'package:flutter_riverpod/flutter_riverpod.dart';

class SearchQueryController extends Notifier<String> {
  @override
  String build() => '';

  void search(String query) => state = query;
  void clear() => state = '';
}
