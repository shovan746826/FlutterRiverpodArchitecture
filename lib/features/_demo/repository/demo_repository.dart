import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/network/api_exception.dart';
import '../../../core/config/network/dio_client.dart';
import '../model/response/demo_item.dart';

final demoRepositoryProvider = Provider<DemoRepository>(
  (ref) => DemoRepository(ref.watch(dioProvider)),
);

/// Talks to the API. Turns every network failure into an [ApiException].
class DemoRepository {
  const DemoRepository(this._dio);

  final Dio _dio;

  Future<List<DemoItem>> getItems() async {
    try {
      final response = await _dio.get<List<dynamic>>('/albums');
      return (response.data ?? [])
          .map((e) => DemoItem.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<void> deleteItem(int id) async {
    try {
      await _dio.delete<dynamic>('/albums/$id');
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }
}
