import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../values/Color.dart';

class CommonBottomBtn extends StatelessWidget {
  Widget child;
  double? height;
   CommonBottomBtn({super.key,required this.child,this.height});

  @override
  Widget build(BuildContext context) {
    height ??= 65.h;
    return SafeArea(
      bottom: true,
      child: Container(
        decoration: const BoxDecoration(
            color: whiteColor, boxShadow: [BoxShadow(color: greyColor, blurRadius: 3, offset: Offset(0.0, -1))]),
        height: height,
        padding: EdgeInsets.only(left: 15.w, right: 15.w, top: 10.h, bottom: 10.h),
        child: child,
      ),
    );
  }
}
