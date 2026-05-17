import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../utils/CommonMethods.dart';
import '../values/AppFontStyleAndSize.dart';
import '../values/Color.dart';

typedef onChangeCallBack = void Function(String);
typedef onSubmitCallBack = void Function(String);
typedef onTapCallBack = void Function(String);

// ignore: must_be_immutable
class CustomTextField extends StatefulWidget {
  TextEditingController? controller;
  String? labelText;
  String? hintText;
  String? errorText = '';
  bool? suffix = false;
  Color? suffixColor = primaryColor1;
  Function? onSuffixTap;
  bool? obscureText = false;
  bool? isShowSelection;
  int? length;
  int? maxLines;
  bool? expands;
  bool? isEnable;
  bool? isShowBorder;
  TextInputAction? textInputAction;
  TextInputType? textInputType;
  final onChangeCallBack? onChange;
  final onSubmitCallBack? onSubmit;
  final onTapCallBack? onTap;
  TextCapitalization? textCapitalization;
  TextAlign? textAlign;
  double? padding;
  IconData? prefixIcon;
  Color? prefixColor;
  bool? prefix = false;
  TextStyle? labelTextStyle;
  IconData? suffixIcon;
  double? iconSize;
  Color? bgColor;
  double? height;
  double? topMargin;
  double? borderRadius;
  Color? borderColor;
  Color? cursorColor;
  Color? hintTxtColor;
  List<FilteringTextInputFormatter>? inputFormatters=[];
  FocusNode? focusNode;
  bool? autoFocus;
  bool isRequired;

  CustomTextField({
    Key? key,
    @required this.controller,
    @required this.labelText,
    @required this.hintText,
    this.textAlign = TextAlign.start,
    this.errorText = '',
    this.length,
    this.textCapitalization = TextCapitalization.none,
    this.maxLines = 1,
    this.padding,
    this.isEnable = true,
    this.expands = false,
    this.isShowBorder = true,
    this.suffix = false,
    this.suffixColor = primaryColor1,
    this.onSuffixTap,
    this.prefixIcon,
    this.prefixColor = primaryColor1,
    this.prefix = false,
    this.obscureText = false,
    this.isShowSelection = false,
    this.textInputAction = TextInputAction.next,
    this.textInputType = TextInputType.text,
    this.onChange,
    this.onSubmit,
    this.onTap,
    this.labelTextStyle,
    this.suffixIcon,
    this.bgColor = Colors.white, // textFieldBg,
    this.height,
    this.topMargin,
    this.borderRadius,
    this.borderColor = Colors.black12, // primaryColor1,
    this.hintTxtColor = blackColor,
    this.inputFormatters,
    this.cursorColor = primaryColor1,
    this.focusNode,
    this.autoFocus,
    this.iconSize,
    this.isRequired = false
  }) : super(key: key);

  @override
  _CustomTextFieldState createState() {
    return _CustomTextFieldState();
  }
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _obscure = false;

  double screenWidth = 0;

  void _toggle() {
    setState(() {
      _obscure = !_obscure;
    });
  }

  @override
  void initState() {
    _obscure = widget.obscureText!;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    screenWidth = MediaQuery.of(context).size.width;
    widget.height ??= screenWidth > 600 ? 55.h : 45.w;
    widget.padding ??= 12.w;
    widget.iconSize ??= 18.w;
    widget.borderRadius ??= 8.w;
    widget.topMargin ??= 10.h;
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Visibility(
          visible: widget.labelText!.isNotEmpty,
          child: Container(
            padding: EdgeInsets.only(left: 5.w,bottom: 5.h),
            margin: EdgeInsets.only(top: widget.topMargin!),
            width: screenWidth,
            child: RichText(
              text: TextSpan(
                text: widget.labelText,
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
                      color: Colors.red,
                    ),
                  ),
                ],
              ),
            ),
            // Text(
            //   widget.labelText!,maxLines: 1,
            //   overflow: TextOverflow.ellipsis,
            //   style: widget.labelTextStyle ?? CommonMethods.setTextStyle(
            //       AppFontStyleAndSize.smallText, AppFontStyleAndSize.medium),
            //   // color: primaryColor1),
            //   // fontFamily: ConstantLabels.LibreFranklin),
            // ),
          ),
        ),
        Stack(
          alignment: Alignment.centerRight,
          children: [
            Container(
              height: widget.height,
              alignment: Alignment.topLeft,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(widget.borderRadius!),
                  color: widget.bgColor!,  // primaryColor1.withOpacity(0.05),
                  border: Border.all(
                      color: widget.isShowBorder! ? widget.borderColor! : Colors.white, width: widget.isShowBorder! ? 1.w : 0)),
              child: Padding(
                padding: EdgeInsets.only(
                    top: widget.maxLines != null ? widget.maxLines! > 1 ? 8.h : 0.h : 0.h,
                    bottom: widget.maxLines != null ? widget.maxLines! > 1 ? 8.h : 0.h : 0.h),
                child: TextField(
                  toolbarOptions: const ToolbarOptions(
                      copy: true, paste: false, cut: true, selectAll: true
                    //by default all are disabled 'false'
                  ),
                  textAlign: widget.textAlign!,
                  onChanged: (text) {
                    // setState(() {

                    /*if(widget.textInputType == TextInputType.number) {
                        if(CommonMethods.isNumeric(text)) {
                          widget.onChange!(text);

                        }else{
                          CommonMethods.showError(context, "Please Add Number");
                          widget.onChange!("");
                        }
                      }else{*/

                    if (widget.onChange != null) {
                      widget.onChange!(text);
                    }
                    // }
                    // });
                  },
                  onTap: () {
                    // setState(() {
                    // widget.onTap(widget.controller.text);
                    // });
                  },
                  textInputAction: widget.textInputAction,
                  onSubmitted: (text) {
                    //anything you want to execute on textfield submitted
                    if (widget.onSubmit != null) {
                      widget.onSubmit!(text);
                    }
                  },
                  enabled: widget.isEnable,
                  textCapitalization: widget.textCapitalization!,
                  readOnly: false,
                  maxLength: widget.length,
                  keyboardType: widget.textInputType,
                  controller: widget.controller,
                  cursorColor: widget.cursorColor,
                  // cursorErrorColor: widget.cursorColor,
                  // cursorHeight: widget.height,
                  // textAlignVertical: TextAlignVertical(y: -0.3),
                  autocorrect: true,
                  autofocus: widget.autoFocus ?? false,
                  focusNode: widget.focusNode,
                  obscureText: _obscure,
                  maxLines: widget.maxLines,
                  expands: widget.expands!,
                  minLines: widget.maxLines,
                  decoration: InputDecoration(
                    // filled: true,
                    // fillColor: widget.bgColor!,
                      hintText: widget.hintText,
                      contentPadding: EdgeInsets.only(
                        left: widget.padding!,
                        right: widget.suffix! ? 40.w : 12.w,
                        top: screenWidth > 600 ? 5.h : 0
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(widget.borderRadius!)),
                        borderSide: BorderSide.none,
                      ),
                      counterText: '',
                      hintStyle: CommonMethods.setTextStyle(
                        AppFontStyleAndSize.descriptionText,
                        AppFontStyleAndSize.regular,
                        // fontFamily: ConstantLabels.LibreFranklin,
                        color: Colors.black38,
                      ),

                      suffixIconConstraints: BoxConstraints(
                          maxWidth: widget.suffix! ? 40.w : 40.w,
                          minWidth: widget.suffix! ? 40.w : 0.w),
                      suffixIcon: Visibility(
                        visible: widget.suffix!,
                        child: Container(
                          margin: EdgeInsets.only(top: screenWidth > 600 ? 5.h : 0),
                          alignment: Alignment.center,
                          child: InkWell(
                            onTap:(){
                              if(widget.onSuffixTap != null){
                                widget.onSuffixTap!();
                              }else{
                                _toggle();
                              }
                            },
                            child: Icon(widget.suffixIcon ?? (_obscure ? Icons.visibility_off : Icons.visibility),
                              // _obscure ? Icons.visibility_off : Icons.visibility,
                              size: widget.iconSize, // 15.0,
                              // color: const Color(0xff555555),
                              color: widget.suffixColor,
                            ),
                          ),
                        ),
                      ),

                      prefixIconConstraints: BoxConstraints(
                          maxWidth: widget.prefix! ? 40.w : 10.w,
                          minWidth: widget.prefix! ? 40.w : 10.w),
                      prefixIcon: Visibility(
                        visible: widget.prefix!,
                        // child: InkWell(
                        // onTap: _toggle,
                        child: Icon(
                          // _obscure ? Icons.visibility_off : Icons.visibility,
                          widget.prefixIcon,
                          size: widget.iconSize, // 15.0,
                          // color: const Color(0xff555555),
                          // color: primaryColor2,
                          color: widget.prefixColor,
                        ),
                        // ),
                      )
                    // ,prefixIcon: widget.prefixIcon != null?Icon(widget.prefixIcon):Icon(Icons.add,size: 0,)
                  ),
                  style: CommonMethods.setTextStyle(
                      AppFontStyleAndSize.descriptionText,
                      AppFontStyleAndSize.medium,color:widget.hintTxtColor!),
                  // fontFamily: ConstantLabels.LibreFranklin,),
                  inputFormatters: widget.inputFormatters ?? [FilteringTextInputFormatter.allow(RegExp("[0-9.@a-zA-Z \u0900-\u097F]"))],
                ),
              ),
            ),
            Visibility(
              visible: widget.isShowSelection!,
              child: Padding(
                padding: EdgeInsets.all(12.w),
                child: Transform.rotate(
                  angle: 90 * math.pi / 180,
                  child: Icon(
                    Icons.navigate_next,
                    size: 24.w,
                  ),
                ),
              ),
            )
          ],
        ),
        widget.errorText != ''
            ? Padding(
          padding: EdgeInsets.only(left: 12.w, top: 4.w),
          child: Text(
            widget.errorText!,
            style: CommonMethods.setTextStyle(
                AppFontStyleAndSize.tinyText, AppFontStyleAndSize.medium,
                color: Colors.red),
          ),
        )
            : Container(),
      ],
    );
  }
}
