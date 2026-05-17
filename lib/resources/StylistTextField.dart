import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart';

import '../utils/CommonMethods.dart';
import '../values/AppFontStyleAndSize.dart';
import '../values/Color.dart';


typedef onChangeCallBack = void Function(String);
typedef onTapCallBack = void Function(String);

// ignore: must_be_immutable
class StylistTextField extends StatefulWidget {
  TextEditingController? controller;
  String labelText;
  String hintText;
  String errorText = '';
  bool obscureText = false;
  bool isShowSelection;
  int? length;
  int minLines;
  int maxLines;
  bool isEnable;
  bool isShowBorder;
  TextInputAction textInputAction;
  TextInputType textInputType;
  final onChangeCallBack? onChange;
  final onTapCallBack? onTap;
  TextCapitalization textCapitalization;

  StylistTextField(
      {Key? key,
        required this.controller,
        required this.labelText,
        required this.hintText,
        this.errorText = '',
        this.length,
        this.textCapitalization = TextCapitalization.none,
        this.minLines = 1,
        this.maxLines = 1,
        this.isEnable = true,
        this.isShowBorder = false,
        this.obscureText = false,
        this.isShowSelection = false,
        this.textInputAction = TextInputAction.next,
        this.textInputType = TextInputType.text,
        this.onChange,
        this.onTap})
      : super(key: key);

  @override
  _StylistTextFieldState createState() {
    return _StylistTextFieldState();
  }
}

class _StylistTextFieldState extends State<StylistTextField> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 12.0),
          child: Text(
            widget.labelText,
            style: CommonMethods.setTextStyle(
                AppFontStyleAndSize.smallText, AppFontStyleAndSize.medium,
                color: blackColor),
          ),
        ),
        const SizedBox(
          height: 4,
        ),
        Stack(
          alignment: Alignment.centerRight,
          children: [
            Container(
              // height: 40,
            /*  decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  color: primaryColor,
                  border: Border.all(
                      color: primaryColor1,
                      width: widget.isShowBorder ? 1 : 0)
              ),*/
              child: Padding(
                padding: EdgeInsets.only(
                    top: widget.maxLines > 1 ? 8.0 : 0.0,
                    bottom: widget.maxLines > 1 ? 8.0 : 0.0),
                child: TextField(
                  onChanged: (text) {
                    setState(() {
                      widget.onChange!(text);
                    });
                  },
                  onTap: () {
                    setState(() {
                      // widget.onTap(widget.controller.text);
                    });
                  },
                  enabled: widget.isEnable,
                  textCapitalization: widget.textCapitalization,
                  readOnly: false,
                  maxLength: widget.length,
                  keyboardType: widget.textInputType,
                  controller: widget.controller,
                  textInputAction: widget.textInputAction,
                  cursorColor: blackColor,
                  autocorrect: true,
                  autofocus: false,
                  obscureText: widget.obscureText,
                  maxLines: widget.maxLines,
                  minLines: widget.minLines,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.transparent,
                    hintText: widget.hintText,
                    contentPadding: const EdgeInsets.only(
                      left: 12.0,
                      right: 40.0,
                    ),
                   /* border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(32)),
                      borderSide: BorderSide.none,
                    ),*/
                    counterText: '',
                    hintStyle: CommonMethods.setTextStyle(
                      AppFontStyleAndSize.descriptionText,
                      AppFontStyleAndSize.regular,
                      color: greyColor,
                    ),
                  ),
                  style: CommonMethods.setTextStyle(
                      AppFontStyleAndSize.descriptionText,
                      AppFontStyleAndSize.medium),
                ),
              ),
            ),
            Visibility(
              visible: widget.isShowSelection,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Transform.rotate(
                  angle: 90 * math.pi / 180,
                  child: const Icon(
                    Icons.navigate_next,
                    size: 24.0,
                  ),
                ),
              ),
            )
          ],
        ),
        widget.errorText != ''
            ? Padding(
          padding: const EdgeInsets.only(left: 12.0, top: 4),
          child: Text(
            widget.errorText,
            style: CommonMethods.setTextStyle(
                10.0, AppFontStyleAndSize.medium,
                color: Colors.red),
          ),
        )
            : Container(),
      ],
    );
  }
}
