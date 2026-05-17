import 'package:cached_network_image/cached_network_image.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../utils/CommonMethods.dart';
import '../utils/LogHelper.dart';
import '../values/AppFontStyleAndSize.dart';
import '../values/Color.dart';
import 'commonText.dart';
import 'global_context.dart';

typedef onTapCallBack = void Function(String);

class CustomSearchDropDown<T> extends StatefulWidget {
  String? label;
  String? errorText = '';
  List<T> arrValue = [];
  String? selectedValue = '';
  final onTapCallBack? onTap;
  void Function(T value)? onChanged;
  String Function(String text)? itemText;
  double? height;
  double? width;
  TextEditingController? controller;
  double? fontSize;
  double? bottomMargin;
  bool? isInsideLabel;
  bool? isReturnString;
  bool? showImage;
  bool? isVisible;
  bool? isRegularBorder;
  EdgeInsets? contentPadding;
  Color fillColor;
  Color? borderColor;
  bool? isEnable;
  bool isRequired;
  double? borderRadius;
  bool isSort;

  CustomSearchDropDown(
      {this.label,
        this.errorText,
        required this.arrValue,
        this.selectedValue,
        this.onTap,
        this.onChanged,
        this.itemText,
        this.height,
        this.width,
        this.controller,
        this.fontSize,
        this.bottomMargin,
        this.isInsideLabel = false,
        this.isReturnString = false,
        this.showImage = false,
        this.isVisible = true,
        this.isRegularBorder = true,
        this.contentPadding,
        this.fillColor = Colors.transparent,
        this.borderColor,
        this.isEnable = false,
        this.isRequired = false,
        this.borderRadius,
        this.isSort = false,
      });

  @override
  _CustomSearchDropDownState<T> createState() {
    return _CustomSearchDropDownState();
  }
}

class _CustomSearchDropDownState<T> extends State<CustomSearchDropDown> {

  double screenWidth = 0;

  @override
  Widget build(BuildContext context) {
    screenWidth = MediaQuery.of(context).size.width;
    widget.fontSize ??= AppFontStyleAndSize.descriptionText;
    if(widget.isSort){
      widget.arrValue.sort((a, b) => a.toString().compareTo(b));
    }
    return IgnorePointer(
      ignoring: widget.isEnable!,
      child: Container(
        margin: EdgeInsets.only(bottom: widget.bottomMargin ?? 10.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            (widget.isInsideLabel! || widget.label == null) ? Container() : Container(
              margin: EdgeInsets.only(bottom: 5.w,left: 0.w),
              child: RichText(
                text: TextSpan(
                  text: "  ${widget.label ?? ''}",
                  style: CommonMethods.setTextStyle(
                       AppFontStyleAndSize.smallText,
                       AppFontStyleAndSize.medium,
                    ),
                  children: <TextSpan>[
                    TextSpan(
                      text: widget.isRequired ? '*' : "",
                      style: CommonMethods.setTextStyle(
                        AppFontStyleAndSize.descriptionText,
                        AppFontStyleAndSize.medium,
                        color: Colors.red
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // (widget.isInsideLabel! || widget.label == null) ? Container() : Container(
            //   margin: EdgeInsets.only(bottom: 5.w,left: 0.w),
            //   child: CommonText(
            //     txt: "  ${widget.label ?? ''}",
            //     fontSize: AppFontStyleAndSize.smallText,
            //     fontWeight: AppFontStyleAndSize.medium,
            //   ),
            // ),
            widget.isRegularBorder! ? Container(
              height: widget.height ?? 37.h,
              alignment: Alignment.centerLeft,
              // margin: EdgeInsets.only(bottom: widget.bottomMargin ?? 10.h),
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(widget.borderRadius ?? 10.r),
                border: Border.all(color: widget.borderColor ?? Colors.black12, width: 1.sp),
                color: widget.fillColor,
              ),
              // margin: const EdgeInsets.only(top: 10, bottom: 10),
              // padding: const EdgeInsets.only(top: 5),
              child: searchDropDown(label: widget.label, setState: setState, listItem: widget.arrValue),
              // decoration: const BoxDecoration(color: Colors.blue, borderRadius: BorderRadius.all(Radius.circular(10))),
              // decoration: const BoxDecoration(color: popUpColor, borderRadius: BorderRadius.all(Radius.circular(10))),
            ) : Container(
                height: 35.h,
                child: searchDropDown(label: widget.label, setState: setState, listItem: widget.arrValue)),

            widget.errorText != null && widget.errorText!.isNotEmpty ? Container(
              margin: EdgeInsets.only(top: 4.w,left: 8.w),
              child: CommonText(
                txt: "  ${widget.errorText ?? ''}",
                fontSize: AppFontStyleAndSize.tinyText,
                // fontWeight: AppFontStyleAndSize.medium,
                color: Colors.red,
              ),
            ) : Container(),
          ],
        ),
      ),
    );
  }

  searchDropDown({String? label, setState, required List<dynamic> listItem}) {
    // return Container(
    //   alignment: Alignment.centerLeft,
    //   child: DropdownSearch<dynamic>(
    //     // asyncItems: (String? filter) => Future.value(listItem),
    //     items: listItem,
    //     popupProps: PopupPropsMultiSelection.modalBottomSheet(
    //       showSelectedItems: true,
    //       showSearchBox: true,
    //       constraints: BoxConstraints(
    //         maxHeight: MediaQuery.of(ContextService.navigatorContext).viewInsets.bottom > 0 ? MediaQuery.of(context).size.height : MediaQuery.of(context).size.height / 1.5,
    //       ),
    //       searchFieldProps: TextFieldProps(
    //         // autofillHints: [label!],
    //           decoration: InputDecoration(
    //             filled: true,
    //             fillColor: primaryColor1.withOpacity(0.1),
    //             contentPadding: EdgeInsets.only(left: 15.w, right: 15.w, top: 0.h, bottom: 0.h),
    //             border: OutlineInputBorder(
    //               borderRadius: BorderRadius.all(Radius.circular(32.r)),
    //               // borderSide: BorderSide.none,
    //             ),
    //             suffixIcon: Icon(Icons.search, size: 22.sp),
    //             hintText: "Search ${(label ?? "").replaceAll("Select ", "")}",
    //             // hintStyle: CommonMethods.setTextStyle(AppFontStyleAndSize.tinyText, AppFontStyleAndSize.regular, color: greyColor)
    //           )),
    //       // http://192.168.1.176:94/CountryFlag/IndiaFlag.png
    //       itemBuilder: (context, item, isSelected) {
    //         return Container(
    //           margin: EdgeInsets.symmetric(vertical: 8.h, horizontal: 20.w),
    //           // decoration: !isSelected
    //           //     ? null
    //           //     : BoxDecoration(
    //           //         // border: Border.all(color: Colors.red),
    //           //         borderRadius: BorderRadius.circular(5),
    //           //         color: widget.fillColor,
    //           //       ),
    //           child: Row(
    //             children: [
    //               // widget.showImage! ? Container(
    //               //   margin: const EdgeInsets.only(right: 10),
    //               //   child: CachedNetworkImage(
    //               //     height: 20,
    //               //     width: 30,
    //               //     imageUrl: "${ServerConfigs.SERVER_URL}/${item.toImg()}",
    //               //     placeholder: (context, url) => const Center(child: CircularProgressIndicator()),
    //               //     errorWidget: (context, url, error) => const Icon(
    //               //       Icons.error,
    //               //       // size: 0,
    //               //     ),
    //               //     fit: BoxFit.cover,
    //               //   ),
    //               // ) : Container(height: 0,width: 0),
    //               Expanded(
    //                 child: Text(
    //                   item.toString(),
    //                   style: CommonMethods.setTextStyle(AppFontStyleAndSize.descriptionText, AppFontStyleAndSize.regular,
    //                       color: isSelected ? primaryColor1 : blackColor),
    //                 ),
    //               ),
    //             ],
    //           ),
    //           // dense: true,
    //           // ),
    //         );
    //       },
    //     ),
    //     selectedItem: widget.isVisible! ? widget.selectedValue : "",
    //     dropdownBuilder: (context, selectedItem) {
    //       return Container(
    //         // constraints: const BoxConstraints(minHeight: 35),
    //         padding: EdgeInsets.only(bottom: screenWidth > 600 ? 5 : 10),
    //         alignment: Alignment.centerLeft,
    //         child: Text(
    //           selectedItem?.toString() ?? '',
    //           overflow: TextOverflow.ellipsis, // show "..." if too long
    //           maxLines: 1, // keep in one line
    //           style: CommonMethods.setTextStyle(
    //             widget.fontSize ?? AppFontStyleAndSize.descriptionText,
    //             AppFontStyleAndSize.medium,
    //             color: widget.isVisible! ? Colors.black87 : Colors.transparent,
    //           ),
    //         ),
    //       );
    //     },
    //
    //     // double.parse(widget.fontSize.toString()),
    //     compareFn: (item, sItem) => item == sItem,
    //     onChanged: (value) {
    //       if (widget.isReturnString!) {
    //         LogHelper("value -> ${value.toString()}");
    //         widget.onTap!(value.toString());
    //       } else {
    //         LogHelper("value -> ${value.toId()}");
    //         widget.onTap!(value.toId());
    //       }
    //     },
    //     // compareFn: (item, sItem) => item.whomToMeet == sItem.whomToMeet,
    //     dropdownDecoratorProps: DropDownDecoratorProps(
    //       dropdownSearchDecoration: InputDecoration(
    //         contentPadding: widget.contentPadding ?? EdgeInsets.only(left: 10.w, right: 10.w, top: widget.height == null ? 0 : 5.h, bottom: 0.h),
    //         focusColor: Colors.transparent,
    //         labelText: widget.isInsideLabel! ? label : null,
    //         hintText: label,
    //         // icon: Icon(Icons.place_outlined),
    //         iconColor: widget.isVisible! ? Colors.black87 : Colors.transparent,
    //         suffixIconColor: widget.isVisible! ? Colors.black87 : Colors.transparent,
    //         labelStyle: CommonMethods.setTextStyle(AppFontStyleAndSize.descriptionText, AppFontStyleAndSize.medium,
    //             color: widget.isVisible! ? Colors.black87 : Colors.transparent),
    //         hintStyle: CommonMethods.setTextStyle(AppFontStyleAndSize.descriptionText, AppFontStyleAndSize.regular),
    //         filled: true,
    //         fillColor: Colors.transparent,
    //         border: InputBorder.none,
    //
    //         // ✅ Change dropdown icon here
    //         // suffixIcon: Icon(
    //         //   Icons.keyboard_arrow_down,  // Your custom icon
    //         //   color: primaryColor1,       // Custom color
    //         //   size: 24.sp,                // Custom size
    //         // )
    //
    //       ),
    //       baseStyle: CommonMethods.setTextStyle(AppFontStyleAndSize.descriptionText, AppFontStyleAndSize.medium,
    //           color: widget.isVisible! ? Colors.black87 : Colors.transparent),
    //       textAlignVertical: TextAlignVertical.center,
    //       textAlign: TextAlign.start
    //       // TextStyle(color: widget.isVisible! ? Colors.black : Colors.transparent,
    //       // ),
    //     ),
    //   ),
    // );
  }
}
