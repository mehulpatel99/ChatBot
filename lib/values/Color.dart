import 'package:flutter/material.dart';

import '../utils/SessionManager.dart';
import '../utils/hexToColor.dart';

// const primaryColor = const Color(0xFFF9F9F9); //background: #F4F3EE;
const primaryColor = Color(0xFFF4F3EE); //background: #F4F3EE;

// const blackColor = const Color(0xff141e30);
// const navyColor = Color(0xff2A3256);
// const blueBackgroundColor = Color(0xffDADBED);
const blackColor = Color(0xff000000);
const whiteColor = Color(0xFFFFFFFF);
// const darkWhiteColor = Color(0xFFCECCCC);
// const lightGrayColor = Color(0xFF9B9B9B);
// const grayColor = Color(0xFFB1AEAE);
// const yellowColor = Color(0xFFF7C21A);
// const blueColor = Color(0xFF1A72DD);

// const darkGrayColor =  Color(0xFF616161);
// const grayShadeColor =  Color(0xFF807F7F);
// const lightWhiteColor =  Color(0x80F4EFEF);
// const lightGrayColor1 = Color(0xFFF1F1F1);
const greenColor  = Color(0xFF1EC473);
// const lightRedColor  = Color(0xFFFCEEF0);
// const lightprimaryColor1  = Color(0xFF81C784);

// const testColor  = Color(0xFFF7F6F6);
// const buttonColor  = Color(0xFFF0F0F0);
const greyColor  = Color(0xFFECF1F6);
const hintColor  = Color(0xFF9CA4AB);

// const Color textFieldBg  = const Color(0xFFEBEBEB); //background: #44271D;
// const Color primaryColor1  = const Color(0xFFFFA500); //background: #44271D;
const Color primaryColor1  = const Color(0xFF1576c2); //background: #44271D;
const Color primaryColor2  = const Color(0xFF1576c2); //background: #D1A9CF;
// const Color primaryColor2  = const Color(0xFFFFA500); //background: #D1A9CF;

bool isGradientEnabled = false;


Color appBackgroundColors  = const Color(0xFFF8F9FA); //background: #D1A9CF;
Color topBarBackgroundColors  = const Color(0xFFF7F6F6); //background: #D1A9CF;
Color topBarTextColors  = const Color(0xFF000000); //background: #D1A9CF;
Color bottomBarBackgroundColors  = const Color(0xFFF7F6F6); //background: #D1A9CF;
Color bottomBarActiveColors  = const Color(0xFFde2129); //background: #D1A9CF;
Color bottomBarInActiveColors  = const Color(0xFF000000); //background: #D1A9CF;
Color gradientStartingColors  = const Color(0xFF088DF9); //background: #D1A9CF;
Color gradientMiddleColors  = const Color(0xFF9c4444); //background: #D1A9CF;
Color gradientEndingColors  = const Color(0xFFde2129); //background: #D1A9CF;

Color draftColor = hexToColor("#fff0f0");
Color orderConfirmedColor = hexToColor("#edf6fd");
Color partiallyDispatchedColor = hexToColor("#fff7d3");
Color cancelledColor = hexToColor("#fff0f0");
Color completedColor = hexToColor("#e4f5e9");


Color draftTxtColor = hexToColor("#b52a2a");
Color orderConfirmedTxtColor = hexToColor("#0070cc");
Color partiallyDispatchedTxtColor = hexToColor("#ab6e05");
Color cancelledTxtColor = hexToColor("#b52a2a");
Color completedTxtColor = hexToColor("#16794c");


const colorDarkBlue = Color.fromRGBO(4, 48, 123, 1.0);


getThemeColor() async {
  /// get theme color by selected color position...
  // int themeColorIndex = 0;
  // themeColorIndex = await SessionManager.getIntData(SessionManager.THEME_COLOR);
  // primaryColor1 = colors[themeColorIndex];

  //  String? primaryThemeColor ,topBarBackgroundColor ,
  //     topBarTextColor,bottomBarBackgroundColor,bottomBarActiveColor,
  //     bottomBarInactiveColor,gradientStartingColor,gradientMiddleColor,gradientEndingColor;


  /// get theme color by selected color from admin...

  var getPrimaryColor = await SessionManager.getStringData(SessionManager.PRIMARY_THEME_COLOR);
  var getTopBarBackgroundColor = await SessionManager.getStringData(SessionManager.TOP_BAR_BACKGROUND_COLOR);
  var getTopBarTextColor = await SessionManager.getStringData(SessionManager.TOP_BAR_TEXT_COLOR);
  var getBottomBarBackgroundColor = await SessionManager.getStringData(SessionManager.BOTTOM_BAR_BACKGROUND_COLOR);
  var getBottomBarActiveColor = await SessionManager.getStringData(SessionManager.BOTTOM_BAR_ACTIVE_COLOR);
  var getBottomBarInActiveColor = await SessionManager.getStringData(SessionManager.BOTTOM_BAR_INACTIVE_COLOR);

  var getIsGradientEnabled = await SessionManager.getBooleanData(SessionManager.IS_GRADIENT_ENABLED);
  var getGradientStartingColor = await SessionManager.getStringData(SessionManager.GRADIENT_STARTING_COLOR);
  var getGradientMiddleColor = await SessionManager.getStringData(SessionManager.GRADIENT_MIDDLE_COLOR);
  var getGradientEndingColor = await SessionManager.getStringData(SessionManager.GRADIENT_ENDING_COLOR);


  // primaryColor1 = getPrimaryColor.toString() != "null" ? hexToColor(getPrimaryColor) : Colors.blue;
  // primaryColor2 = getPrimaryColor.toString() != "null" ? hexToColor(getPrimaryColor) : Colors.blue;
  topBarBackgroundColors = getTopBarBackgroundColor.toString() != "null" ? hexToColor(getTopBarBackgroundColor) : Colors.white;
  topBarTextColors = getTopBarTextColor.toString() != "null" ? hexToColor(getTopBarTextColor) : Colors.blue;
  bottomBarBackgroundColors = getBottomBarBackgroundColor.toString() != "null" ? hexToColor(getBottomBarBackgroundColor) : Colors.white;
  bottomBarActiveColors = getBottomBarActiveColor.toString() != "null" ? hexToColor(getBottomBarActiveColor) : Colors.blue;
  bottomBarInActiveColors = getBottomBarInActiveColor.toString() != "null" ? hexToColor(getBottomBarInActiveColor) : Colors.black54;

  isGradientEnabled = getIsGradientEnabled;
  gradientStartingColors = getGradientStartingColor.toString() != "null" ? hexToColor(getGradientStartingColor) : Colors.blue;
  gradientMiddleColors = getGradientMiddleColor.toString() != "null" ? hexToColor(getGradientMiddleColor) : Colors.blueAccent;
  gradientEndingColors = getGradientEndingColor.toString() != "null" ? hexToColor(getGradientEndingColor) : Colors.blueAccent;

}

var colors = [
  Colors.red,
  Colors.blue,
  greenColor,
  // Colors.yellow.withOpacity(0.3),
  Colors.brown,
  Colors.pink,
  Colors.indigoAccent,
  Colors.cyan

  /*
  const Color(0xFFEF7D00),
  Colors.red,
  Colors.pink,
  Colors.brown,
  const Color(0xFF4AB2F1),
  Colors.indigoAccent,
  const Color(0xFF292264),*/
];

var liteColors = [
  // Colors.red.withOpacity(1),
  // Colors.blue.withOpacity(1),
  // greenColor.withOpacity(1),
  // // Colors.yellow.withOpacity(0.3),
  // Colors.brown.withOpacity(1),
  // Colors.pink.withOpacity(1),
  // Colors.indigoAccent.withOpacity(1),
  // Colors.cyan.withOpacity(1),

  // Colors.yellow.withOpacity(0.3),
  // primaryColor1.withOpacity(0.5),
  greenColor.withOpacity(0.3),
  Colors.red.withOpacity(0.3),
  Colors.blue.withOpacity(0.3),
  Colors.orange.withOpacity(0.3),
  Colors.deepPurpleAccent.withOpacity(0.3),
  Colors.cyan.withOpacity(0.3),
];


var spinnerColors = [
  blackColor,
  primaryColor1
];

