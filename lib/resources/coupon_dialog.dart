import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


import '../utils/CommonMethods.dart';
import '../values/AppFontStyleAndSize.dart';
import '../values/Color.dart';
import 'CustomRaisedButton.dart';

class CouponClipper extends CustomClipper<Path> {
  BuildContext context;
  CouponClipper(this.context);

  @override
  Path getClip(Size size) {
    final path = Path();

    // Position cutout exactly at 1/3 of the height
    final cutoutY = MediaQuery.of(context).size.width > 500 ?  size.height / 2.75 : size.height / 3;  // Changed to exact 1/3

    // Start from top-left corner
    path.moveTo(0, 20);

    // Top-left corner radius
    path.quadraticBezierTo(0, 0, 20, 0);

    // Top line to right corner
    path.lineTo(size.width - 20, 0);

    // Top-right corner radius
    path.quadraticBezierTo(size.width, 0, size.width, 20);

    // Right line to first cutout
    path.lineTo(size.width, cutoutY - 15.w);

    // Right cutout (half circle)
    path.arcToPoint(
        Offset(size.width, cutoutY + 15.w),
        radius: Radius.circular(15.w),
        clockwise: false
    );

    // Right line to bottom corner
    path.lineTo(size.width, size.height - 20);

    // Bottom-right corner radius
    path.quadraticBezierTo(size.width, size.height, size.width - 20, size.height);

    // Bottom line to left corner
    path.lineTo(20, size.height);

    // Bottom-left corner radius
    path.quadraticBezierTo(0, size.height, 0, size.height - 20);

    // Left line to cutout
    path.lineTo(0, cutoutY + 15.w);

    // Left cutout (half circle)
    path.arcToPoint(
        Offset(0, cutoutY - 15.w),
        radius: Radius.circular(15.w),
        clockwise: false
    );

    // Close the path
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class CouponDialog extends StatelessWidget {
  final String discountText;
  final String couponCode;
  final List<String> terms;
  final VoidCallback onClose;

  const CouponDialog({
    Key? key,
    required this.discountText,
    required this.couponCode,
    required this.terms,
    required this.onClose,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: ClipPath(
        clipper: CouponClipper(context),
        child: Container(
          color: primaryColor1,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Discount Text
              Padding(
                padding: EdgeInsets.only(top: 24.h),
                child: _textWidget(txt: discountText, fontSize: AppFontStyleAndSize.title, fontWeight: AppFontStyleAndSize.bold)
              ),

              // Coupon Code Section
              Padding(
                padding: EdgeInsets.symmetric(vertical: 16.h),
                child: Column(
                  children: [
                    _textWidget(txt: "Coupon Code", fontWeight: AppFontStyleAndSize.medium),
                    SizedBox(height: 8.h),
                    _textWidget(txt: couponCode, fontWeight: AppFontStyleAndSize.semiBold),
                  ],
                ),
              ),

              // Dotted Line
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: CustomPaint(
                  painter: DottedLinePainter(),
                  size: Size(double.infinity, 1),
                ),
              ),

              // Terms & Conditions
              Padding(
                padding: EdgeInsets.only(top: 16.h),
                child:
                _textWidget(txt: "Terms & Conditions Apply" ,fontWeight: AppFontStyleAndSize.semiBold),
              ),

              // Terms List
              Container(
                alignment: Alignment.centerLeft,
                padding: EdgeInsets.only(left: 16.w, top: 16.h, right: 16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: terms.map((term) => Container(
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Text('• ', style: TextStyle(color: Colors.white, fontSize: 16.sp)),
                        Container(
                            margin: EdgeInsets.all(7.w),
                            child: Icon(Icons.circle, size: 5.sp, color: Colors.white,)),
                        Expanded(
                          child: _textWidget(txt: term, fontSize: AppFontStyleAndSize.smallText ,fontWeight: AppFontStyleAndSize.medium),
                        ),
                      ],
                    ),
                  )).toList(),
                ),
              ),

              // Close Button
              Padding(
                padding: EdgeInsets.all(16.w),
                child: CustomRaisedButton(
                  onPressed: (){

                  },
                  child: "Close",
                  radius: 32.w,
                  textColor: blackColor,
                  colors: const [Colors.white, Colors.white],
                )
              ),
            ],
          ),
        ),
      ),
    );
  }

  _textWidget(
      {required txt,
        double? fontSize,
        FontWeight fontWeight = FontWeight.normal,
        Color color = whiteColor,
        TextAlign textAlign = TextAlign.start}) {
    fontSize ??= AppFontStyleAndSize.descriptionText;
    return Text(
      txt,
      textAlign: textAlign,
      style: CommonMethods.setTextStyle(fontSize, fontWeight, color: color),
    );
  }


}

class DottedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 1.w
      ..strokeCap = StrokeCap.round;

    final dashWidth = 5.w;
    final dashSpace = 5.w;
    double startX = 0;

    while (startX < size.width) {
      canvas.drawLine(
        Offset(startX, 0),
        Offset(startX + dashWidth, 0),
        paint,
      );
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}