import 'package:bs23/core/config/color_config.dart';
import 'package:bs23/core/global/util/global_function.dart';
import 'package:bs23/core/global/widgets/common_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/config/router_config.dart';
import '../../model/response/TransactionListResponseModel.dart';

Widget transactionListItemView(BuildContext context, {TransactionListResponseModel? item}){
  return GestureDetector(
    onTap: (){
      context.push(RouterPath.transactionDetailsPath, extra: item);
    },
    child: glassView(
      borderRadius: 8.r,
      child: Container(
        padding: EdgeInsets.all(16.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.h),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Reference: ${item?.reference ?? "N/A"}",
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: ColorConfig.whiteColor,
                  ),
                ),

                glassView(
                  borderRadius: 16.r,
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                  child: Text("PENDING",
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: ColorConfig.whiteColor,
                    ),
                  ),
                ),
              ],
            ),
            Text(item?.merchantName ?? "Unknown",
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              softWrap:  true,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: ColorConfig.whiteColor,
              ),
            ).paddingSymmetric(vertical: 4.h),

            Text("Amount: ${formatNumber(item?.reference ?? 0)}",
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              softWrap:  true,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w400,
                color: ColorConfig.greyColor,
              ),
            ),
          ],
        ),
      ),
    ).marginOnly(bottom: 8.h),
  );
}

