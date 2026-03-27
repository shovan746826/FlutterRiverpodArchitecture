import 'dart:convert';
import 'dart:ui';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreference {
  static SharedPreferences? _sharedPreferences;

  SharedPreference() {
    // init();
    SharedPreferences.getInstance().then((value) {
      _sharedPreferences = value;
    });
  }

  Future<void> init() async {
    _sharedPreferences ??= await SharedPreferences.getInstance();
    debugPrint('SharedPreference Initialized');
  }

  ///will clear all the data stored in preference
  static clearSharedPreferences() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    await preferences.clear();
  }

  static void storeFcmToken(String token) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('fcm', token);
  }
  static Future<String> getFcmToken() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('fcm') ?? "";
  }

  static void storeFullName(String token) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('full_name', token);
  }

  static Future<String> getFullName() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('full_name') ?? "";
  }

  static void storeNumber(String token) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('number', token);
  }

  static Future<String> getNumber() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('number') ?? "";
  }

  static void storeEmail(String token) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('email', token);
  }

  static Future<String> getEmail() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('email') ?? "";
  }

  static void storeAvatar(String token) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('avatar', token);
  }

  static Future<String> getAvatar() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('avatar') ?? "";
  }



  static void storeProviderId(String token) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('providerId', token);
  }

  static Future<String> getProviderId() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('providerId') ?? "";
  }

  static void storeAccessToken(String token) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('accessToken', token);
  }

  static Future<String> getAccessToken() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('accessToken') ?? "";
  }


  static void setIsConfigured(bool flag) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setBool('isConfigured', flag);
  }

  static Future<bool> getIsConfigured() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getBool('isConfigured') ?? false;
  }



  static void storeRefreshToken(String token) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('refreshToken', token);
  }

  static Future<String> getRefreshToken() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('refreshToken') ?? "";
  }



  static void storeIsOnBoardingLoaded(bool isOnboardingLoaded) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setBool('isOnboardingLoaded', isOnboardingLoaded);
  }

  static Future<bool> getIsOnBoardingLoaded() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getBool('isOnboardingLoaded') ?? false;
  }

  static void storeIsTermsCondPrivacyPageClicked(bool isAcceptAgreement) async{
    SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setBool('isAcceptAgreement', isAcceptAgreement);
  }

  static Future<bool> getIsTermsCondPrivacyPageClicked() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getBool('isAcceptAgreement') ?? false;
  }
}

