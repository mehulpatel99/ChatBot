import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../utils/CommonMethods.dart';
import '../values/AppFontStyleAndSize.dart';
import '../values/Color.dart';
import '../values/ImageSrc.dart';


typedef onClickCallBack = void Function();

class CustomSettingItem extends StatefulWidget {
  final onClickCallBack onClickCall;
  String? label = "", image = "";
  FontWeight? fontStyle = AppFontStyleAndSize.bold;
  Color? color;
  IconData? icon;
  IconData? suffixIcon;

  CustomSettingItem(
      {Key? key,
      required this.label,
      required this.onClickCall,
      this.fontStyle,
      this.image = "",
      this.color,
      this.icon,
      this.suffixIcon,
      })
      : super(key: key);

  @override
  _CustomSettingItemState createState() {
    label = this.label;
    return _CustomSettingItemState();
  }
}

class _CustomSettingItemState extends State<CustomSettingItem> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => widget.onClickCall(),
      child: Container(
          //width: MediaQuery.of(context).size.width,
          padding: widget.image!.isEmpty
              ? const EdgeInsets.only(top: 16.0, bottom: 16.0, left: 16.0, right: 10.0)
              : const EdgeInsets.only(top: 6.0, bottom: 6.0, left: 10.0, right: 10.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Visibility(
                visible: widget.image!.isNotEmpty,
                child: Container(
                  width: 50,
                  height: 50,
                  padding: const EdgeInsets.all(7),
                  margin: const EdgeInsets.only(right: 16.0),
                  decoration: BoxDecoration(borderRadius: const BorderRadius.all(Radius.circular(32.0)),
                      color: widget.color ?? Colors.transparent),
                  child: CachedNetworkImage(
                    imageUrl: widget.image ?? ImageSrc.ic_launcher,
                    fit: BoxFit.cover,
                    width: 40,
                    height: 40,
                    progressIndicatorBuilder:
                        (context, url, downloadProgress) => Center(
                            child: CircularProgressIndicator(
                                value: downloadProgress.progress)),
                    errorWidget: (context, url, error) => const Icon(Icons.error),
                  ),
                ),
              ),
              Visibility(
                visible: widget.icon != null,
                child: Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(borderRadius: const BorderRadius.all(Radius.circular(32.0)),
                      color: widget.color ?? Colors.transparent,
                  // gradient: LinearGradient(colors: [primaryColor1, primaryColor2])
                  ),
                margin: const EdgeInsets.only(right: 16.0),
                  child: Icon(
                    widget.icon,
                    size: 24.0,
                    color: blackColor.withOpacity(0.5),
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  widget.label!,
                  style: CommonMethods.setTextStyle(
                      AppFontStyleAndSize.subTitle, widget.fontStyle!),
                ),
              ),
              Visibility(
                visible: widget.suffixIcon != null,
                child: const Icon(
                  /*widget.icon != null ? widget.icon :*/ Icons.navigate_next,
                  size: 24.0,
                  color: blackColor,
                ),
              )
            ],
          )),
    );
  }
}
