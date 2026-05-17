
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../values/AppFontStyleAndSize.dart';
import '../values/ConstantLabels.dart';

class CommonText extends StatelessWidget {
  final String txt;
  final String fontFamily;
  double? fontSize;
  final FontWeight fontWeight;
  final Color color;
  final TextAlign textAlign;
  final int maxLines;
  final TextDecoration textDecoration;
  final TextOverflow? textOverflow;
  // final TextStyle? textStyle;

  CommonText({
    Key? key,
    required this.txt,
    this.fontFamily = ConstantLabels.Muli,
    this.fontSize,
    this.fontWeight = FontWeight.normal,
    this.color = Colors.black,
    this.textAlign = TextAlign.start,
    this.maxLines = 1,
    this.textDecoration = TextDecoration.none,
    this.textOverflow,
    // this.textStyle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    fontSize ??= AppFontStyleAndSize.descriptionText;  // Default size
    return Text(
      txt,
      maxLines: maxLines,
      overflow: textOverflow ?? TextOverflow.ellipsis,
      textAlign: textAlign,
      textScaler: TextScaler.noScaling, // Ensures fixed size text
      // style: CommonMethods.setTextStyle(fontSize!, fontWeight,color: color,decoration: textDecoration)
      style: TextStyle(fontSize:fontSize!,fontWeight: fontWeight,color: color,decoration: textDecoration,fontFamily: fontFamily)
    );
  }
}
