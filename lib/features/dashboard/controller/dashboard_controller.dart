import 'package:bs23/core/global/global_features/controller/base_controller.dart';
import 'package:bs23/core/global/widgets/custom_popup.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../core/global/util/local_auth.dart';
import '../model/request/update_trx_request_body.dart';
import '../model/response/TransactionListResponseModel.dart';
import '../repository/dashboard_repository.dart';

class DashboardController extends BaseController{
  var dashboardRepository = DashboardRepository();

  var searchTextController = TextEditingController();
  var searchFocusNode = FocusNode();
  List<TransactionListResponseModel> transactionList = [];


  Future<List<TransactionListResponseModel>> getTransactionList() async{
    transactionList =  await dashboardRepository.getTransactionList();
    return transactionList;
  }

  Future<List<TransactionListResponseModel>> searchTransaction(String keyword) async{
    if(keyword.isEmpty){
      return transactionList;
    }else{
      return transactionList.where((element) => (element.merchantName ?? "").toLowerCase().contains(keyword.toLowerCase())).toList();
    }
  }



  Future<bool> updateTrxStatus(TransactionListResponseModel item, String status) async{

    final isAuthenticated = await LocalAuth.authenticate();
    if (!isAuthenticated) {
      return false;
    }

    var body =  UpdateTrxRequestBody(
      tnxId: item.reference,
      action: status,
    );
    CustomAlertPopUp.showLoadingDialog(context: Get.context!);
    var response = await dashboardRepository.updateTrxStatus(body: body);
    CustomAlertPopUp.hideLoadingDialog(context: Get.context!);
    if(response.id != null){
      return true;
    }else{
      return false;
    }

  }


}