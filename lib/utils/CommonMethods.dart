import 'dart:convert';
// import 'dart:js';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:flutter/foundation.dart';

import 'package:another_flushbar/flushbar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:http/http.dart' as http;
import 'package:cached_network_image/cached_network_image.dart';

// import 'package:encrypt/encrypt.dart' as EncryptPack;
// import 'package:crypto/crypto.dart' as CryptoPack;
// import 'dart:convert' as ConvertPack;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:permission_handler/permission_handler.dart';
// import 'package:geocoding/geocoding.dart';
// import 'package:geocoding/geocoding.dart' as Geocoding;
// import 'package:geolocator/geolocator.dart';

import 'package:provider/provider.dart';
import 'package:html/parser.dart';
// import 'package:permission_handler/permission_handler.dart';

// import 'package:url_launcher/url_launcher.dart';

import '../resources/CustomRaisedButton.dart';
import '../resources/CustomTextField.dart';
import '../resources/commonText.dart';
import '../resources/dol_durma_clipper.dart';
import '../services/server_config.dart';
import '../values/AppFontStyleAndSize.dart';
import '../values/Color.dart';
import '../values/ConstantLabels.dart';
import '../values/ImageSrc.dart';
import 'LogHelper.dart';
import 'SessionManager.dart';
import 'StringCasingExtension.dart';

class CommonMethods {
  // typedef onPressed_ = void Function();

  //check internet connection
  // static Future<bool> isInternetConnected() async {
  //   var connectivityResult = await (Connectivity().checkConnectivity());
  //   if (connectivityResult == ConnectivityResult.mobile ||
  //       connectivityResult == ConnectivityResult.wifi) {
  //     return true;
  //   }
  //   return false;
  // }
  static Future<bool> isInternetConnected() async {
    var connectivityResult = await Connectivity().checkConnectivity();

    if (connectivityResult == ConnectivityResult.none) {
      return false;
    }

    // Check actual internet access
    try {
      final result = await InternetAddress.lookup('google.com');
      if (result.isNotEmpty && result.first.rawAddress.isNotEmpty) {
        return true;
      }
    } catch (e) {
      return false;
    }

    return false;
  }

  /// import shared preference

  static logOut(BuildContext context) async {
    await SessionManager.clearSession();

  }

/*
  void goToNextWithReloadOnBack(BuildContext context, Widget widget) {
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => widget))
        .then((val) => {initState()});
  }
*/

  static void goToNext(BuildContext context, Widget widget,
      {bool? isReplace = false, bool? isReload = false, Function? callback}) {
    isReplace!
        ? Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => widget))
        : isReload!
            ? Navigator.of(context).push(MaterialPageRoute(builder: (_) => widget)).then((val) => callback!(val))
            : Navigator.push(context, MaterialPageRoute(builder: (context) => widget));
  }

  static void goToNextWithRemoveUntil(BuildContext context, Widget widget) {
    Navigator.pushAndRemoveUntil<dynamic>(
      context,
      MaterialPageRoute<dynamic>(
        builder: (BuildContext context) => widget,
      ),
      (Route<dynamic> route) => false,
    );
  }

  static String replaceString(
      {String? originalString, String? replaceTo, String? replaceWith}) {
    final original = originalString!.toLowerCase();
    final find = replaceTo;
    final replaced = replaceWith;
    final newString = original.replaceAll(find!, replaced!);
    LogHelper("newString : $newString");
    return newString;
  }

  // static String stringResource(
  //     {required String key, required String alternativeString,required List<FormValuesModel> stringResourceList,String suffix = ""}) {
  //   var matched = stringResourceList!.where((element) => element.key == key).firstOrNull;
  //   String str = stringResourceList!.isEmpty
  //       ? alternativeString
  //       : matched != null
  //           ? matched.value!
  //           : alternativeString;
  //   // LogHelper("str + suffix ::: ${str + suffix}");
  //   return str + suffix;
  // }

  static String capitalize(String s) {
    return s[0].toUpperCase() + s.substring(1);
  }

  // import StringCasingExtension
  // final helloWorld = 'hello world'.toCapitalized(); // 'Hello world'
  // final helloWorld = 'hello world'.toUpperCase(); // 'HELLO WORLD'
  // final helloWorldCap = 'hello world'.toTitleCase(); // 'Hello World'

  // String capitalize(String s) => s[0].toUpperCase() + s.substring(1);

  static bool isEmpty(String value) {
    return value == null || value.length < 1 || value.toLowerCase() == "null";
  }

  // extension AadharNumberValidator on String {
  static bool isValidAadharNumber(String aadharNumber) {
    if (isEmpty(aadharNumber)) return false;
    return RegExp(r'^[2-9]{1}[0-9]{3}\\s[0-9]{4}\\s[0-9]{4}$')
        .hasMatch(aadharNumber);
  }

  // }

  // extension PanCardValidator on String {
  static bool isValidPanCardNo(String panNumber) {
    if (isEmpty(panNumber)) return false;
    return RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]{1}$').hasMatch(panNumber);
  }

  // }

  // extension DrivingLicense Validator on String {
  static bool isValidLicenseNo(String number) {
    if (isEmpty(number)) return false;
    return RegExp(
            r'^(([A-Z]{2}[0-9]{2})( )|([A-Z]{2}-[0-9]{2}))((19|20)[0-9][0-9])[0-9]{7}$')
        .hasMatch(number);
  }

  // }

  static bool isValidEmail(String email) {
    if (isEmpty(email)) return false;
    RegExp regExp = new RegExp(_emailRegex);
    return regExp.hasMatch(email);
  }

  static const _emailRegex = r"[a-zA-Z0-9\\+\\.\\_\\%\\-\\+]{1,256}" +
      "\\@" +
      "[a-zA-Z0-9][a-zA-Z0-9\\-]{0,64}" +
      "(" +
      "\\." +
      "[a-zA-Z0-9][a-zA-Z0-9\\-]{0,25}" +
      ")+";

  /*validate email id or mobile no
  * @param text - input text value
  * */
  static bool validateEmailMobile(String text) {
    if (text == null) {
      return false;
    } else {
      if (isNumeric(text)) {
        return validateMobile(text);
      } else {
        return validateEmail(text);
      }
    }
  }

  /* validate that input type is number or not
  * @param text - input text value
  * */
  static bool isNumeric(String text) {
    return double.tryParse(text) != null;
  }

  /* check validation for email
  * @param text - input text value
  * */
  static bool validateEmail(String text) {
    Pattern pattern =
        r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';
    RegExp regex = RegExp(pattern.toString());
    if (!regex.hasMatch(text)) {
      return false;
    } else {
      return true;
    }
  }

  /* check validation for mobile number
  * @param text - input text value
  * */
  static bool validateMobile(String text) {
    Pattern pattern = r'(^(?:[+0]9)?[0-9]{10,12}$)';
    RegExp regex = RegExp(pattern.toString());
    if (!regex.hasMatch(text)) {
      return false;
    } else {
      return true;
    }
    // return text.length == 10;
  }

  static bool validateZipCode(String text) {
    Pattern pattern = r'^[1-9]{1}[0-9]{2}\\s{0, 1}[0-9]{3}$';
    RegExp regex = RegExp(pattern.toString());
    if (!regex.hasMatch(text)) {
      return false;
    } else {
      return true;
    }
    // return text.length == 10;
  }

  /* change status bar color
  *
  * */
  static void changeStatusBarColor(
      {Brightness statusBarIconBrightness = Brightness.dark,
      Color statusBarColor = blackColor,
      Color systemNavigationBarColor = whiteColor,
      Brightness iconBrightness = Brightness.dark}) {
    LogHelper("systemNavigationBarColor ${systemNavigationBarColor.toString()}");
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
          systemNavigationBarColor: systemNavigationBarColor,
          systemNavigationBarIconBrightness: iconBrightness,
          statusBarIconBrightness: statusBarIconBrightness),
    );

    // SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    //   statusBarColor: /*Colors.black.withOpacity(0),*/ statusBarColor,
    //   //status top color
    //   statusBarIconBrightness: iconBrightness, //top bar icons
    // ));
  }

  /* get device type
  * @param context
  * */
  static String getDeviceType(BuildContext context) {
    return Theme.of(context).platform == TargetPlatform.iOS ? "iOS" : "Android";
  }

  /* get device id or token
  * @param context
  * */
  /*static Future<String> getDeviceToken(BuildContext context) async {
    final DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();
    if (Theme.of(context).platform == TargetPlatform.android) {
      return await deviceInfoPlugin.androidInfo
          .then((deviceInfo) => deviceInfo.androidId.toString());
    } else if (Theme.of(context).platform == TargetPlatform.iOS) {
      return await deviceInfoPlugin.iosInfo
          .then((ss) => ss.identifierForVendor.toString());
    } else {
      return "";
    }
  }*/

  static Future<String> getDeviceToken(BuildContext context) async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    // if (Theme.of(context).platform == TargetPlatform.android) {
    try {
      if (Platform.isAndroid) {
        AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
        return androidInfo.id;

        // } else if (Theme.of(context).platform == TargetPlatform.iOS) {
      } else if (Platform.isIOS) {
        IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
        return iosInfo.identifierForVendor!;
      } else{
        return "12345";
      }
    }catch(e) {
      LogHelper("exception : $e");

      if (kIsWeb) {
        WebBrowserInfo webBrowserInfo = await deviceInfo.webBrowserInfo;
        LogHelper("webBrowserInfo : ${webBrowserInfo.toMap().toString()}");
        return webBrowserInfo.userAgent.toString();
      }else{
        return "1234";
      }
    }
  }

  Future<void> initPlatformState() async {
    final DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();
    Map<String, dynamic> _deviceData = <String, dynamic>{};
    var deviceData = <String, dynamic>{};

    try {
      if (kIsWeb) {
        deviceData = _readWebBrowserInfo(await deviceInfoPlugin.webBrowserInfo);
      } else {
        if (Platform.isAndroid) {
          deviceData =
              _readAndroidBuildData(await deviceInfoPlugin.androidInfo);
        } else if (Platform.isIOS) {
          deviceData = _readIosDeviceInfo(await deviceInfoPlugin.iosInfo);
        } else if (Platform.isLinux) {
          deviceData = _readLinuxDeviceInfo(await deviceInfoPlugin.linuxInfo);
        } else if (Platform.isMacOS) {
          deviceData = _readMacOsDeviceInfo(await deviceInfoPlugin.macOsInfo);
        } else if (Platform.isWindows) {
          deviceData =
              _readWindowsDeviceInfo(await deviceInfoPlugin.windowsInfo);
        }
      }
    } on PlatformException {
      deviceData = <String, dynamic>{
        'Error:': 'Failed to get platform version.'
      };
    }

    // if (!mounted) return;

    // setState(() {
      _deviceData = deviceData;
    // });
  }

  Map<String, dynamic> _readAndroidBuildData(AndroidDeviceInfo build) {
    return <String, dynamic>{
      'version.securityPatch': build.version.securityPatch,
      'version.sdkInt': build.version.sdkInt,
      'version.release': build.version.release,
      'version.previewSdkInt': build.version.previewSdkInt,
      'version.incremental': build.version.incremental,
      'version.codename': build.version.codename,
      'version.baseOS': build.version.baseOS,
      'board': build.board,
      'bootloader': build.bootloader,
      'brand': build.brand,
      'device': build.device,
      'display': build.display,
      'fingerprint': build.fingerprint,
      'hardware': build.hardware,
      'host': build.host,
      'id': build.id,
      'manufacturer': build.manufacturer,
      'model': build.model,
      'product': build.product,
      'supported32BitAbis': build.supported32BitAbis,
      'supported64BitAbis': build.supported64BitAbis,
      'supportedAbis': build.supportedAbis,
      'tags': build.tags,
      'type': build.type,
      'isPhysicalDevice': build.isPhysicalDevice,
      'systemFeatures': build.systemFeatures,
      // 'displaySizeInches':
      // ((build.displayMetrics.sizeInches * 10).roundToDouble() / 10),
      // 'displayWidthPixels': build.displayMetrics.widthPx,
      // 'displayWidthInches': build.displayMetrics.widthInches,
      // 'displayHeightPixels': build.displayMetrics.heightPx,
      // 'displayHeightInches': build.displayMetrics.heightInches,
      // 'displayXDpi': build.displayMetrics.xDpi,
      // 'displayYDpi': build.displayMetrics.yDpi,
      // 'serialNumber': build.serialNumber,
    };
  }

  Map<String, dynamic> _readIosDeviceInfo(IosDeviceInfo data) {
    return <String, dynamic>{
      'name': data.name,
      'systemName': data.systemName,
      'systemVersion': data.systemVersion,
      'model': data.model,
      'localizedModel': data.localizedModel,
      'identifierForVendor': data.identifierForVendor,
      'isPhysicalDevice': data.isPhysicalDevice,
      'utsname.sysname:': data.utsname.sysname,
      'utsname.nodename:': data.utsname.nodename,
      'utsname.release:': data.utsname.release,
      'utsname.version:': data.utsname.version,
      'utsname.machine:': data.utsname.machine,
    };
  }

  Map<String, dynamic> _readLinuxDeviceInfo(LinuxDeviceInfo data) {
    return <String, dynamic>{
      'name': data.name,
      'version': data.version,
      'id': data.id,
      'idLike': data.idLike,
      'versionCodename': data.versionCodename,
      'versionId': data.versionId,
      'prettyName': data.prettyName,
      'buildId': data.buildId,
      'variant': data.variant,
      'variantId': data.variantId,
      'machineId': data.machineId,
    };
  }

  Map<String, dynamic> _readWebBrowserInfo(WebBrowserInfo data) {
    return <String, dynamic>{
      'browserName': describeEnum(data.browserName),
      'appCodeName': data.appCodeName,
      'appName': data.appName,
      'appVersion': data.appVersion,
      'deviceMemory': data.deviceMemory,
      'language': data.language,
      'languages': data.languages,
      'platform': data.platform,
      'product': data.product,
      'productSub': data.productSub,
      'userAgent': data.userAgent,
      'vendor': data.vendor,
      'vendorSub': data.vendorSub,
      'hardwareConcurrency': data.hardwareConcurrency,
      'maxTouchPoints': data.maxTouchPoints,
    };
  }

  Map<String, dynamic> _readMacOsDeviceInfo(MacOsDeviceInfo data) {
    return <String, dynamic>{
      'computerName': data.computerName,
      'hostName': data.hostName,
      'arch': data.arch,
      'model': data.model,
      'kernelVersion': data.kernelVersion,
      'osRelease': data.osRelease,
      'activeCPUs': data.activeCPUs,
      'memorySize': data.memorySize,
      'cpuFrequency': data.cpuFrequency,
      'systemGUID': data.systemGUID,
    };
  }

  Map<String, dynamic> _readWindowsDeviceInfo(WindowsDeviceInfo data) {
    return <String, dynamic>{
      'numberOfCores': data.numberOfCores,
      'computerName': data.computerName,
      'systemMemoryInMegabytes': data.systemMemoryInMegabytes,
      'userName': data.userName,
      'majorVersion': data.majorVersion,
      'minorVersion': data.minorVersion,
      'buildNumber': data.buildNumber,
      'platformId': data.platformId,
      'csdVersion': data.csdVersion,
      'servicePackMajor': data.servicePackMajor,
      'servicePackMinor': data.servicePackMinor,
      'suitMask': data.suitMask,
      'productType': data.productType,
      'reserved': data.reserved,
      'buildLab': data.buildLab,
      'buildLabEx': data.buildLabEx,
      'digitalProductId': data.digitalProductId,
      'displayVersion': data.displayVersion,
      'editionId': data.editionId,
      'installDate': data.installDate,
      'productId': data.productId,
      'productName': data.productName,
      'registeredOwner': data.registeredOwner,
      'releaseId': data.releaseId,
      'deviceId': data.deviceId,
    };
  }


  /* compress image
  * @param uploadImage - Compress image size without reducing image quality
  * */
/*  static Future<File> compressImage(File uploadImage) async {
    final tempDir = await getTemporaryDirectory();
    final path = tempDir.path;
    Im.Image image = Im.decodeImage(uploadImage.readAsBytesSync());
    Im.Image smallerImage = Im.copyResize(image, height: 500, width: 500);
    return File(
        '$path/img_${DateFormat('yyyy_MM_dd_HH_mm_ss').format(DateTime.now())}.jpg')
      ..writeAsBytesSync(Im.encodeJpg(smallerImage, quality: 100));
  }*/

  static int getData() {
    var num = Random();
    return num.nextInt(2);
  }

  /* parse or convert date format
  * @param date
  * @param oldFormat - current date format
  * @param newFormat - in which format do you want date
  * */
  static String parseDateFormat({required String date, String? oldFormat, required String newFormat}) {
    //, {bool isUtc = false}) {
    // DateFormat formate = DateFormat(oldFormat);
    // DateFormat("dd-MMM-yyyy").formate(DateTime.parse(poDate))
    // LogHelper("old date formate : $date");
    // if(isUtc) {
    //   return DateFormat(newFormat).format(DateTime.parse(date).toLocal());
    // }else {
    // LogHelper("new date format : ${DateFormat(newFormat).format(DateTime.parse(date))}");
    return date.toString() == 'null' || date.isEmpty ? "":DateFormat(newFormat).format(DateTime.parse(date));
    // }
  }

  static bool compareDates(String date1, String date2, {bool isBefore = false, bool isAfter = false, bool isAtSameMomentAs = false}) {
    // Convert "28-10-2025" to DateTime
    DateTime dt1 = DateFormat("dd-MM-yyyy").parse(date1);
    DateTime dt2 = DateFormat("dd-MM-yyyy").parse(date2);

    if(isBefore) {
      LogHelper("$date1 is before $date2 : ${dt1.isBefore(dt2)}");
      return dt1.isBefore(dt2);
    } else if(isBefore && isAtSameMomentAs) {
      LogHelper("$date1 is before or same as $date2 : ${dt1.isBefore(dt2) || dt1.isAtSameMomentAs(dt2)}");
      return dt1.isBefore(dt2) || dt1.isAtSameMomentAs(dt2);
    } else if(isAfter) {
      LogHelper("$date1 is after $date2 : ${dt1.isAfter(dt2)}");
      return dt1.isAfter(dt2);
    } else if(isAfter && isAtSameMomentAs) {
      LogHelper("$date1 is after or same as $date2 : ${dt1.isAfter(dt2) || dt1.isAtSameMomentAs(dt2)}");
      return dt1.isAfter(dt2) || dt1.isAtSameMomentAs(dt2);
    } else {
      //(isAtSameMomentAs)
      LogHelper("$date1 is same as $date2 : ${dt1.isAtSameMomentAs(dt2)}");
      return dt1.isAtSameMomentAs(dt2);
    }
  }


  // static String formatIndianNumber(num value, {int decimalDigits = 2, bool isCurrencySymbol = true}) {
  //   String symbol = isCurrencySymbol ? "₹ " : "";
  //
  //   // Create formatter for Indian numbering system
  //   final NumberFormat formatter = NumberFormat.currency(
  //     locale: 'en_IN',
  //     symbol: symbol, // no currency symbol
  //     decimalDigits: decimalDigits,
  //   );
  //
  //   // Format and trim unnecessary spaces
  //   return formatter.format(value).trim();
  // }

  static String formatCompactIndian(double amount, {bool isCurrencySymbol = false}) {
    String symbol = isCurrencySymbol ? "₹ " : "";

    if (amount >= 10000000) { // 1 Crore
      return "$symbol${(amount / 10000000).toStringAsFixed(2)} Cr";
    } else if (amount >= 100000) { // 1 Lakh
      return "$symbol${(amount / 100000).toStringAsFixed(2)} L";
    } else if (amount >= 1000) { // 1 Thousand
      return "$symbol${(amount / 1000).toStringAsFixed(2)} K";
    } else {
      return NumberFormat.currency(locale: 'en_IN', symbol: symbol).format(amount);
    }
  }

  static TextStyle setTextStyle(double fontSize, FontWeight fontWeight,
      {Color color = blackColor,
      String fontFamily = ConstantLabels.Muli,
      double? height,
      TextDecoration decoration = TextDecoration.none}) {
    return TextStyle(
        fontFamily: fontFamily,
        color: color,
        height: height,
        decoration: decoration,
        fontWeight: fontWeight,
        fontSize: fontSize);
  }

  static String decodeEscapedHtml(String input) {
    return input
        .replaceAll(r'\u003C', '<')
        .replaceAll(r'\u003E', '>');
  }

  static String parseHtmlString(String htmlString) {
    final document = parse(htmlString);
    final String parsedString = parse(document.body!.text).documentElement!.text;
    return parsedString;
  }

  static String parseHtmlStringWithPoints(String htmlString, String splitBy) {
    final document = parse(htmlString);
    String parsedString = parse(document.body!.text).documentElement!.text;
    var newParsedString = parsedString.split(splitBy);
    // var newParsedString = parsedString.split("\<br />");
    // var readLines = ['Test1', 'Test2', 'Test3'];
    // String getNewLineString() {
    StringBuffer sb = StringBuffer();
    for (String line in newParsedString) {
      if(newParsedString.indexOf(line) == parsedString.split(splitBy).length -1) {
      // if(newParsedString.indexOf(line) == parsedString.split("\<br />").length -1) {
        sb.write("$line");
      }else{
        sb.write("$line\n");
      }
    }
    return sb.toString();
    // }
    // return parsedString;
  }

  static InputDecoration textFieldInputDecoration(String hintText,
      {String? labelText}) {
    return InputDecoration(
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(32.0),
            borderSide: const BorderSide(color: greyColor)),
        contentPadding: const EdgeInsets.only(
            left: 24.0, right: 24.0, top: 12.0, bottom: 12.0),
        counterText: '',
        hintText: hintText,
        labelText: labelText,
        hintStyle: CommonMethods.setTextStyle(
            AppFontStyleAndSize.subTitle, AppFontStyleAndSize.regular,
            color: greyColor));
  }

  static getValueFromtxt(Text txt) {
    var value = txt.data;
    return value;
  }

  static getMyText(String title) {
    Text myText = Text(title,
        style: CommonMethods.setTextStyle(
            AppFontStyleAndSize.subTitle, AppFontStyleAndSize.bold,
            color: whiteColor));
    return getValueFromtxt(myText).toString();
  }

/*
  static showToast(String msg) {
    Fluttertoast.showToast(
        msg: msg,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.TOP,
        timeInSecForIosWeb: 3,
        backgroundColor: greenColor,
        textColor: Colors.white);
  }
*/

/*
  static Future<Map<String, dynamic>> sendAndRetrieveMessage(
      {String fcmToken, String title, String body, String click}) async {
    final FirebaseMessaging _firebaseMessaging = FirebaseMessaging();
    await _firebaseMessaging.requestNotificationPermissions(
      const IosNotificationSettings(
          sound: true, badge: true, alert: true, provisional: false),
    );

    await http.post(Uri.parse('https://fcm.googleapis.com/fcm/send'),
      headers: <String, String>{
        'Content-Type': 'application/json',
        'Authorization': 'key=$fcmToken',
      },
      body: jsonEncode(
        <String, dynamic>{
          'notification': <String, dynamic>{'body': body, 'title': title},
          'priority': 'high',
          'data': <String, dynamic>{
            'click_action': click,
            'id': '1',
            'status': 'done'
          },
          'to': await _firebaseMessaging.getToken(),
        },
      ),
    );

    final Completer<Map<String, dynamic>> completer =
        Completer<Map<String, dynamic>>();

    _firebaseMessaging.configure(
      onMessage: (Map<String, dynamic> message) async {
        completer.complete(message);
      },
    );

    return completer.future;
  }
*/

  static getAppBar(BuildContext context,
      {widget,
      GlobalKey<ScaffoldState>? scaffoldKey,
      String? comeFrom,
      String title = '',
      String? leadingIcon,
      IconData? leadingIconBtn,
      Function? onLeadingTap, // = null,
      bool isGoToHome = false,
      bool titleCenter = true,
      Color bgColor = Colors.white,
      Color shadowColor = Colors.black12,
      int actionsIconSize = 0,
      List<String>? actionIcon,
      List<int> badges = const [],
      List<Function>? onActionTap,
      Widget? bottom,
      Size? bottomWidgetSize,
        List<Widget>? actionIconWidget,
      }) {
    return AppBar(
      systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent, //primaryColor1,
        statusBarIconBrightness: Brightness.dark, // top bar icons dark for Android
        statusBarBrightness: Brightness.light, // top bar icons dark for Ios
      ),

      // brightness: Brightness.light,
      // iconTheme: IconThemeData(color: Colors.black),
      flexibleSpace: Stack(
        children: [
          /*ClipRRect(
              borderRadius:  BorderRadius.only(
                  bottomLeft: Radius.circular(20.0),
                  bottomRight: Radius.circular(20.0)),
              child: Image.asset(
                ImageSrc.header_bg,
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.width - 50,
                fit: BoxFit.fill,
              ),
            ),*/
          Container(
            decoration: BoxDecoration(
                // borderRadius: BorderRadius.only(
                //     bottomLeft: Radius.circular(20.0),
                //     bottomRight: Radius.circular(20.0)),
                color: bgColor,
                // gradient: LinearGradient(
                //     colors: isGradientEnabled
                //         ? [
                //             gradientStartingColors,
                //             gradientMiddleColors,
                //             gradientEndingColors
                //           ]
                //         : [topBarBackgroundColors, topBarBackgroundColors]),
                boxShadow: bgColor == Colors.transparent ? [] : [
                  BoxShadow(
                    color: shadowColor, // .withOpacity(1),
                    spreadRadius: 1,
                    blurRadius: 5,
                    offset: const Offset(0, 0),
                  ),
                ]
              ),
            // child: Image.asset(ImageSrc.ic_header_bg,
            //     width: MediaQuery.of(context).size.width,
            //     height: 200,
            //     fit: BoxFit.fill),
          ),
        ],
      ),
      backgroundColor: bgColor, //Colors.transparent,
      forceMaterialTransparency: bgColor == Colors.transparent ? true : false,
      // shadowColor: Colors.transparent,
      /*   shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(20.0),
              bottomRight: Radius.circular(20.0))),
   */
      centerTitle: titleCenter,
      // ? true,
      titleSpacing: 15.w,
      toolbarHeight: bottom != null ? 75.h : 65.h,
      elevation: 0,
      shadowColor: Colors.transparent,
      leading: InkWell(
        onTap: () {
          /*  CommonMethods.changeStatusBarColor(statusBarColor: primaryColor1, iconBrightness: Brightness.dark);*/
          if (comeFrom == ConstantLabels.drawer) {
            scaffoldKey!.currentState!.openDrawer();

          }else {
            if (onLeadingTap != null) {
              onLeadingTap();
            } else {
              if (isGoToHome == true) {
                // goToNext(context, DashboardScreen(comeFrom: ""));
              } else {
                Navigator.pop(context);
              }
            }
          }
        },
        child: Container(
            // padding: EdgeInsets.all(comeFrom == ConstantLabels.drawer ? 2.w : 5.w),
            padding: EdgeInsets.only(left: 10.w),
            width:  35.w,
            height:  35.w,
            decoration: BoxDecoration(
              // shape: BoxShape.circle,
              borderRadius: BorderRadius.circular(10.0),
              color: Colors.transparent
              // border: Border.all(color: blackColor, width: 1)
            ),
            child: leadingIcon != null ? Image.asset(leadingIcon, width: 10.w, height: 10.h, color: topBarTextColors):
            Icon(comeFrom == ConstantLabels.drawer ? Icons.menu : leadingIconBtn ?? Icons.arrow_back_ios_rounded, size: comeFrom == ConstantLabels.drawer ? 25.w : 22.w, color: topBarTextColors)),
            // child: Image.asset(ImageSrc.ic_back, width: 30, height: 30, color: topBarTextColors)),
      ),leadingWidth: leadingIcon != null ? 35.w : 50.w,
      title: CommonText(
          txt: title.toLowerCase().toTitleCase(),
          color: blackColor,textOverflow: TextOverflow.ellipsis,
          fontSize: title.length > 25 ? AppFontStyleAndSize.descriptionText : title.length < 15 ? AppFontStyleAndSize.title : AppFontStyleAndSize.subTitle,
          fontWeight: AppFontStyleAndSize.bold),
      // Text(title.toLowerCase().toTitleCase(),
      //     overflow: TextOverflow.ellipsis,
      //     style: CommonMethods.setTextStyle(
      //         title.length > 25 ? AppFontStyleAndSize.descriptionText : title.length < 15 ? AppFontStyleAndSize.title : AppFontStyleAndSize.subTitle,
      //         // AppFontStyleAndSize.title,
      //         AppFontStyleAndSize.bold,
      //     color: blackColor
      //     // color: topBarTextColors
      //     )),
      actions:  actionIconWidget != null && actionIconWidget.isNotEmpty ? actionIconWidget :
      getActionIcons(actionsIconSize, actionIcon, onActionTap, badges: badges),
      bottom: PreferredSize(preferredSize: bottomWidgetSize ?? const Size(0, 0), child: bottom ?? Container()),
    );
  }
  
  static getProfilePicAppBar(BuildContext context,
      {widget,
        GlobalKey<ScaffoldState>? scaffoldKey,
        String? comeFrom,
        String title = '',
        Widget? titleWidget,
        String? leadingImage = '',
        Widget? profileName,
        bool titleCenter = true,
        bool isProfileShowUName = false,
        int? actionsIconSize,
        Color bgColor = Colors.white,
        Color shadowColor = Colors.black12,
        List<String>? actionIcon,
        List<int> badges = const [],
        List<Function>? onActionTap,
        Function? onLeadingTap,
        Widget? bottom,
        Size? bottomWidgetSize,
        List<Widget>? actionIconWidget,
      }) {
    return AppBar(
      systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark, //top bar icons
        statusBarBrightness: Brightness.light, //top bar icons
      ),
      // brightness: Brightness.light,
      flexibleSpace: // Stack(children: [
      Container(
        // height: 200,
        color: bgColor,
      ),
      // Image.asset(ImageSrc.ic_header_bg,
      //     width: MediaQuery.of(context).size.width,
      //     height: 200,
      //     fit: BoxFit.fill),
      // ]),
      backgroundColor: bgColor, //Colors.transparent,
      forceMaterialTransparency: false, //bgColor == Colors.transparent ? true : false,
      centerTitle: titleCenter,
      titleSpacing: 15.w,
      toolbarHeight: bottom != null ? 75.h : 65.h,
      elevation: 0,
      leading: InkWell(
        highlightColor: Colors.transparent,
        splashColor: Colors.transparent,
        borderRadius: BorderRadius.all(Radius.circular(32.w)),
        onTap: () {
          onLeadingTap?.call();
        },
        child: Container(
          margin: EdgeInsets.only(left: 12.w, right: 0.w),
          width: 35.w,
          height: 35.h,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            // color: Colors.black12,
            color: primaryColor1.withOpacity(0.1),
          ),
          alignment: Alignment.center,
          child: isProfileShowUName
              ? profileName
          // CommonText(
          //   txt: formatName(profileName ?? ""), // returns initials like "SP"
          //   fontSize: AppFontStyleAndSize.subTitle,
          //   fontWeight: AppFontStyleAndSize.bold,
          //   color: blackColor, // Ensure text is visible
          // )
              : (leadingImage!.isEmpty
              ? Icon(Icons.person, size: AppFontStyleAndSize.title, color: Colors.black)
              : CircleAvatar(
            backgroundColor: Colors.transparent,
            backgroundImage: NetworkImage(leadingImage),
          )
              /*ClipRRect( borderRadius: BorderRadius.all(Radius.circular(32.0)),
        child: CachedNetworkImage(
          imageUrl: ServerConfigs.SERVER_URL + leadingImage,
          // fit: BoxFit.cover,
          width: 30,
          height: 30,
          progressIndicatorBuilder:
              (context, url, downloadProgress) => Center(
              child: CircularProgressIndicator(
                  value: downloadProgress.progress)),
          errorWidget: (context, url, error) => Icon(Icons.error),
        ),
      )*/
          ),
        ),
      ),

      title: titleWidget ?? CommonText(
          txt: title,
          color: blackColor,
          fontSize: AppFontStyleAndSize.title,
          fontWeight: AppFontStyleAndSize.bold),
      // Text(title,
      //     style: CommonMethods.setTextStyle(color: blackColor,
      //       // title.length < 15 ? AppFontStyleAndSize.title : AppFontStyleAndSize.subTitle,
      //         AppFontStyleAndSize.title,
      //         AppFontStyleAndSize.bold)),
      actions:
      actionIconWidget != null && actionIconWidget.isNotEmpty ? actionIconWidget :
      getActionIcons(actionsIconSize!, actionIcon, onActionTap, badges: badges),
      bottom: PreferredSize(preferredSize: bottomWidgetSize ?? const Size(0, 0), child: bottom ?? Container()),
    );
  }

  static List<Widget> getActionIcons(
      int size, List<String>? actionIcon, List<Function>? onActionTap,
      {List<int> badges = const []}) {
    List<Widget> wids = [];
    for (int i = 0; i < size; i++) {
      wids.add(
            Container(
          // padding: const EdgeInsets.only(right: 5.0),
          child: Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                  alignment: size > 1
                      ? i == 0
                          ? Alignment.centerRight
                          : Alignment.centerLeft
                      : Alignment.centerLeft,
                  // icon: Icon(Icons.delete, color: whiteColor),
                  icon: // actionIcon[i].contains('Icons') ?
                      Image.asset(actionIcon![i], width: 24.w, height: 24.h, color: topBarTextColors),
                  //  : (actionIcon[i], color: whiteColor),// width: 24, height: 24,
                  onPressed: () => onActionTap![i]()),
              Positioned(
                  top: 5.h,
                  right: 5.w,
                  child:
              badges.isNotEmpty && badges[i] > 0 ? CircleAvatar(
                    radius: 8,
                    backgroundColor: Colors.red,
                    child: Text("${badges[i]}",
                        style:TextStyle(fontSize: AppFontStyleAndSize.tinyText,color: whiteColor)))
                  :Container())
            ],
          )));
    }
    return wids;
  }

  /* show snack bar
  * @param scaffoldKey - key
  * @param msg - text message
  * */
  static showError(BuildContext context, String msg, {int? duration}) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      // scaffoldKey.currentState!.showSnackBar(SnackBar(
      content: Container(
          margin: EdgeInsets.all(10.w),
          decoration: const BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.all(Radius.circular(10.0))),
          child: Row(
            children: <Widget>[
              Icon(
                Icons.error,
                color: whiteColor,
                size: 16.w,
              ),
              SizedBox(
                width: 8.w,
              ),
              Flexible(
                  child: Text(
                msg,
                style: setTextStyle(AppFontStyleAndSize.descriptionText,
                    AppFontStyleAndSize.medium,
                    color: whiteColor),
              )),
            ],
          )),
      duration: duration != null
          ? Duration(seconds: duration)
          : const Duration(seconds: 2),
      backgroundColor: Colors.red,
    ));
  }

  static showFlushBar(BuildContext context,
      {
      // String? title_,
      required String? msg_,
      IconData? icon_,
      bool status_ = true,
      int? duration}) {
    Flushbar(
      backgroundColor: status_ ? greenColor : Colors.red,
      borderRadius: const BorderRadius.all(Radius.circular(10)),
      /*  backgroundGradient: LinearGradient(
        colors: [redColor, blackColor],
      ), */
      icon: Icon(icon_ ?? (status_ ? Icons.done_all : Icons.error), color: whiteColor),
      /* titleText: Text.rich(TextSpan(
          text: '$title_',
          style: CommonMethods.setTextStyle(
              AppFontStyleAndSize.subTitle, AppFontStyleAndSize.bold,
              color: whiteColor))),
      titleColor: whiteColor,
      messageColor: whiteColor,
     */
      flushbarStyle: FlushbarStyle.FLOATING,
      flushbarPosition: FlushbarPosition.TOP,
      messageText: Text.rich(TextSpan(
          text: '$msg_',
          style: CommonMethods.setTextStyle(
              AppFontStyleAndSize.smallText, AppFontStyleAndSize.bold,
              color: whiteColor))),
      // message:"Item Added to Cart Successfully",
      reverseAnimationCurve: Curves.decelerate,
      forwardAnimationCurve: Curves.elasticInOut,
      margin: const EdgeInsets.all(10.0),
      duration: Duration(seconds: duration ?? 3),
      // duration: Duration(seconds: duration != null ? duration : 3),
    ).show(context);
  }

  static titleText(String text) {
    /* Text text_ = Text.rich(
        TextSpan(
        text: '$text'));*/
    TextEditingController textController = TextEditingController();
    textController.text = text;

    TextField myStyleText = TextField(
        controller: textController,
        style: setTextStyle(
            AppFontStyleAndSize.subTitle, AppFontStyleAndSize.bold,
            color: whiteColor));
    return myStyleText.controller!.text.toString();
  }

  static title_text(String text) {
    text != null
        ? Text.rich(
            TextSpan(
              text: text,
              style: CommonMethods.setTextStyle(
                  AppFontStyleAndSize.subTitle, AppFontStyleAndSize.bold,
                  color:
                      whiteColor), // default text style //fontWeight: FontWeight.bold,
              /* children: <TextSpan>[
          TextSpan(text: '$text2', style: TextStyle(color: primaryColor1, fontSize: 12)), //fontStyle: FontStyle.italic, // const Color(0xff555555)
          TextSpan(text: '$text3', style: TextStyle(fontSize: 12)), //fontWeight: FontWeight.bold,
        ],*/
            ),
          )
        /*;
    Text(
            text,
            style: CommonMethods.setTextStyle(
                AppFontStyleAndSize.subTitle, AppFontStyleAndSize.bold,
                color: whiteColor),
          )*/
        : "";
    return text;
  }

  static bool isBannerTestAd() {
    bool result = true;
    Random r = Random();
    result = r.nextDouble() <= 0.5;
    LogHelper("isBannerTestAd : $result");
    return result; // true;
  }

  static bool isNativeTestAd() {
    bool result = true;
    Random r = Random();
    result = r.nextDouble() <= 0.5;
    LogHelper("isNativeTestAd : $result");
    return result; // true;
  }

  static msgText(String? text) {
    text != null
        ? Text(
            text,
            style: CommonMethods.setTextStyle(
                AppFontStyleAndSize.descriptionText, AppFontStyleAndSize.medium,
                color: whiteColor),
          )
        : "";
    return text;
  }

  static void showOfferDialog(
      {BuildContext? context,
      required String title,
      required String message,
      required String dynamicImage,
      bool isCloseIconVisible = true,
      required String button,
      Function? onTap}) {
    showDialog(
        context: context!,
        builder: (context) =>
            // return
            Dialog(
                shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(20.0))),
                insetPadding: const EdgeInsets.all(20),
                backgroundColor: Colors.transparent,
                child: Stack(
                  alignment: Alignment.topRight,
                  children: [
                    SingleChildScrollView(
                      child: Container(
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.rectangle,
                          borderRadius: BorderRadius.all(Radius.circular(20)),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 10.0,
                              offset: Offset(0.0, 10.0),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          // mainAxisAlignment: MainAxisAlignment.center,
                          // crossAxisAlignment: CrossAxisAlignment.center,
                          children: <Widget>[
                            Stack(
                              alignment: Alignment.bottomCenter,
                              children: [
                                /*Visibility(
                                  visible: */
                                dynamicImage.isEmpty
                                    ? Container()
                                    : /*child:*/ Container(
                                        constraints: BoxConstraints(
                                            minWidth: MediaQuery.of(context)
                                                .size
                                                .width,
                                            maxHeight: MediaQuery.of(context)
                                                .size
                                                .width),
                                        child: ClipRRect(
                                            borderRadius: message.isNotEmpty
                                                ? const BorderRadius.only(
                                                    topLeft:
                                                        Radius.circular(20.0),
                                                    topRight:
                                                        Radius.circular(20.0))
                                                : const BorderRadius.all(
                                                    Radius.circular(20.0)),
                                            child:
                                                // Image.asset(imagePath, fit: BoxFit.fill)),
                                                CachedNetworkImage(
                                              width: MediaQuery.of(context)
                                                  .size
                                                  .width,
                                              height: MediaQuery.of(context)
                                                  .size
                                                  .width,
                                              imageUrl: dynamicImage ??
                                                  ImageSrc.ic_launcher,
                                              // fit: BoxFit.cover,
                                              progressIndicatorBuilder: (context,
                                                      url, downloadProgress) =>
                                                  Center(
                                                      child: CircularProgressIndicator(
                                                          value:
                                                              downloadProgress
                                                                  .progress)),
                                              errorWidget:
                                                  (context, url, error) =>
                                                      const Icon(Icons.error),
                                            )),
                                      ),
                                // ),
                                Container(
                                  width: MediaQuery.of(context).size.width,
                                  color: Colors.black54,
                                  // decoration: BoxDecoration(gradient: LinearGradient(colors: [primaryColor2, primaryColor1])),
                                  child: Column(
                                    children: [
                                      Visibility(
                                        visible: title.isNotEmpty,
                                        child: Text(
                                          title,
                                          textAlign: TextAlign.center,
                                          style: CommonMethods.setTextStyle(
                                              AppFontStyleAndSize.subTitle,
                                              AppFontStyleAndSize.bold),
                                        ),
                                        // GradientText(
                                        //   title,
                                        //   textAlign: TextAlign.center,
                                        //   style: CommonMethods.setTextStyle(
                                        //       AppFontStyleAndSize.subTitle,
                                        //       AppFontStyleAndSize.bold),
                                        //   colors: [
                                        //     primaryColor1,
                                        //     primaryColor1
                                        //   ],
                                        // ),
                                      ),
                                      Visibility(
                                        visible: message.isNotEmpty,
                                        child: Container(
                                          padding: const EdgeInsets.all(12.0),
                                          child: Text(
                                            message,
                                            textAlign: TextAlign.center,
                                            style: CommonMethods.setTextStyle(
                                                AppFontStyleAndSize
                                                    .descriptionText,
                                                AppFontStyleAndSize.medium,
                                                color: whiteColor),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            Visibility(
                              visible: button.isNotEmpty,
                              child: Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  borderRadius: const BorderRadius.only(
                                      bottomLeft: Radius.circular(20.0),
                                      bottomRight: Radius.circular(20.0)),
                                  focusColor: greyColor,
                                  hoverColor: greyColor,
                                  // child: CustomRaisedButton(
                                  // width: 150,
                                  onTap: () {
                                    Navigator.pop(context);
                                    onTap!();
                                  },
                                  child: Container(
                                    width: MediaQuery.of(context).size.width,
                                    height: 45,
                                    alignment: Alignment.center,
                                    decoration: const BoxDecoration(
                                      borderRadius: BorderRadius.only(
                                          bottomLeft: Radius.circular(20.0),
                                          bottomRight: Radius.circular(20.0)),
                                      gradient: LinearGradient(colors: [
                                        primaryColor1,
                                        primaryColor2
                                      ]),
                                    ),
                                    child: Text(
                                      button,
                                      textAlign: TextAlign.center,
                                      style: CommonMethods.setTextStyle(
                                          AppFontStyleAndSize.descriptionText,
                                          AppFontStyleAndSize.bold,
                                          color: whiteColor),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Visibility(
                      visible: isCloseIconVisible,
                      child: Container(
                        width: 35,
                        height: 35,
                        alignment: Alignment.centerRight,
                        // padding: EdgeInsets.only(bottom: 5, right: 5),
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(
                              topRight: Radius.circular(15.0),
                              bottomLeft: Radius.circular(15.0)),
                          gradient: LinearGradient(colors: [Colors.black12]),
                        ),
                        child: IconButton(
                            alignment: Alignment.center,
                            icon: const Icon(Icons.close,
                                size: 20, color: Colors.white),
                            onPressed: () {
                              Navigator.pop(context);
                            }),
                      ),
                    ),
                  ],
                )));
    // });
  }

  static void showCustomAlertDialog(
      {BuildContext? context,
      required String title,
      required String message,
      required String dynamicImage,
      required String button,
      Function? onTap}) {
    showDialog(
        context: context!,
        builder: (context) =>
            // return
            Dialog(
                shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(20.0))),
                insetPadding: const EdgeInsets.all(20),
                backgroundColor: Colors.transparent,
                child: Stack(
                  alignment: Alignment.topRight,
                  children: [
                    Container(
                      child: SingleChildScrollView(
                        child: Container(
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.rectangle,
                            borderRadius: BorderRadius.all(Radius.circular(20)),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 10.0,
                                offset: Offset(0.0, 10.0),
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            // mainAxisAlignment: MainAxisAlignment.center,
                            // crossAxisAlignment: CrossAxisAlignment.center,
                            children: <Widget>[
                              Visibility(
                                visible: dynamicImage.isNotEmpty,
                                child: Container(
                                  constraints: BoxConstraints(
                                      minWidth:
                                          MediaQuery.of(context).size.width,
                                      maxHeight:
                                          MediaQuery.of(context).size.width),
                                  child: ClipRRect(
                                      borderRadius: message.isNotEmpty
                                          ? BorderRadius.only(
                                              topLeft: Radius.circular(20.w),
                                              topRight: Radius.circular(20.w))
                                          : BorderRadius.all(
                                              Radius.circular(20.w)),
                                      child:
                                          // Image.asset(imagePath, fit: BoxFit.fill)),
                                          CachedNetworkImage(
                                        width:
                                            MediaQuery.of(context).size.width,
                                        height:
                                            MediaQuery.of(context).size.width,
                                        imageUrl: dynamicImage ??
                                            ImageSrc.ic_launcher,
                                        // fit: BoxFit.cover,
                                        progressIndicatorBuilder: (context, url,
                                                downloadProgress) =>
                                            Center(
                                                child:
                                                    CircularProgressIndicator(
                                                        value: downloadProgress
                                                            .progress)),
                                        errorWidget: (context, url, error) =>
                                            const Icon(Icons.error),
                                      )),
                                ),
                              ),
                              Visibility(
                                visible: title.isNotEmpty,
                                child: Container(
                                  margin: EdgeInsets.only(
                                      left: 10.w, right: 10.w),
                                  child: Text(
                                    title,
                                    textAlign: TextAlign.center,
                                    style: CommonMethods.setTextStyle(
                                        AppFontStyleAndSize.title,
                                        AppFontStyleAndSize.bold),
                                  ),
                                  // GradientText(
                                  //   title,
                                  //   textAlign: TextAlign.center,
                                  //   style: CommonMethods.setTextStyle(
                                  //       AppFontStyleAndSize.title,
                                  //       AppFontStyleAndSize.bold),
                                  //   colors: [primaryColor1, primaryColor1],
                                  // ),
                                ),
                              ),
                              Visibility(
                                visible: message.isNotEmpty,
                                child: Container(
                                  width: MediaQuery.of(context).size.width,
                                  // color: Colors.black12,
                                  // decoration: BoxDecoration(gradient: LinearGradient(colors: [primaryColor2, primaryColor1])),
                                  padding: EdgeInsets.all(16.w),
                                  child: Text(
                                    message,
                                    textAlign: TextAlign.center,
                                    style: CommonMethods.setTextStyle(
                                        AppFontStyleAndSize.descriptionText,
                                        AppFontStyleAndSize.medium,
                                        color: blackColor),
                                  ),
                                ),
                              ),
                              Visibility(
                                visible: button.isNotEmpty,
                                child: Material(
                                  color: Colors.transparent,
                                  child: InkWell(
                                    borderRadius: const BorderRadius.only(
                                        bottomLeft: Radius.circular(20.0),
                                        bottomRight: Radius.circular(20.0)),
                                    focusColor: greyColor,
                                    hoverColor: greyColor,
                                    // child: CustomRaisedButton(
                                    // width: 150,
                                    onTap: () {
                                      Navigator.pop(context);
                                      onTap!();
                                    },
                                    child: Container(
                                      width: MediaQuery.of(context).size.width,
                                      height: 45.w,
                                      alignment: Alignment.center,
                                      decoration: const BoxDecoration(
                                        borderRadius: BorderRadius.only(
                                            bottomLeft: Radius.circular(20.0),
                                            bottomRight: Radius.circular(20.0)),
                                        gradient: LinearGradient(colors: [
                                          primaryColor1,
                                          primaryColor1
                                        ]),
                                      ),
                                      child: Text(
                                        button,
                                        textAlign: TextAlign.center,
                                        style: CommonMethods.setTextStyle(
                                            AppFontStyleAndSize.descriptionText,
                                            AppFontStyleAndSize.bold,
                                            color: whiteColor),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Container(
                      width: 35.w,
                      height: 35.h,
                      alignment: Alignment.centerRight,
                      // padding: EdgeInsets.all(2.w),
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.only(
                            topRight: Radius.circular(15.0),
                            bottomLeft: Radius.circular(15.0)),
                        gradient: LinearGradient(
                            colors: [primaryColor1, primaryColor1]),
                      ),
                      child: IconButton(
                          alignment: Alignment.center,
                          icon: Icon(Icons.close,
                              size: 22.w, color: Colors.white),
                          onPressed: () {
                            Navigator.pop(context);
                          }),
                    ),
                  ],
                )));
    // });
  }

  static void showBadalDaloSuggestionDialog(
      {BuildContext? context,
      required String title,
      required String message,
      required String dynamicImage,
      required String positiveButton,
      required String negativeButton,
      Function? onTap,
      bool isAssetImage = true}) {
    showDialog(
        context: context!,
        builder: (context) =>
            // return
            Dialog(
                shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(20.0))),
                insetPadding: const EdgeInsets.all(20),
                backgroundColor: Colors.transparent,
                child: Stack(
                  alignment: Alignment.topRight,
                  children: [
                    Container(
                      child: SingleChildScrollView(
                        child: Container(
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.rectangle,
                            borderRadius: BorderRadius.all(Radius.circular(20)),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 10.0,
                                offset: Offset(0.0, 10.0),
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            // mainAxisAlignment: MainAxisAlignment.center,
                            // crossAxisAlignment: CrossAxisAlignment.center,
                            children: <Widget>[
                              Visibility(
                                visible: dynamicImage.isNotEmpty,
                                child: Container(
                                  constraints: BoxConstraints(
                                      minWidth:
                                          MediaQuery.of(context).size.width/2,
                                      maxHeight:
                                          MediaQuery.of(context).size.width/1.5),
                                  child: ClipRRect(
                                      borderRadius: message.isNotEmpty
                                          ? const BorderRadius.only(
                                              topLeft: Radius.circular(20.0),
                                              topRight: Radius.circular(20.0))
                                          : const BorderRadius.all(
                                              Radius.circular(20.0)),
                                      child: isAssetImage ?
                                          Image.asset(dynamicImage,
                                            width: MediaQuery.of(context).size.width,
                                            height: MediaQuery.of(context).size.width,
                                          )
                                         : CachedNetworkImage(
                                        width: MediaQuery.of(context).size.width,
                                        height: MediaQuery.of(context).size.width/1.5,
                                        imageUrl: dynamicImage ?? ImageSrc.ic_launcher,
                                        // fit: BoxFit.cover,
                                        progressIndicatorBuilder: (context, url,
                                                downloadProgress) =>
                                            Center(
                                                child:
                                                    CircularProgressIndicator(
                                                        value: downloadProgress
                                                            .progress)),
                                        errorWidget: (context, url, error) =>
                                            const Icon(Icons.error),
                                      )),
                                ),
                              ),
                              Visibility(
                                visible: title.isNotEmpty,
                                child: Container(
                                  margin: const EdgeInsets.only(
                                      left: 10, right: 10),
                                  child: Text(
                                    title,
                                    textAlign: TextAlign.center,
                                    style: CommonMethods.setTextStyle(
                                        AppFontStyleAndSize.title,
                                        AppFontStyleAndSize.bold),
                                  ),
                                  // GradientText(
                                  //   title,
                                  //   textAlign: TextAlign.center,
                                  //   style: CommonMethods.setTextStyle(
                                  //       AppFontStyleAndSize.title,
                                  //       AppFontStyleAndSize.bold),
                                  //   colors: [primaryColor1, primaryColor1],
                                  // ),
                                ),
                              ),
                              Visibility(
                                visible: message.isNotEmpty,
                                child: Container(
                                  width: MediaQuery.of(context).size.width,
                                  // color: Colors.black12,
                                  // decoration: BoxDecoration(gradient: LinearGradient(colors: [primaryColor2, primaryColor1])),
                                  padding: const EdgeInsets.all(16.0),
                                  child: Text(
                                    message,
                                    textAlign: TextAlign.center,
                                    style: CommonMethods.setTextStyle(
                                        AppFontStyleAndSize.descriptionText,
                                        AppFontStyleAndSize.medium,
                                        color: blackColor),
                                  ),
                                ),
                              ),
                              Row(
                                children: [
                                  Visibility(
                                    visible: positiveButton.isNotEmpty,
                                    child: Expanded(
                                      child: InkWell(
                                        borderRadius: BorderRadius.only(
                                            bottomLeft: const Radius.circular(20.0),
                                            bottomRight: Radius.circular(negativeButton.isNotEmpty ? 0.0 : 20.0)),
                                        focusColor: greyColor,
                                        hoverColor: greyColor,
                                        // child: CustomRaisedButton(
                                        // width: 150,
                                        onTap: () {
                                          Navigator.pop(context);
                                          onTap!();
                                        },
                                        child: Container(
                                          width: MediaQuery.of(context).size.width,
                                          height: 45,
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.only(
                                                bottomLeft: const Radius.circular(20.0),
                                                bottomRight: Radius.circular(negativeButton.isNotEmpty ? 0.0 : 20.0)),
                                            gradient: const LinearGradient(colors: [
                                              greenColor,
                                              greenColor
                                            ]),
                                          ),
                                          child: Text(
                                            positiveButton,
                                            textAlign: TextAlign.center,
                                            style: CommonMethods.setTextStyle(
                                                AppFontStyleAndSize.descriptionText,
                                                AppFontStyleAndSize.bold,
                                                color: whiteColor),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Visibility(
                                    visible: negativeButton.isNotEmpty,
                                    child: Expanded(
                                      child: InkWell(
                                        borderRadius: BorderRadius.only(
                                            bottomLeft: Radius.circular(positiveButton.isNotEmpty ? 0.0 : 20.0),
                                            bottomRight: const Radius.circular(20.0)),
                                        focusColor: greyColor,
                                        hoverColor: greyColor,
                                        // child: CustomRaisedButton(
                                        // width: 150,
                                        onTap: () {
                                          Navigator.pop(context);
                                        },
                                        child: Container(
                                          width: MediaQuery.of(context).size.width,
                                          height: 45,
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.only(
                                                bottomLeft: Radius.circular(positiveButton.isNotEmpty ? 0.0 : 20.0),
                                                bottomRight: const Radius.circular(20.0)),
                                            gradient: const LinearGradient(colors: [
                                              Colors.red,
                                              Colors.red
                                            ]),
                                          ),
                                          child: Text(
                                            negativeButton,
                                            textAlign: TextAlign.center,
                                            style: CommonMethods.setTextStyle(
                                                AppFontStyleAndSize.descriptionText,
                                                AppFontStyleAndSize.bold,
                                                color: whiteColor),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Visibility(
                      visible: false,
                      child: Container(
                        width: 35,
                        height: 35,
                        alignment: Alignment.centerRight,
                        // padding: EdgeInsets.only(bottom: 5, right: 5),
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(
                              topRight: Radius.circular(15.0),
                              bottomLeft: Radius.circular(15.0)),
                          gradient: LinearGradient(
                              colors: [primaryColor1, primaryColor1]),
                        ),
                        child: IconButton(
                            alignment: Alignment.center,
                            icon: const Icon(Icons.close,
                                size: 20, color: Colors.white),
                            onPressed: () {
                              Navigator.pop(context);
                            }),
                      ),
                    ),
                  ],
                )));
    // });
  }

  /* show dialog with title and message
  * @param context
  * @param title - Title of the dialog
  * @param message - Description/Message
  * @param listener - Dialog dismiss event handler
  * */
  static void showAlertDialog(
      BuildContext context,
      {String title = '', String message = '',Widget? titleWidget,Widget? messageWidget,Function? onTap,String? noBtnTxt,String? yesBtnTxt}) {
    showDialog(
        context: context,
        builder: (context) => AlertDialog(
              title: titleWidget ?? Text(title,
                  style: CommonMethods.setTextStyle(
                      AppFontStyleAndSize.subTitle, AppFontStyleAndSize.bold,
                      )),
              content: messageWidget ?? Text(message,
                  style: CommonMethods.setTextStyle(
                      AppFontStyleAndSize.descriptionText,
                      AppFontStyleAndSize.medium,
                      )),
              actions: <Widget>[
                TextButton(
                    // icon: const Icon(Icons.close, color: Colors.red),
                    child: Text(noBtnTxt ?? "No",
                        style: CommonMethods.setTextStyle(
                            AppFontStyleAndSize.descriptionText,
                            AppFontStyleAndSize.medium,
                            color: Colors.red)),
                    onPressed: () {
                      Navigator.pop(context);
                    }),
                TextButton(
                    child: Text(yesBtnTxt ?? "Yes",
                        style: CommonMethods.setTextStyle(
                            AppFontStyleAndSize.descriptionText,
                            AppFontStyleAndSize.medium,
                            color: primaryColor1)),
                    // IconButton(icon: const Icon(Icons.done, color: greenColor),
                    onPressed: () {
                      Navigator.pop(context);
                      onTap!();
                    })
              ],
            ));
  }

  static void showCallAlertDialog(
      BuildContext context, String title, String message,
      {Function? onTap}) {
    showDialog(
        context: context,
        builder: (context) => AlertDialog(
              title: Text(title,
                  style: CommonMethods.setTextStyle(
                      AppFontStyleAndSize.subTitle, AppFontStyleAndSize.bold)),
              content: Text(message,
                  style: CommonMethods.setTextStyle(
                      AppFontStyleAndSize.descriptionText,
                      AppFontStyleAndSize.medium)),
              actions: <Widget>[
                InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      padding: const EdgeInsets.all(5),
                      margin: const EdgeInsets.all(5),
                      child: Text("Cancel",
                          style: CommonMethods.setTextStyle(
                              AppFontStyleAndSize.descriptionText,
                              AppFontStyleAndSize.bold,
                              color: primaryColor1)
                          // icon: Icon(Icons.close, color: Colors.red),
                          ),
                    )),
                InkWell(
                    onTap: () {
                      onTap!();
                    },
                    child: Container(
                      padding: const EdgeInsets.all(5),
                      margin: const EdgeInsets.all(5),
                      child: Text("Call",
                          style: CommonMethods.setTextStyle(
                              AppFontStyleAndSize.descriptionText,
                              AppFontStyleAndSize.bold,
                              color: greenColor)
                          // icon: Icon(Icons.done, color: greenColor),
                          ),
                    )),
              ],
            ));
  }

  static void showAlertDialogWithImage(
      {BuildContext? context,
      String? title,
      String? message,
      String? dynamicImage,
      String? buttonText,
      Function? onTap}) {
    showDialog(
        context: context!,
        builder: (context) => AlertDialog(
              title: Text(title!,
                  style: CommonMethods.setTextStyle(
                      AppFontStyleAndSize.subTitle, AppFontStyleAndSize.bold)),
              content: SingleChildScrollView(
                child: ListBody(
                  children: <Widget>[
                    Text(message!,
                        style: CommonMethods.setTextStyle(
                            AppFontStyleAndSize.descriptionText,
                            AppFontStyleAndSize.medium)),
                    const SizedBox(height: 20),
                    Image.asset(dynamicImage!)
                  ],
                ),
              ),
              actions: <Widget>[
                /* IconButton(
                    icon: Icon(Icons.close, color: Colors.red),
                    onPressed: () {
                      Navigator.pop(context);
                    }),*/
                CustomRaisedButton(
                    width: 100,
                    height: 40,
                    colors: isGradientEnabled
                      ? [gradientStartingColors, gradientMiddleColors, gradientEndingColors]
                      : [primaryColor1, primaryColor1],
                    child: buttonText!,
                    onPressed: () {
                      Navigator.of(context).pop();
                      // Navigator.pop(context);
                      onTap!();
                    })
              ],
            ));
  }

  static void showAlertDialogWithDynamicImage(
      {BuildContext? context,
      String? title,
      String? message,
      String? dynamicImage,
      String? buttonText,
      Function? onTap}) {
    showDialog(
        context: context!,
        builder: (context) => AlertDialog(
          backgroundColor: Colors.white,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(15.0)),
              ),
              // title: Text(title!, style: CommonMethods.setTextStyle(AppFontStyleAndSize.subTitle, AppFontStyleAndSize.bold)),
              content: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Visibility(
                      visible: dynamicImage!.isNotEmpty,
                      child: ClipRRect(
                          borderRadius: const BorderRadius.all(Radius.circular(15.0)),
                          child: Image.asset(
                              width: MediaQuery.of(context).size.width / 2,
                              height: MediaQuery.of(context).size.width / 2,
                              dynamicImage)),
                          //     CachedNetworkImage(
                          //   width: MediaQuery.of(context).size.width,
                          //   height: MediaQuery.of(context).size.width,
                          //   imageUrl: dynamicImage ?? ImageSrc.ic_launcher,
                          //   // fit: BoxFit.fill,
                          //   progressIndicatorBuilder:
                          //       (context, url, downloadProgress) => Center(
                          //           child: CircularProgressIndicator(
                          //               value: downloadProgress.progress)),
                          //   errorWidget: (context, url, error) =>
                          //       const Icon(Icons.error),
                          // )),
                    ),
                    // const SizedBox(height: 10),
                    Text(title!,
                        textAlign: TextAlign.center,
                        style: CommonMethods.setTextStyle(
                            AppFontStyleAndSize.subTitle, AppFontStyleAndSize.bold)),
                    SizedBox(height: 10.h),
                    Text(message!,
                        textAlign: TextAlign.center,
                        style: CommonMethods.setTextStyle(
                            AppFontStyleAndSize.descriptionText,
                            AppFontStyleAndSize.medium)),
                    // const SizedBox(height: 20),
                  ],
                ),
              ),
              actions: <Widget>[
                /* IconButton(
                    icon: Icon(Icons.close, color: Colors.red),
                    onPressed: () {
                      Navigator.pop(context);
                    }),*/
                Center(
                  child: CustomRaisedButton(
                      width: MediaQuery.of(context).size.width / 2,
                      height: 40.h,
                      colors: isGradientEnabled
                          ? [gradientStartingColors, gradientMiddleColors, gradientEndingColors]
                          : [primaryColor1, primaryColor1],
                      child: buttonText!,
                      onPressed: () {
                        Navigator.of(context).pop();
                        // Navigator.pop(context);
                        onTap!();
                      }),
                )
              ],
            ));
  }

  static void showAlertDialogWithTextField(
      {BuildContext? context,
      String? title,
      String? message,
      String? labelText,
      String? hintText,
      TextEditingController? textController,
      String? buttonText,
      Function? onTap}) {
    showDialog(
        context: context!,
        builder: (context) => AlertDialog(
              title: Text(title!,
                  style: CommonMethods.setTextStyle(
                      AppFontStyleAndSize.subTitle, AppFontStyleAndSize.bold)),
              content: SingleChildScrollView(
                child: ListBody(
                  children: <Widget>[
                    Text(message!,
                        style: CommonMethods.setTextStyle(
                            AppFontStyleAndSize.descriptionText,
                            AppFontStyleAndSize.medium)),
                    const SizedBox(height: 20),
                    CustomTextField(
                        controller: textController,
                        labelText: labelText,
                        hintText: hintText),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
              actions: <Widget>[
                /* IconButton(
                    icon: Icon(Icons.close, color: Colors.red),
                    onPressed: () {
                      Navigator.pop(context);
                    }),*/
                Center(
                  child: CustomRaisedButton(
                      width: 100,
                      height: 40,
                      colors: isGradientEnabled
                          ? [gradientStartingColors, gradientMiddleColors, gradientEndingColors]
                          : [primaryColor1, primaryColor1],
                      child: buttonText!,
                      onPressed: () {
                        Navigator.of(context).pop();
                        // Navigator.pop(context);
                        onTap!(textController!.text);
                      }),
                )
              ],
            ));
  }

/*
  static String extractPayload(String payload) {
    try {
      String strPwd = ConstantLabels.ext_payload_k;
      String strIv = ConstantLabels.ext_payload_i;
      var iv = CryptoPack.sha256
          .convert(ConvertPack.utf8.encode(strIv))
          .toString()
          .substring(0, 16); // Consider the first 16 bytes of all 64 bytes
      var key = CryptoPack.sha256
          .convert(ConvertPack.utf8.encode(strPwd))
          .toString()
          .substring(0, 32); // Consider the first 32 bytes of all 64 bytes
      EncryptPack.IV ivObj = EncryptPack.IV.fromUtf8(iv);
      EncryptPack.Key keyObj = EncryptPack.Key.fromUtf8(key);
      final encrypter = EncryptPack.Encrypter(EncryptPack.AES(keyObj,
          mode: EncryptPack.AESMode.cbc)); // Apply CBC mode
      final encrypted = encrypter.encrypt(payload, iv: ivObj);
      final decrypted = encrypter.decrypt(encrypted, iv: ivObj);
      // String firstBase64Decoding = new String.fromCharCodes(ConvertPack.base64.decode(payload));              // First Base64 decoding
      // LogHelper("payload firstBase64Decoding : $firstBase64Decoding");
      // final decrypted = encrypter.decrypt(EncryptPack.Encrypted.fromBase64(firstBase64Decoding), iv: ivObj);  // Second Base64 decoding (during decryption)
      // final decrypted = encrypter.decrypt(EncryptPack.Encrypted.fromBase64(encrypted), iv: ivObj);  // Second Base64 decoding (during decryption)
      // ---
      // LogHelper("payload original : $payload");
      // LogHelper("payload encrypted : $encrypted");
      // LogHelper("payload encrypted.base64 : ${encrypted.base64}");
      LogHelper("payload decrypted : $decrypted");
      return encrypted.base64.toString();
    } catch (Exception) {
      LogHelper("Exception : $Exception");
    }
  }

  static String deExtractPayload(final encrypted) {
    try {
      String strPwd = ConstantLabels.ext_payload_k;
      String strIv = ConstantLabels.ext_payload_i;
      var iv = CryptoPack.sha256
          .convert(ConvertPack.utf8.encode(strIv))
          .toString()
          .substring(0, 16); // Consider the first 16 bytes of all 64 bytes
      var key = CryptoPack.sha256
          .convert(ConvertPack.utf8.encode(strPwd))
          .toString()
          .substring(0, 32); // Consider the first 32 bytes of all 64 bytes
      EncryptPack.IV ivObj = EncryptPack.IV.fromUtf8(iv);
      EncryptPack.Key keyObj = EncryptPack.Key.fromUtf8(key);
      final encrypter = EncryptPack.Encrypter(EncryptPack.AES(keyObj,
          mode: EncryptPack.AESMode.cbc)); // Apply CBC mode
      // encrypted = encrypter.encrypt(payload, iv: ivObj);
      final decrypted = encrypter.decrypt(encrypted, iv: ivObj);
      // String firstBase64Decoding = new String.fromCharCodes(ConvertPack.base64.decode(payload));              // First Base64 decoding
      // LogHelper("payload firstBase64Decoding : $firstBase64Decoding");
      // final decrypted = encrypter.decrypt(EncryptPack.Encrypted.fromBase64(firstBase64Decoding), iv: ivObj);  // Second Base64 decoding (during decryption)
      // final decrypted = encrypter.decrypt(EncryptPack.Encrypted.fromBase64(encrypted), iv: ivObj);  // Second Base64 decoding (during decryption)
      // LogHelper("link encrypted : $encrypted");
      // LogHelper("link decrypted : $decrypted");
      return decrypted.toString();
    } catch (Exception) {
      LogHelper("Exception : $Exception");
    }
  }
*/

  static decimalPlaces(String amount, {int? decimals}) {
    return double.parse(amount).toStringAsFixed(decimals ?? 2);
    // .toStringAsFixed(decimals != null ? decimals : 2);
  }

  // static void openUrl(String url) async {
  //   // Future<void> _launchUrl()  {
  //     if (!await launchUrl(Uri.parse(url))) {
  //       throw Exception('Could not launch $url');
  //     // }
  //   }
  // }

  /// Determine the current position of the device.
  ///
  /// When the location services are not enabled or permissions
  /// are denied the `Future` will return an error.
  // static Future<Position> _determinePosition(BuildContext context) async {
  //   bool serviceEnabled;
  //   LocationPermission permission;
  //
  //   // Test if location services are enabled.
  //   serviceEnabled = await Geolocator.isLocationServiceEnabled();
  //   if (!serviceEnabled) {
  //     // Location services are not enabled don't continue
  //     // accessing the position and request users of the
  //     // App to enable the location services.
  //
  //     await Geolocator.openLocationSettings().then((value) async {
  //       // _determinePosition(context)
  //       LogHelper("openLocationSettings : $value");
  //       permission = await Geolocator.requestPermission();
  //       await Geolocator.getCurrentPosition(
  //           desiredAccuracy: LocationAccuracy.high);
  //     });
  //     CommonMethods.showError(context, "Location services are disabled.");
  //     // return Future.error('Location services are disabled.');
  //   }
  //
  //   permission = await Geolocator.checkPermission();
  //   if (permission == LocationPermission.denied) {
  //     CommonMethods.showError(context, "You denied location permission");
  //     permission = await Geolocator.requestPermission();
  //     if (permission == LocationPermission.denied) {
  //       CommonMethods.showError(context, "You denied location permission");
  //       permission = await Geolocator.requestPermission();
  //       // Permissions are denied, next time you could try
  //       // requesting permissions again (this is also where
  //       // Android's shouldShowRequestPermissionRationale
  //       // returned true. According to Android guidelines
  //       // your App should show an explanatory UI now.
  //       // return Future.error('Location permissions are denied');
  //     }
  //   }
  //
  //   if (permission == LocationPermission.deniedForever) {
  //     CommonMethods.showError(context, "You denied location permission");
  //     permission = await Geolocator.requestPermission();
  //     // Permissions are denied forever, handle appropriately.
  //     // return Future.error('Location permissions are permanently denied, we cannot request permissions.');
  //   }
  //
  //   // When we reach here, permissions are granted and we can
  //   // continue accessing the position of the device.
  //   return await Geolocator.getCurrentPosition(
  //       desiredAccuracy: LocationAccuracy.high);
  //
  // }

  // static getCurrentLocation(BuildContext context, {TextEditingController? locationController, Function? onTap}) async{ //, Function? latitude, Function? longitude}) async {
  //   Position? _currentPosition;
  //
  //   LocationPermission? permission;
  //   await Permission.location.request();
  //   Map<Permission, PermissionStatus> statuses = await [
  //     Permission.location
  //   ].request();
  //
  //   try{
  //
  //     if (statuses[Permission.location]!.isRestricted) {
  //       LogHelper(".... permissions isRestricted...");
  //       Permission.location.request();
  //       // openAppInfo();
  //     } else if (statuses[Permission.location]!.isDenied) {
  //       LogHelper(".... permissions isDenied...");
  //       Permission.location.request();
  //       // _determinePosition();
  //     } else if (statuses[Permission.location]!.isPermanentlyDenied) {
  //       LogHelper(".... permissions isPermanentlyDenied...");
  //       Permission.location.request();
  //       // openAppInfo();
  //     } else if (statuses[Permission.location]!.isGranted) {
  //         LogHelper("Yahooooo.... location permissions granted...");
  //         await _determinePosition(context).then((value) => _currentPosition = value);
  //     }
  //
  //     LogHelper("latitude ${_currentPosition!.latitude}");
  //     LogHelper("longitude ${_currentPosition!.longitude}");
  //
  //     var addresses = await Geocoding.placemarkFromCoordinates(_currentPosition!.latitude, _currentPosition!.longitude);
  //     var place = addresses.first;
  //     // LogHelper(' ${first.locality}, ${first.adminArea},${first.subLocality}, ${first.subAdminArea},${first.addressLine}, ${first.featureName},${first.thoroughfare}, ${first.subThoroughfare}');
  //     LogHelper('"${place.locality},${place.postalCode},${place.administrativeArea},${place.country}"');
  //
  //     LogHelper("place ::::: $place");
  //     locationController!.text = "${place.locality},${place.postalCode}";
  //
  //     // Navigator.of(context).pop();
  //     onTap!(locationController!.text);
  //
  //   } catch (e) {
  //     LogHelper(e);
  //   }
  // }



  static getAddressFromLatLng(double lat, double lng) async {
    String _host = 'https://maps.google.com/maps/api/geocode/json';
    String mapApiKey = 'AIzaSyByzF3Dv1opEknkdPqbgyupUmXf7pKkMAY';
    final url = '$_host?key=$mapApiKey&language=en&latlng=$lat,$lng';
    LogHelper("url $url");
    if(lat != null && lng != null){
      var response = await http.get(Uri.parse(url));
      if(response.statusCode == 200) {
        Map data = jsonDecode(response.body);
        String _formattedAddress = data["results"][0]["formatted_address"];
        LogHelper("response ==== $_formattedAddress");
        return _formattedAddress;
      } else return null;
    } else return null;
  }

  // static Future<String> getDynamicBaseUrl() async {
  //   String baseUrl = await SessionManager.getStringData(SessionManager.DYNAMIC_SERVER_URL);
  //   if(baseUrl == ServerConfigs.BASE_URL){
  //     LogHelper("Static Base Url Called");
  //   }else {
  //     baseUrl = baseUrl.contains(ServerConfigs.API_FE) ? baseUrl : baseUrl + ServerConfigs.API_FE;
  //     LogHelper("Dynamic Base Url Called : $baseUrl");
  //   }
  //   return baseUrl;
  // }


  static void uploadImagePopUp(BuildContext context, setState,
      {required Function onCameraTap, required Function onGalleryTap, bool isView = false, Function? onViewTap}) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          // title: Container(width: screenWidth),
          alignment: Alignment.bottomCenter,
          backgroundColor: greyColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(20.w))),
          contentPadding: EdgeInsets.only(left: 20.w, right: 20.w, bottom: 20.h, top: 20.h),
          content: ClipPath(
            clipper: DolDurmaClipper(right: 40, holeRadius: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                optionView(
                    context: context,
                    isView: isView,
                    iconData: Icons.visibility_outlined,
                    txt: "View Photo",
                    onTap: () => onViewTap!()),
                SizedBox(height: isView ? 8.w : 0.0),
                optionView(
                    context: context,
                    isView: isView,
                    iconData: Icons.photo_camera_outlined,
                    txt: "Click Photo",
                    onTap: () => onCameraTap()),
                SizedBox(height: 8.w),
                optionView(
                    context: context,
                    isView: isView,
                    iconData: Icons.photo_outlined,
                    txt: "Upload Photo",
                    onTap: () => onGalleryTap()),
              ],
            ),
          ),
        );
      },
    );
  }

  static optionView({required BuildContext context, required bool isView, Function? onTap, required IconData iconData, required String txt}) {
    return isView ? InkWell(
      onTap: () {
        Navigator.pop(context);
        onTap!();
      },
      child: Padding(
        padding: EdgeInsets.all(8.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Icon(iconData, color: primaryColor1, size: AppFontStyleAndSize.title),
            SizedBox(width: 20.w),
            Text(txt, style: CommonMethods.setTextStyle(AppFontStyleAndSize.descriptionText, AppFontStyleAndSize.medium))
          ],
        ),
      ),
    ): Container();
  }

  static Future<String> getDynamicBaseUrl(String key) async {
    Map<String, dynamic>? jsonModeUrlData;
    Map<String, dynamic>? jsonPortionUrlData;
    String baseUrl = '';

    var data = await SessionManager.getStringData(SessionManager.DYNAMIC_SERVER_URL_JSON);

    if(data.isNotEmpty){
      var firstDecode = jsonDecode(data);

      // If firstDecode is still a String, decode again
      if (firstDecode is String) {
        firstDecode = jsonDecode(firstDecode);
      }
      jsonModeUrlData = firstDecode as Map<String, dynamic>;

      // Choose the correct key based on mode
      String modeKey = kDebugMode ? "kDebug" : (kProfileMode ? "kProfile" : "kReleases");
      jsonPortionUrlData = jsonModeUrlData[modeKey];
      LogHelper("jsonPortionUrlData $jsonPortionUrlData");

      if(key.isNotEmpty){
        baseUrl = jsonPortionUrlData![key];
        // portNo = ServerConfig.SERVER_URL + jsonPortionUrlData![key];
        // baseUrl = jsonPortionUrlData!.entries.where((e)=> e.key.contains(key)).first.value;
      }
    }

    if(baseUrl.isEmpty){
      baseUrl = ServerConfig.BASE_URL;
    }else {
      baseUrl = baseUrl.contains(ServerConfig.API) ? baseUrl : (baseUrl + ServerConfig.API);
      // portNo = "http://192.168.1.131:" + portNo;
    }
    return baseUrl;
  }

  static String formatName(String name) {
    List<String> parts = name.trim().split(' ');

    // Take first character of each part and make it uppercase
    String initials = parts
        .where((part) => part.isNotEmpty)
        .map((part) => part[0].toUpperCase())
        .join();

    LogHelper("Initials: $initials");
    return initials;
  }

  static String convertNumberIntoAmount(double amount) {
    final formatter = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '',
      decimalDigits: 2,
    );
    return formatter.format(amount).trim();
  }

  static timeAgoFormattedDate({required String dateStr}) {
       if (dateStr.isEmpty) return "";
      DateTime? date = DateTime.tryParse(dateStr);
      if (date == null) return "";

      Duration diff = DateTime.now().difference(date);

      if (diff.inSeconds < 60) return "${diff.inSeconds} seconds ago";
      if (diff.inMinutes < 60) return "${diff.inMinutes} minutes ago";
      if (diff.inHours < 24) return "${diff.inHours} hours ago";
      if (diff.inDays < 7) return "${diff.inDays} days ago";
      if (diff.inDays < 30) return "${(diff.inDays / 7).floor()} weeks ago";
      if (diff.inDays < 365) return "${(diff.inDays / 30).floor()} months ago";

      return "${(diff.inDays / 365).floor()} years ago";
    }

  static Future<bool> storagePermission() async {
    if (Platform.isAndroid) {
      final androidInfo = await DeviceInfoPlugin().androidInfo;
      var status = await Permission.storage.status;
      LogHelper("status ${status}");
      if (androidInfo.version.sdkInt <= 28) {
        // if (Platform.version.contains('8') || Platform.version.contains('9')) {
        if (status.isDenied || status.isLimited) {
          await Permission.storage.request();
          status = await Permission.storage.status;
        } else if (status.isPermanentlyDenied) {
          openAppSettings(); /// open settings if permanently denied
        }
      }

      if (androidInfo.version.sdkInt <= 28) {
        if (status.isGranted || status.isLimited) {
          return true;
        } else {
          return false;
        }
      } else {
        return true;
      }
    } else {
      return true;
    }
  }

  // static String amountFormat({required String amount}) {
  //   double value = double.tryParse(amount) ?? 0.0;
  //   return NumberFormat.currency(locale: 'en_IN', symbol: '₹').format(value);
  // }

}

Widget CustomDateSelectWidget({
  required String label,
  required TextEditingController controller,
  required void Function(DateTime? date) onTap,
  required BuildContext context,
  String errorText = '',
  bool isClickable = true,
}) {
  return GestureDetector(
    onTap: () async {
      if(!isClickable)return;
      DateTime? selectedDate = await pickDate(context);
      if(selectedDate != null) {
        controller.text = DateFormat("dd-MM-yyyy").format(selectedDate);
        onTap(selectedDate);
      }
    },
    child: CustomTextField(
      labelText: label,
      hintText: "Select $label",
      controller:controller,
      isEnable: false,
      errorText: errorText,
    ),
  );
}

pickDate(BuildContext context) async {
  final picked = await showDatePicker(
    context: context,
    initialDate: DateTime.now(),
    firstDate: DateTime(1950),
    lastDate: DateTime(2100),
  );
  if (picked != null) {
    return picked;
// controller.text = DateFormat("dd-MM-yyyy").format(picked);
  }
}
