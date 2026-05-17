import 'dart:ui';

import 'package:flutter/material.dart';

import '../utils/CommonMethods.dart';
import '../values/AppFontStyleAndSize.dart';
import '../values/Color.dart';
import '../values/ConstantLabels.dart';



typedef onChangeCallBack = void Function(String);
typedef onTapCallBack = void Function(String);
typedef onEditingComplete = void Function(bool);

class CustomTextFieldWithError extends StatefulWidget {
  TextEditingController? controller;
  String? labelText;
  String? hintText;
  bool? obscureText;
  int? length;
  TextInputAction? textInputAction;
  TextInputType? textInputType;
  onChangeCallBack? onChange;
  onTapCallBack? onTap;
  onEditingComplete? onEditing;
  bool? isValidate;
  String? validationType;
  String? validationMessage;
  bool? isShowError;

  CustomTextFieldWithError(
      {Key? key,
      required this.controller,
      required this.labelText,
      required this.hintText,
      this.obscureText = false,
      this.length,
      this.textInputAction = TextInputAction.next,
      this.textInputType = TextInputType.text,
      this.onChange,
      this.onTap,
      this.onEditing,
      this.isValidate = true,
      @required this.validationType,
      this.validationMessage = '',
      @required this.isShowError})
      : super(key: key);

  @override
  _CustomTextFieldWithErrorState createState() {
    return _CustomTextFieldWithErrorState();
  }
}

class _CustomTextFieldWithErrorState extends State<CustomTextFieldWithError> {
  String emptyValidationMessage = '';

  FocusNode? _focusNode;

  @override
  void initState() {
    emptyValidationMessage = widget.validationMessage!;
    _focusNode = FocusNode();
    _focusNode!.addListener(_onOnFocusNodeEvent);
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    _focusNode!.dispose();
  }

  _onOnFocusNodeEvent() {
    if (!_focusNode!.hasFocus) {
      checkValidation(widget.validationType!, widget.controller!.text);
    }
  }

  void checkValidation(String validationType, String textInput) {
    if (validationType == ConstantLabels.validate_type_email) {
      emailValidation(textInput);
    } else if (validationType == ConstantLabels.validate_type_mobile) {
      mobileValidation(textInput);
    } else {
      emptyValidation(textInput);
    }

    widget.onEditing!(widget.isShowError!);
  }

  void emptyValidation(String textInput) {
    setState(() {
      widget.isShowError = textInput.isEmpty ? true : false;
      // widget.onEditing(widget.isShowError);
    });
  }

  void emailValidation(String textInput) {
    setState(() {
      if (textInput.isEmpty) {
        emptyValidationMessage = widget.validationMessage!;
        widget.isShowError = true;
      } else {
        if (isValidEmail(textInput)) {
          widget.isShowError = false;
        } else {
          emptyValidationMessage = 'Please enter valid email id';
          widget.isShowError = true;
        }
      }
    });
  }

  bool isValidEmail(String textInput) {
    Pattern pattern =
        r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';
    RegExp regex = RegExp(pattern.toString());
    return !regex.hasMatch(textInput) ? false : true;
  }

  void mobileValidation(String textInput) {
    setState(() {
      if (textInput.isEmpty) {
        emptyValidationMessage = widget.validationMessage!;
        widget.isShowError = true;
      } else {
        if (isValidMobile(textInput)) {
          widget.isShowError = false;
        } else {
          emptyValidationMessage = 'Please enter valid mobile no';
          widget.isShowError = true;
        }
      }
    });
  }

  bool isValidMobile(String textInput) {
    return textInput.length == 10 ? true : false;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 24.0),
          child: Text(
            widget.labelText!,
            style: CommonMethods.setTextStyle(
                AppFontStyleAndSize.descriptionText,
                AppFontStyleAndSize.medium,
                color: blackColor),
          ),
        ),
        const SizedBox(
          height: 4,
        ),
        TextField(
          onChanged: (text) {
            // checkValidation(widget.validationType, text);
          },
          onEditingComplete: () {
            checkValidation(widget.validationType!, widget.controller!.text);
          },
          focusNode: _focusNode,
          readOnly: false,
          maxLength: widget.length,
          keyboardType: widget.textInputType,
          controller: widget.controller,
          textInputAction: widget.textInputAction,
          cursorColor: blackColor,
          autocorrect: true,
          autofocus: false,
          obscureText: widget.obscureText!,
          maxLines: 1,
          minLines: 1,
          decoration: InputDecoration(
              filled: true,
              fillColor: primaryColor,
              hintText: widget.hintText,
              contentPadding: const EdgeInsets.only(
                  left: 24.0, right: 24.0, top: 12.0, bottom: 12.0),
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(32)),
                borderSide: BorderSide.none,
              ),
              counterText: '',
              hintStyle: CommonMethods.setTextStyle(
                  AppFontStyleAndSize.subTitle, AppFontStyleAndSize.regular,
                  color: greyColor)),
          style: CommonMethods.setTextStyle(
              AppFontStyleAndSize.subTitle, AppFontStyleAndSize.medium),
        ),
        const SizedBox(
          height: 4,
        ),
        Visibility(
          visible: (widget.isValidate! && widget.isShowError!),
          child: Padding(
            padding: const EdgeInsets.only(left: 24.0),
            child: Text(
              emptyValidationMessage,
              style: CommonMethods.setTextStyle(
                  AppFontStyleAndSize.descriptionText,
                  AppFontStyleAndSize.regular,
                  color: Colors.red),
            ),
          ),
        )
      ],
    );
  }
}
