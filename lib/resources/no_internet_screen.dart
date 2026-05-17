import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../utils/CommonMethods.dart';
import '../utils/connectivity_service.dart';
import '../values/AppFontStyleAndSize.dart';
import '../values/Color.dart';
import '../values/ConstantLabels.dart';
import '../values/ImageSrc.dart';
import 'CustomRaisedButton.dart';
import 'global_context.dart';

class NoInternetConnection extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return NoInternetConnectionPage();
  }
}

class NoInternetConnectionPage extends State<NoInternetConnection> {
  late ConnectivityService connectivityService;
  late StreamSubscription<bool> connectivitySub;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    connectivityService = ConnectivityService();

    connectivitySub = connectivityService.onInternetChanged.listen((hasInternet) {
      if (hasInternet && mounted) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          // Only pop if Navigator can pop
          if (Navigator.canPop(ContextService.navigatorContext)) {
            Navigator.pop(ContextService.navigatorContext, true);
          }
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: blackColor,
        padding: const EdgeInsets.all(35),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            SizedBox(
              height: 200,
              child: Image.asset(ImageSrc.ic_no_internet),
            ),
            Container(
              margin: const EdgeInsets.only(top: 20, bottom: 10),
              alignment: Alignment.center,
              child: Text(
                ConstantLabels.oh_no,
                style: CommonMethods.setTextStyle(
                  22.0,
                  AppFontStyleAndSize.bold,
                  color: whiteColor,
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(0, 10, 0, 50),
              child: Align(
                alignment: Alignment.center,
                child: Text(
                  ConstantLabels.no_internet,
                  style: CommonMethods.setTextStyle(
                      AppFontStyleAndSize.descriptionText,
                      AppFontStyleAndSize.regular,
                      color: whiteColor),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            CustomRaisedButton(
                width: 150,
                // gradient: LinearGradient(
                //     colors: isGradientEnabled
                //         ? [
                //       gradientStartingColors,
                //       gradientMiddleColors,
                //       gradientEndingColors
                //     ]
                //         : [primaryColor1, primaryColor1]),
                onPressed: () async {
                  bool hasInternet = await connectivityService.checkInternet(); // implement this method in your service
                  if (hasInternet && Navigator.canPop(context)) {
                    Navigator.pop(context, true);
                  }

                  // late ConnectivityService connectivityService = ConnectivityService();
                  //  connectivityService.onInternetChanged.listen((hasInternet) {
                  //      if (hasInternet && mounted) {
                  //        WidgetsBinding.instance.addPostFrameCallback((_) {
                  //          Navigator.pop(context, true);
                  //        });
                  //      }
                  //  });
                              },
                child:"Try Again"
            )
          ],
        ),
      ),
    );
  }
}
