import 'package:bs23/core/config/color_config.dart';
import 'package:bs23/core/global/widgets/app_background_view.dart';
import 'package:bs23/core/global/widgets/common_widgets.dart';
import 'package:bs23/core/global/widgets/custom_appbar.dart';
import 'package:bs23/core/global/widgets/custom_popup.dart';
import 'package:bs23/core/global/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../core/global/util/global_function.dart';
import '../../model/response/TransactionListResponseModel.dart';
import '../../provider/dashboard_provider.dart';

class TransactionDetailsScreen extends ConsumerStatefulWidget {
  const TransactionDetailsScreen({super.key, this.item});

  final TransactionListResponseModel? item;

  @override
  ConsumerState<TransactionDetailsScreen> createState() => _TransactionDetailsScreenState();
}

class _TransactionDetailsScreenState extends ConsumerState<TransactionDetailsScreen> {

  var status = "PENDING";

  @override
  Widget build(BuildContext context) {
    return BackgroundView(
      child: Scaffold(
        appBar: GlobalAppBar(
          title: 'Transaction Details',
          titleColor: ColorConfig.whiteColor,
          backgroundColor: ColorConfig.primaryColor,
        ),
        backgroundColor: ColorConfig.transparentColor,

        body: Padding(
          padding: EdgeInsets.all(16.0.sp),
          child: Column(
            children: [
              glassView(
                borderRadius: 8.0.r,
                child: Container(
                  padding: EdgeInsets.all(16.0.sp),
                  decoration: BoxDecoration(
                    color: ColorConfig.transparentColor,
                    borderRadius: BorderRadius.circular(8.0.sp),
                  ),

                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Ref: ${widget.item?.reference ?? "N/A"}",
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                                color: ColorConfig.whiteColor,
                              ),
                            ),

                            glassView(
                              borderRadius: 16.r,
                              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                              child: Text(status,
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w600,
                                  color: status == "APPROVED" ? ColorConfig.greenColor : status == "REJECTED" ? ColorConfig.redColor : ColorConfig.whiteColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Text(widget.item?.merchantName ?? "Unknown",
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          softWrap:  true,
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            color: ColorConfig.whiteColor,
                          ),
                        ).paddingSymmetric(vertical: 4.h),

                        Text("Amount: ${formatNumber(widget.item?.reference ?? 0)}",
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          softWrap:  true,
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            color: ColorConfig.greyColor,
                          ),
                        )
                      ]
                  ),
                ),
              ),

              SizedBox(
                height: 16.0.h,
              ),

              Row(
                  children: [
                    Expanded(
                      child: glassView(
                        borderRadius: 8.0.r,
                        child: PrimaryButton(
                            isPrimaryButton: false,
                            btnBorderRadius: 8.0.r,
                            btnTextStyle: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                              color: ColorConfig.redColor,
                            ),
                            btnText: "Reject", onPressed: () async{
                              CustomAlertPopUp.showConfirmDialog(context: context, onConfirm: () async{
                                var result = await ref.read(dashboardController).updateTrxStatus(widget.item!, "Rejected");
                                if(result){
                                  setState(() {
                                    status = "REJECTED";
                                  });
                                }
                              });
                        }),
                      ),
                    ),

                    SizedBox(
                      width: 16.0.w,
                    ),

                    Expanded(
                      child: glassView(
                        borderRadius: 8.0.r,
                        child: PrimaryButton(
                          btnBorderRadius: 8.0.r,
                          btnText: "Approve", onPressed: () async{
                          CustomAlertPopUp.showConfirmDialog(context: context, onConfirm: () async{
                            var result = await ref.read(dashboardController).updateTrxStatus(widget.item!, "Approve");
                            if(result){
                              setState(() {
                                status = "APPROVED";
                              });
                            }
                          });

                        },
                        ),
                      ),
                    ),
                  ]
              )
            ],
          ),
        ),
      ),
    );
  }
}
