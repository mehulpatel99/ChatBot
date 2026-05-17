import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../utils/CommonMethods.dart';
import '../values/AppFontStyleAndSize.dart';
import '../values/Color.dart';


typedef onClickCallBack = void Function();

class CustomMenuItem extends StatefulWidget {
  final onClickCallBack? onClickCall;
  String? label = "";
  String? image = "";
  Color? color;
  IconData? icon;
  IconData? suffixIcon;
  bool? isIconBackground;
  bool? isSelected = false;
  bool? isSuffix = false;
  bool? isImageDynamic = false;
  bool? isIconAsString = false;

  CustomMenuItem({
    Key? key,
    required this.label,
    this.image,
    this.color,
    this.icon,
    required this.onClickCall,
    this.suffixIcon,
    this.isIconBackground = false,
    this.isSelected = false,
    this.isSuffix = false,
    this.isImageDynamic = false,
    this.isIconAsString = false,
  }) : super(key: key);

  @override
  _CustomMenuItemState createState() {
    label = this.label;
    return _CustomMenuItemState();
  }
}

class _CustomMenuItemState extends State<CustomMenuItem> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: const BorderRadius.only(
          topRight: Radius.circular(12.0),
          topLeft: Radius.circular(12.0),
          bottomLeft: Radius.circular(12.0),
          bottomRight: Radius.circular(12.0)),
      onTap: () => {widget.onClickCall!()},
      child: Container(
          width: MediaQuery.of(context).size.width,
          padding: EdgeInsets.only(
              left: 0.w, top: 10.h, right: 0.w, bottom: 10.h),
          decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                  topRight: Radius.circular(32.0),
                  bottomRight: Radius.circular(32.0)),
              color: widget.isSelected ?? false
                  ? primaryColor1.withOpacity(0.1)
                  : Colors.transparent),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                      margin: EdgeInsets.only(right: 10.w),
                      // decoration: BoxDecoration(borderRadius: BorderRadius.all(Radius.circular(32.0)),
                      // gradient: LinearGradient(colors: [primaryColor1, primaryColor2])),
                      child: widget.icon != null
                          ? Container(
                              margin: EdgeInsets.only(right: 10.w),
                              padding: EdgeInsets.all(7.w),
                              decoration: BoxDecoration(
                                  color: widget.isIconBackground!
                                      ? primaryColor1
                                      : Colors.transparent,
                                  shape: BoxShape.circle),
                              child: Icon(widget.icon,
                                size: 18.sp,
                                color: widget.color ?? primaryColor1,
                                // color: widget.isSelected ? primaryColor1 : greyColor
                              ))
                          :  widget.isIconAsString!
                          ? Container(
                              margin: EdgeInsets.only(right: 10.w),
                              padding: EdgeInsets.all(7.w),
                              height: 40.h,
                              width: 40.w,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                  color: widget.isIconBackground!
                                      ? primaryColor1
                                      : Colors.transparent,
                                  shape: BoxShape.circle),
                              child: Text(
                                widget.image!,
                                style: CommonMethods.setTextStyle(AppFontStyleAndSize.big, AppFontStyleAndSize.medium,
                                color: widget.color ?? primaryColor1,
                                // color: widget.isSelected ? primaryColor1 : greyColor
                              )))
                          : widget.image != null ? Card(
                              shape: const RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(100.0)),
                              ),
                              margin: EdgeInsets.only(right: 10.w),
                              child: Container(
                                  padding: EdgeInsets.all(
                                      widget.isImageDynamic! ? 2.w : 10.w),
                                  decoration: BoxDecoration(
                                      color: widget.isIconBackground!
                                          ? primaryColor1
                                          : Colors.transparent,
                                      shape: BoxShape.circle),
                                  child: widget.isImageDynamic!
                                      ? ClipRRect(
                                          borderRadius: const BorderRadius.all(
                                              Radius.circular(100.0)),
                                          child: CachedNetworkImage(
                                            imageUrl:
                                                // ServerConfigs.SERVER_URL
                                                "${widget.image}",
                                            fit: BoxFit.cover,
                                            width: 30.w,
                                            height: 30.h,
                                            progressIndicatorBuilder: (context,
                                                    url, downloadProgress) =>
                                                Center(
                                                    child:
                                                        CircularProgressIndicator(
                                                            value:
                                                                downloadProgress
                                                                    .progress)),
                                            errorWidget:
                                                (context, url, error) =>
                                                    const Icon(Icons.error),
                                          ),
                                        )
                                      : Image.asset(
                                          widget.image!,
                                          color: widget.color ?? primaryColor1,
                                          width: 20.w,
                                          height: 20.h,
                                        )),
                            ) : Container()),
                  Text(
                    widget.label!,
                    style: CommonMethods.setTextStyle(
                      AppFontStyleAndSize.subTitle,
                      AppFontStyleAndSize.medium,
                      color: widget.isSelected! ? primaryColor1 : blackColor,
                      // fontFamily: ConstantLabels.LibreFranklin
                    ),
                  ),
                ],
              ),
              Visibility(
                visible: widget.isSuffix!,
                child: Container(
                    alignment: Alignment.topRight,
                    // margin: EdgeInsets.only(right: 10),
                    padding: EdgeInsets.all(5.w),
                    child: Icon(widget.suffixIcon,
                        size: 18.sp,
                        color: widget.isSelected! ? primaryColor1 : Colors.grey)),
              ),
            ],
          )),
    );
  }
}
