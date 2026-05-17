
import 'dart:ui';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../resources/global_context.dart';

class AppFontStyleAndSize {

  //Font Weight
  static FontWeight bold = FontWeight.bold;
  static FontWeight semiBold = FontWeight.w600;
  static FontWeight medium = FontWeight.w500;
  static FontWeight regular = FontWeight.normal;
  static FontWeight light = FontWeight.w300;

  // // Font Size
  // static double huge = 34;
  // static double heading = 24;
  // static double big = 22;
  // static double title = 18;
  // static double subTitle = 16;
  // static double descriptionText = 14;
  // static double smallText = 12;
  // static double verySmallText = 11;
  // static double tinyText = 10;
  // static double veryTinyText = 9;

  // static bool isIpad = true;//MediaQueryData.fromView(WidgetsBinding.instance.window).size.width > 500;
  static bool isIpad = MediaQuery.of(ContextService.navigatorContext).size.width > 500;
  static double huge = isIpad ? 40 : 34;
  static double heading = isIpad ? 32 : 24;
  static double big = isIpad ? 26 : 22;
  static double title = isIpad ? 22 : 18;
  static double subTitle = isIpad ? 20 : 16;
  static double descriptionText = isIpad ? 18 : 14;
  static double smallText = isIpad ? 16 : 12;
  static double tinyText = isIpad ? 14 : 10;
  static double veryTinyText = isIpad ? 12 : 9;

  /// Responsive Font Size
  // static double huge = 34.sp;
  // static double heading = 24.sp;
  // static double big = 22.sp;
  // static double title = 18.sp;
  // static double subTitle = 16.sp;
  // static double descriptionText = 14.sp;
  // static double smallText = 12.sp;
  // static double verySmallText = 11.sp;
  // static double tinyText = 10.sp;
  // static double veryTinyText = 9.sp;

}