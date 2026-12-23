import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/config/network/api_exception.dart';
import '../../../../core/config/color_config.dart';
import '../../../../core/global/util/global_function.dart';
import '../../../../core/global/widgets/app_background_view.dart';
import '../../../../core/global/widgets/common_list_shimmer.dart';
import '../../../../core/global/widgets/custom_appbar.dart';
import '../../../../core/global/widgets/custom_popup.dart';
import '../../../../core/global/widgets/error_retry_view.dart';
import '../../../../core/global/widgets/primary_button.dart';
import '../../model/response/transaction_list_response_model.dart';
import '../../provider/dashboard_provider.dart';
import '../component/dashboard_component.dart';

class TransactionDetailsScreen extends ConsumerStatefulWidget {
  const TransactionDetailsScreen({super.key, required this.reference});

  final num? reference;

  @override
  ConsumerState<TransactionDetailsScreen> createState() =>
      _TransactionDetailsScreenState();
}

class _TransactionDetailsScreenState
    extends ConsumerState<TransactionDetailsScreen> {
  bool _isSubmitting = false;

  Future<void> _changeStatus(num reference, TransactionStatus status) async {
    final confirmed = await CustomAlertPopUp.showConfirmDialog(
      context: context,
    );
    if (!confirmed || !mounted) return;

    setState(() => _isSubmitting = true);
    try {
      await ref
          .read(dashboardControllerProvider.notifier)
          .updateStatus(reference, status);
    } catch (e) {
      if (mounted) showMessage(context, errorMessage(e));
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final transactions = ref.watch(dashboardControllerProvider);
    final item = ref.watch(transactionProvider(widget.reference));

    return BackgroundView(
      child: Scaffold(
        backgroundColor: ColorConfig.transparentColor,
        appBar: const GlobalAppBar(
          title: 'Transaction Details',
          titleColor: ColorConfig.whiteColor,
          backgroundColor: ColorConfig.primaryColor,
        ),
        body: Padding(
          padding: EdgeInsets.all(16.r),
          child: transactions.when(
            skipError: true,
            loading: () => const CommonListShimmer(),
            error: (error, _) => ErrorRetryView(
              message: errorMessage(error),
              onRetry: () => ref.invalidate(dashboardControllerProvider),
            ),
            data: (_) => item == null
                ? const Center(
                    child: Text(
                      'Transaction not found',
                      style: TextStyle(color: ColorConfig.whiteColor),
                    ),
                  )
                : _buildDetails(item),
          ),
        ),
      ),
    );
  }

  Widget _buildDetails(TransactionListResponseModel item) {
    final canDecide =
        item.status == TransactionStatus.pending && !_isSubmitting;

    return Column(
      children: [
        TransactionCard(item: item),
        SizedBox(height: 16.h),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: _isSubmitting
              ? const Center(
                  child: CircularProgressIndicator(
                    color: ColorConfig.whiteColor,
                  ),
                )
              : canDecide
              ? Row(
                  children: [
                    Expanded(
                      child: PrimaryButton(
                        isPrimaryButton: false,
                        btnBorderRadius: 8.r,
                        btnTextColor: ColorConfig.redColor,
                        btnText: 'Reject',
                        onPressed: () => _changeStatus(
                          item.reference!,
                          TransactionStatus.rejected,
                        ),
                      ),
                    ),
                    SizedBox(width: 16.w),
                    Expanded(
                      child: PrimaryButton(
                        btnBorderRadius: 8.r,
                        btnText: 'Approve',
                        onPressed: () => _changeStatus(
                          item.reference!,
                          TransactionStatus.approved,
                        ),
                      ),
                    ),
                  ],
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}
