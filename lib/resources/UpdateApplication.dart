import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import '../utils/CommonMethods.dart';
import '../utils/LogHelper.dart';
import '../values/AppFontStyleAndSize.dart';
import '../values/Color.dart';
import '../values/ImageSrc.dart';
import 'CustomRaisedButton.dart';


class UpdateApplication extends StatefulWidget {
  final String? msg, underMaintenance;

  const UpdateApplication({this.msg, this.underMaintenance = "0"});

  @override
  State<StatefulWidget> createState() {
    return UpdateApplicationPage();
  }
}

class UpdateApplicationPage extends State<UpdateApplication> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  String? appName, packageName, version, buildNumber;

  DateTime? currentBackPressTime;

  String url = "";

  double screenWidth = 0.0;
  double screenHeight = 0.0;

  @override
  void initState() {
    appDetails();
    super.initState();
  }

  Future<bool> onWillPop() {
    DateTime now = DateTime.now();
    if (currentBackPressTime == null ||
        now.difference(currentBackPressTime!) > const Duration(seconds: 2)) {
      currentBackPressTime = now;
      // CommonMethods.showError(context, ConstantLabels.double_back_exit_msg);
      return Future.value(false);
    } else {
      SystemNavigator.pop();
    }
    return Future.value(true);
  }

  @override
  Widget build(BuildContext context) {
    screenWidth = MediaQuery.of(context).size.width;
    screenHeight = MediaQuery.of(context).size.height;
    return WillPopScope(
      // ignore: missing_return
      onWillPop: () {
        return onWillPop();
      },
      child: Scaffold(
        key: _scaffoldKey,
        body: Container(
          padding: const EdgeInsets.all(35),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Container(
                width: screenWidth / 2,
                child: Image.asset(ImageSrc.ic_app_logo),
              ),
              Container(
                margin:const EdgeInsets.fromLTRB(0, 30, 0, 0),
                alignment: Alignment.center,
                child: Text(
                  widget.underMaintenance == "0"
                      ? "New Update Available"
                      : "App Under Maintenance",
                  style: CommonMethods.setTextStyle(
                    22.0,
                    AppFontStyleAndSize.bold,
                    color: primaryColor1,
                  ),
                ),
              ),
              Container(
                margin:const EdgeInsets.fromLTRB(0, 50, 0, 50),
                child: Align(
                  alignment: Alignment.center,
                  child: Text(
                    widget.underMaintenance == "0"
                        ? widget.msg != null
                            ? widget.msg!
                            : "New version available.\nUpdate now for get benefits of new features & batter experience!"
                        : "Application is under maintenance for some time.\nWe will get back to you soon\nwith more exiting offers for you\n\nKeep in touch.",
                    style: CommonMethods.setTextStyle(
                        AppFontStyleAndSize.descriptionText,
                        AppFontStyleAndSize.medium),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            CustomRaisedButton(
              onPressed: (){
                setState(() {
                  goToUpdate();
                  // widget.underMaintenance == "0" ? goToUpdate() :
                  // SystemNavigator.pop(); //Navigator.pop(context);
                });
              },
              child: widget.underMaintenance == "0" ? "Update" : "OK",)
            // Container(
            //   height: 100,
            //       width: 150,
            //       alignment: Alignment.center,
            //       decoration: BoxDecoration(
            //       gradient: LinearGradient(
            //           colors: isGradientEnabled
            //               ? [gradientStartingColors, gradientMiddleColors, gradientEndingColors]
            //               : [primaryColor1, primaryColor1]),
            //   ),
            //       child: Text(
            //         widget.underMaintenance == "0" ? "Update" : "OK",
            //         style: CommonMethods.setTextStyle(
            //             AppFontStyleAndSize.subTitle, AppFontStyleAndSize.bold,
            //             color: whiteColor),
            //       ))
            ],
          ),
        ),
      ),
    );
  }

  void goToUpdate() async {
    if(Platform.isAndroid) {
      if(url.isEmpty) {
        url = 'https://play.google.com/store/apps/details?id=$packageName';
      }
    } else if (Platform.isIOS) {
      if(url.isEmpty) {
        url = 'https://apps.apple.com/us/app/clozzet/id1234567890';
      }
    }

    LogHelper("url $url");
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  appDetails() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    appName = packageInfo.appName;
    packageName = packageInfo.packageName;
    version = packageInfo.version;
    buildNumber = packageInfo.buildNumber;

    setState(() {
      LogHelper("appName : $appName");
      LogHelper("packageName : $packageName");
      LogHelper("version : $version");
      LogHelper("buildNumber : $buildNumber");
    });

  }
}
