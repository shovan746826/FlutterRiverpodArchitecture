import 'package:bs23/core/config/color_config.dart';
import 'package:bs23/core/global/widgets/app_background_view.dart';
import 'package:bs23/core/global/widgets/custom_appbar.dart';
import 'package:bs23/features/dashboard/provider/dashboard_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../core/global/util/global_function.dart';
import '../../../../core/global/widgets/CommonListShimmer.dart';
import '../component/dashboard_component.dart';


class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {

  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async{
      ref.read(getTransactionListProvider.notifier).clearState();
      ref.read(getTransactionListProvider.notifier).getTransactionList();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    var controller = ref.watch(dashboardController);

    var contactSearchEnable = ref.watch(searchEnableProvider);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if(!contactSearchEnable){
        ref.read(searchFilterListProvider.notifier).state = ref.watch(getTransactionListProvider).value ?? [];
      }
    });
    var getTransactionList = ref.watch(getTransactionListProvider);

    return BackgroundView(
      child: Scaffold(
        backgroundColor: ColorConfig.transparentColor,
        appBar: GlobalAppBar(
          title: 'Transaction List',
          titleAlignment: TitleAlignment.left,
          titleColor: ColorConfig.whiteColor,
          backgroundColor: ColorConfig.primaryColor,
          customIcon: IconButton(
            icon: Icon(Icons.logout,
              color: ColorConfig.whiteColor,
              size: 20.sp,
            ),
            onPressed: () {
              logout(context);
            },
          ),
        ),
        body: RefreshIndicator(
          onRefresh: () async{
            ref.read(getTransactionListProvider.notifier).clearState();
            ref.read(getTransactionListProvider.notifier).getTransactionList();
          },
          child: Padding(
            padding: EdgeInsets.all(16.0.sp),
            child: Column(
              children: [
                Container(
                  height: 48.h,
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  margin: EdgeInsets.only(bottom: 12.h),
                  decoration: BoxDecoration(
                    color: ColorConfig.transparentColor,
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border.all(
                      color: ColorConfig.greyColor,
                      width: 1,
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.search,
                        size: 16.sp,
                        color: ColorConfig.greyColor,
                      ),

                      SizedBox(width: 8.w),

                      Expanded(
                        child: TextField(
                          controller: controller.searchTextController,
                          focusNode: controller.searchFocusNode,
                          autofocus: false,
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: ColorConfig.whiteColor,
                            fontWeight: FontWeight.w300,
                          ),
                          decoration: InputDecoration(
                            hintText: "Search by name",
                            hintStyle: TextStyle(
                              fontSize: 12.sp,
                              color: ColorConfig.greyColor,
                              fontWeight: FontWeight.w300,
                            ),
                            isDense: true, // 🔑 removes extra height
                            contentPadding: EdgeInsets.zero, // 🔑 aligns with icons
                            border: InputBorder.none,
                          ),
                          onEditingComplete: () {
                            FocusScope.of(Get.context!).unfocus();
                            ref.read(getTransactionListProvider.notifier).searchTransactionList("");
                          },
                          onChanged: (value) {
                            ref.read(getTransactionListProvider.notifier).searchTransactionList(value);
                          },
                          maxLines: 1,
                          textInputAction: TextInputAction.done,
                        ),
                      ),

                      SizedBox(width: 8.w),

                      GestureDetector(
                        onTap: () {
                          controller.searchTextController.clear();
                          ref.read(getTransactionListProvider.notifier).searchTransactionList("");
                          FocusScope.of(Get.context!).unfocus();
                          ref.read(dashboardController.notifier).searchFocusNode.unfocus();
                        },
                        child: Icon(
                          Icons.cancel_outlined,
                          size: 16.sp,
                          color: ColorConfig.greyColor,
                        ),
                      ),
                    ],
                  ),
                ),




                Expanded(
                  child: getTransactionList.when(
                      data: (data) {
                        return ListView.builder(
                            itemCount: data.length,
                            itemBuilder: (context, index) {
                              var item = data[index];
                              return transactionListItemView(context, item: item);
                            }
                        );
                      },
                    loading: () => CommonListShimmer(),
                    error: (err, _) => SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(child: Text('Error: $err')),
                    ),
                  )
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

