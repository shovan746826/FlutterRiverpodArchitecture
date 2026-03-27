import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';

import '../../../core/config/api_config.dart';
import '../../../core/config/network/dio_client.dart';
import '../../../core/config/network/dio_exceptions.dart';
import '../model/request/update_trx_request_body.dart';
import '../model/response/TransactionListResponseModel.dart';
import '../model/response/update_tex_response_model.dart';

class DashboardRepository {
  Future<List<TransactionListResponseModel>> getTransactionList() async {
    try {
      Response response = await DioClient().dio.get(
        UrlUtils.transactionListUrl,
        options: Options(
          headers: {
            'Content-Type': 'application/json',
          },
        ),
      );

      // ✅ response.data is List
      final List list = response.data;

      return list
          .map((e) => TransactionListResponseModel.fromJson(e))
          .toList();

    } catch (e) {
      var errorMessage = e.toString();
      if (e is DioException) {
        errorMessage = DioExceptions.fromDioError(e).toString();
      }
      debugPrint(errorMessage);

      return [];
    }
  }


  Future<UpdateTexResponseModel> updateTrxStatus({required UpdateTrxRequestBody body}) async {
    try {
      Response response = await DioClient().dio.post(UrlUtils.transactionStatusUpdateUrl,
          data: body.toJson(),
          options: Options(
            headers: {
              'Content-Type': 'application/json'
            },
          ));
      return UpdateTexResponseModel.fromJson(response.data);
    } catch (e) {
      var errorMessage = e.toString();
      if (e is DioException) {
        errorMessage = DioExceptions.fromDioError(e).toString();
      }
      debugPrint(errorMessage);

      return UpdateTexResponseModel();
    }
  }


}