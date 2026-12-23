import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/config/network/api_exception.dart';
import '../../../../core/config/color_config.dart';
import '../../../../core/config/router_config.dart';
import '../../../../core/global/global_features/controller/auth_controller.dart';
import '../../../../core/global/util/global_function.dart';
import '../../../../core/global/widgets/app_background_view.dart';
import '../../../../core/global/widgets/common_list_shimmer.dart';
import '../../../../core/global/widgets/custom_appbar.dart';
import '../../../../core/global/widgets/error_retry_view.dart';
import '../../provider/dashboard_provider.dart';
import '../component/dashboard_component.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearSearch() {
    _searchController.clear();
    ref.read(searchQueryProvider.notifier).clear();
    hideKeyboard();
  }

  @override
  Widget build(BuildContext context) {
    final transactions = ref.watch(dashboardControllerProvider);

    // A failed refresh keeps the old list, so say that it failed.
    ref.listen(dashboardControllerProvider, (_, next) {
      if (next.hasError && next.hasValue && !next.isLoading) {
        showMessage(context, errorMessage(next.error!));
      }
    });

    return BackgroundView(
      child: Scaffold(
        backgroundColor: ColorConfig.transparentColor,
        appBar: GlobalAppBar(
          title: 'Transaction List',
          titleAlignment: TitleAlignment.left,
          titleColor: ColorConfig.whiteColor,
          backgroundColor: ColorConfig.primaryColor,
          customIcon: IconButton(
            tooltip: 'Sign out',
            icon: Icon(
              Icons.logout,
              color: ColorConfig.whiteColor,
              size: 20.sp,
            ),
            onPressed: () =>
                ref.read(authControllerProvider.notifier).signOut(),
          ),
        ),
        body: Padding(
          padding: EdgeInsets.fromLTRB(16.r, 16.r, 16.r, 0),
          child: Column(
            children: [
              _buildSearchField(),
              SizedBox(height: 12.h),
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  child: transactions.when(
                    skipError: true,
                    data: (_) => _buildList(),
                    loading: () => const CommonListShimmer(),
                    error: (error, _) => ErrorRetryView(
                      message: errorMessage(error),
                      onRetry: () =>
                          ref.invalidate(dashboardControllerProvider),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildList() {
    final items = ref.watch(filteredTransactionsProvider);
    return RefreshIndicator(
      onRefresh: ref.read(dashboardControllerProvider.notifier).refresh,
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.only(bottom: 16.h),
        itemCount: items.isEmpty ? 1 : items.length,
        separatorBuilder: (_, _) => SizedBox(height: 8.h),
        itemBuilder: (context, index) {
          if (items.isEmpty) {
            return Padding(
              padding: EdgeInsets.only(top: 48.h),
              child: const Text(
                'No transactions found',
                textAlign: TextAlign.center,
                style: TextStyle(color: ColorConfig.greyColor),
              ),
            );
          }
          final item = items[index];
          final reference = item.reference;
          return TransactionCard(
            item: item,
            onTap: reference == null
                ? null
                : () => context.push(
                    RouterPath.transactionDetailsPath(reference),
                  ),
          );
        },
      ),
    );
  }

  Widget _buildSearchField() {
    return Container(
      height: 48.h,
      padding: EdgeInsets.only(left: 16.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: ColorConfig.greyColor),
      ),
      child: Row(
        children: [
          Icon(Icons.search, size: 16.sp, color: ColorConfig.greyColor),
          SizedBox(width: 8.w),
          Expanded(
            child: TextField(
              controller: _searchController,
              style: TextStyle(fontSize: 12.sp, color: ColorConfig.whiteColor),
              decoration: InputDecoration(
                hintText: 'Search by name',
                hintStyle: TextStyle(
                  fontSize: 12.sp,
                  color: ColorConfig.greyColor,
                ),
                isDense: true,
                contentPadding: EdgeInsets.zero,
                border: InputBorder.none,
              ),
              textInputAction: TextInputAction.search,
              onChanged: ref.read(searchQueryProvider.notifier).search,
            ),
          ),
          IconButton(
            tooltip: 'Clear search',
            onPressed: _clearSearch,
            icon: Icon(
              Icons.cancel_outlined,
              size: 16.sp,
              color: ColorConfig.greyColor,
            ),
          ),
        ],
      ),
    );
  }
}
