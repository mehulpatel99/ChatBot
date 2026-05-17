import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../utils/CommonMethods.dart';
import '../utils/LogHelper.dart';
import '../values/AppFontStyleAndSize.dart';
import '../values/Color.dart';


typedef onTapCallBack = void Function(String);

// ignore: must_be_immutable
class CustomDropdown extends StatefulWidget {
  String? label;
  String? errorText = '';
  List<String>? arrValue = [];
  String? selectedValue = '';
  onTapCallBack? onTap;
  double? width, height;
  bool isBorder;
  Color? borderColor;
  Color? selectedTxtColor;
  Color? bgColor;
  double? borderRadius;
  bool? isExpanded;

  CustomDropdown(
      {Key? key,
        this.label = "",
        this.errorText = '',
        required this.arrValue,
        required this.selectedValue,
        required this.width,
        this.height,
        this.onTap,
        this.isBorder = true,
        this.borderColor = primaryColor1,
        this.selectedTxtColor = primaryColor1,
        this.bgColor = Colors.white,
        this.borderRadius,
        this.isExpanded = true,
      })
      : super(key: key);

  @override
  _CustomDropdownState createState() {
    return _CustomDropdownState();
  }
}

class _CustomDropdownState extends State<CustomDropdown> {

  @override
  Widget build(BuildContext context) {
    widget.borderRadius ??= 10.sp;
    widget.height ??= 45.h;
    return Column(
      children: <Widget>[
        Visibility(
          visible: widget.label!.isNotEmpty,
          child: Container(
            margin: EdgeInsets.only(left: 5.w, right: 12.w, top: 0.h, bottom: 4.h),
            alignment: Alignment.topLeft,
            child: Text(
              widget.label!,
              style: CommonMethods.setTextStyle(AppFontStyleAndSize.smallText, AppFontStyleAndSize.medium , color: primaryColor1),
              // fontFamily: ConstantLabels.LibreFranklin),
            ),
          ),
        ),
        // SizedBox(height: widget.label!.isNotEmpty ? 4.h : 0.h),
        // Card(
        //   shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(5.0))),
        //   elevation: 0.0,
        // color: primaryColor1.withOpacity(0.1),
        // shadowColor: primaryColor1,
        // margin: const EdgeInsets.all(0),
        // child:
        Container(
          width: MediaQuery.of(context).size.width,
          height: widget.height,
          alignment: Alignment.center,
          // color: primaryColor,
          decoration: BoxDecoration(
            // color: Color(0xFFF39D90).withOpacity(0.05),
              color: //widget.isBorder ?
              widget.bgColor, // : Colors.transparent,
              border: Border.all(width: widget.isBorder ? 1 : 0, color: widget.isBorder ? widget.borderColor! : Colors.transparent),
              borderRadius: BorderRadius.all(Radius.circular(widget.borderRadius!))),
          // margin: const EdgeInsets.all(1),
          child: Stack(
            alignment: Alignment.centerRight,
            children: [
              Container(
                /* decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25.0),
                gradient: LinearGradient(
                    colors: [yellowLightColor, orangeLightColor]),
              ),*/
                // width: 50.0,
                // height: 50.0,
                margin: EdgeInsets.only(right: 10.w),
                alignment: Alignment.centerRight,
                // child: Center(
                child: Transform.rotate(
                  angle: 90 * math.pi / 180,
                  child: Icon(
                    Icons.navigate_next_rounded,
                    size: 25.sp,
                    color: widget.selectedTxtColor,
                  ),
                ),
                // ),
              ),
              Container(
                width: widget.width,
                alignment: Alignment.centerLeft,
                // color: Colors.transparent,//primaryColor1.withOpacity(0.1),
                // width: MediaQuery.of(context).size.width - 48,
                padding: EdgeInsets.all(widget.isBorder ? 10.w : 0.w),
                child: DropdownButton<String>(
                  isExpanded: widget.isExpanded!,
                  // dropdownColor: whiteColor,
                  // dropdownColor: primaryColor1.withOpacity(0.1),
                  value: widget.selectedValue,
                  icon: const Icon(Icons.arrow_drop_down),
                  iconSize: 0.w,
                  elevation: 0,
                  isDense: true,
                  style: CommonMethods.setTextStyle(AppFontStyleAndSize.subTitle, AppFontStyleAndSize.regular,
                      color: whiteColor),
                  underline: Container(),
                  onChanged: (String? data) {
                    if (widget.arrValue![0] != data) {
                      LogHelper("selectedValue : $data");
                      if (widget.onTap != null) {
                        setState(() {
                          widget.onTap!(data!);
                          widget.selectedValue = data;
                          // isValidate();
                        });
                      }
                    }
                  },
                  items: widget.arrValue!.map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Container(
                        margin: EdgeInsets.only(bottom: widget.isBorder ? 0 : 0),
                        child: Text(
                          value, //.toUpperCase(),
                          maxLines: 3,
                          style: CommonMethods.setTextStyle(
                              AppFontStyleAndSize.descriptionText,
                              widget.arrValue![0] == value
                                  ? AppFontStyleAndSize.regular :
                              widget.selectedValue == value ?
                              AppFontStyleAndSize.medium
                                  : AppFontStyleAndSize.regular,
                              color: widget.arrValue![0] == value ? greyColor : widget.selectedValue == value ? widget.selectedTxtColor! : Colors.black),
                          // fontFamily: ConstantLabels.LibreFranklin),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
        widget.isBorder ? Container() :
        Divider(thickness: 0.5, color: widget.borderColor),
// ),
        widget.errorText != ''
            ? Container(
          padding: EdgeInsets.only(left: 20.w, top: 4.h),
          alignment: Alignment.centerLeft,
          child: Text(
            widget.errorText!,
            textAlign: TextAlign.start,
            style: CommonMethods.setTextStyle(AppFontStyleAndSize.tinyText, AppFontStyleAndSize.medium, color: Colors.red),
          ),
        )
            : Container(),
      ],
    );
  }
}
