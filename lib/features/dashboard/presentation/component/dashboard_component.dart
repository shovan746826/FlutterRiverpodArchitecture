import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/config/color_config.dart';
import '../../../../core/global/util/global_function.dart';
import '../../../../core/global/widgets/common_widgets.dart';
import '../../model/response/transaction_list_response_model.dart';

/// Reference, status, merchant and amount of one transaction.
class TransactionCard extends StatelessWidget {
  const TransactionCard({super.key, required this.item, this.onTap});

  final TransactionListResponseModel item;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final status = item.status ?? TransactionStatus.pending;
    final amount = item.amount;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: glassView(
        borderRadius: 8.r,
        padding: EdgeInsets.all(20.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Reference: ${item.reference ?? 'N/A'}',
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: ColorConfig.whiteColor,
                    ),
                  ),
                ),
                glassView(
                  borderRadius: 16.r,
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                  child: Text(
                    status.label,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: switch (status) {
                        TransactionStatus.approved => ColorConfig.greenColor,
                        TransactionStatus.rejected => ColorConfig.redColor,
                        TransactionStatus.pending => ColorConfig.whiteColor,
                      },
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 4.h),
            Text(
              item.merchantName ?? 'Unknown',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 14.sp, color: ColorConfig.whiteColor),
            ),
            SizedBox(height: 4.h),
            Text(
              'Amount: ${amount == null ? 'N/A' : formatNumber(amount)}',
              style: TextStyle(fontSize: 12.sp, color: ColorConfig.greyColor),
            ),
          ],
        ),
      ),
    );
  }
}
