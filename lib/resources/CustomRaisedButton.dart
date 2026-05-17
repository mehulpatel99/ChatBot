import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../utils/CommonMethods.dart';
import '../values/AppFontStyleAndSize.dart';
import '../values/Color.dart';
import 'commonText.dart';

class CustomRaisedButton extends StatelessWidget {
  // final Widget? child;

  // final IconData? icon;
  // final String? image;
  final String? child;
  // final Gradient? gradient;
  final List<Color>? colors;
  double? width, height;
  double? radius;
  final Function? onPressed;
  final Color? textColor;
  double? fontSize;
  double screenWidth = 0;

  CustomRaisedButton({
    Key? key,
    // this.icon,
    // this.image,
    required this.child,
    // this.gradient,
    this.colors = const [primaryColor1, primaryColor2],
    this.width, //= double.infinity,
    this.height,
    this.radius,
    this.onPressed,
    this.textColor = whiteColor,
    this.fontSize, // AppFontStyleAndSize.subTitle
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    screenWidth = MediaQuery.of(context).size.width;
    width ??= 150.w;
    height ??= screenWidth > 600 ? 36.h : 46.h;
    fontSize ??= AppFontStyleAndSize.descriptionText;
    radius ??= 10.r;
    return Container(
      width: width,
      height: height,
      alignment: Alignment.center,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(radius!)),
          // gradient: gradient,
          gradient: LinearGradient(colors: colors!),
          // gradient: const LinearGradient(colors: [primaryColor1, primaryColor1]),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26, // .grey[500]!,
              offset: Offset(0.0, 1.5),
              blurRadius: 1.5,
            ),
          ]
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
            borderRadius: BorderRadius.all(Radius.circular(radius!)),
            onTap: ()=> onPressed!(),
            child: Container(
              padding: const EdgeInsets.only(top: 0.0),
              alignment: Alignment.center,
              child:
              // CommonText(
              //     txt: child!,
              //     textStyle: CommonMethods.setTextStyle(
              //         fontSize!, AppFontStyleAndSize.semiBold,
              //         color: textColor!)),
              Text(child!,
                style: CommonMethods.setTextStyle(fontSize!, AppFontStyleAndSize.semiBold,
                color: textColor!),
              ),
              // child: child,
            )),
      ),
    );
  }
}
