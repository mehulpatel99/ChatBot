import 'package:flutter/material.dart';


import '../utils/CommonMethods.dart';
import '../values/AppFontStyleAndSize.dart';
import '../values/ImageSrc.dart';

typedef onBackCallBack = void Function();

class CustomTitleBar extends StatefulWidget {
  final onBackCallBack? onBackButton;
  String? title;
  Color? color;

  CustomTitleBar({Key? key, @required this.title, @required this.onBackButton, this.color})
      : super(key: key);

  @override
  _CustomTitleBarState createState() {
    title = this.title;
    return _CustomTitleBarState();
  }
}

class _CustomTitleBarState extends State<CustomTitleBar> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: widget.color,
      margin: const EdgeInsets.only(top: 20.0, left: 8.0),
      width: MediaQuery.of(context).size.width,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: <Widget>[
          InkWell(
              borderRadius: const BorderRadius.all(Radius.circular(20.0)),
              onTap: () {
                Navigator.of(context).pop();
              },
              child: Container(
                padding: const EdgeInsets.all(8.0),
                child: Image.asset(
                  ImageSrc.ic_back,
                  width: 24,
                  height: 24,
                ),
              )),
          const SizedBox(width: 10.0),
          Flexible(
            child: RichText(
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              text: TextSpan(
                  style: CommonMethods.setTextStyle(
                    AppFontStyleAndSize.subTitle,
                    AppFontStyleAndSize.bold,
                  ),
                  text: widget.title),
            ),
          ),
        ],
      ),
    );
  }
}
