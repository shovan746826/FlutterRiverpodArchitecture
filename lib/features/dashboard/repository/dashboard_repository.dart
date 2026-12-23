import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/api_config.dart';
import '../../../core/config/network/api_exception.dart';
import '../../../core/config/network/dio_client.dart';
import '../model/request/update_trx_request_body.dart';
import '../model/response/transaction_list_response_model.dart';
import '../model/response/update_tex_response_model.dart';

final dashboardRepositoryProvider = Provider<DashboardRepository>(
  (ref) => DashboardRepository(ref.watch(dioProvider)),
);

class DashboardRepository {
  const DashboardRepository(this._dio);

  final Dio _dio;

  Future<List<TransactionListResponseModel>> getTransactionList() async {
    try {
      final response = await _dio.get<List<dynamic>>(
        UrlUtils.transactionListUrl,
      );
      return (response.data ?? [])
          .map((e) => TransactionListResponseModel.fromJson(e))
          .toList();
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<UpdateTexResponseModel> updateTrxStatus({
    required UpdateTrxRequestBody body,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        UrlUtils.transactionStatusUpdateUrl,
        data: body.toJson(),
      );
      final result = UpdateTexResponseModel.fromJson(response.data ?? {});
      if (result.id == null) {
        throw const ApiException('The status could not be updated.');
      }
      return result;
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }
}
