import 'dart:io';

import 'package:bs23/core/global/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../config/color_config.dart';
import '../../config/router_config.dart';
import '../util/global_function.dart';
import '../util/shared_preferences.dart';
import 'custom_image_view.dart';

class SystemMaintenanceScreen extends StatelessWidget {
  const SystemMaintenanceScreen({super.key, this.statusCode = 500});

  final int statusCode;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: InkWell(
                onTap: (){
                  (statusCode <= 0)
                      ?
                  exit(0)
                      :
                  logout(context);
                },
                child: Icon(Icons.logout,
                  color: ColorConfig.primaryColor,
                ),
              ),
            ),
            Spacer(),
            CustomImageView(
              imagePath: "assets/images/service_not_available.png",
            ),
            SizedBox(
              height: 16.sp,
            ),

            Text("Seems your offline or your network is unstable. Please check your connection and try again.", style: const TextStyle(fontSize: 12, color: ColorConfig.textColorPrimary), textAlign: TextAlign.center,),
            SizedBox(
              height: 16.sp,
            ),
            (statusCode == 401 || statusCode == 403) ?
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 48.0),
              child: PrimaryButton(btnText: "ReLogin", onPressed: (){
                logout(context);
              }),
            )
                :
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 48.0),
              child: PrimaryButton(btnText: "Retry", onPressed: () async{
                SharedPreference.getAccessToken().then((token) async{
                  if(token.isEmpty){
                    logout(context);
                  }else{
                    context.pushReplacement(RouterPath.dashboardScreenPath);
                  }
                });

              }),
            ),

            Spacer(),

          ],
        ),
      ),
    );
  }
}


