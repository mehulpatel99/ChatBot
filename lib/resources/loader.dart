import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import '../values/Color.dart';


class Loader extends StatefulWidget {
  @override
  _LoaderState createState() => _LoaderState();
}

class _LoaderState extends State<Loader> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black12,
      body:Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        // child: ClipRRect(
          // borderRadius: BorderRadius.all(Radius.circular(32.0)),
          // child: Container(
            // padding: EdgeInsets.all(10.0),
          color: Colors.transparent,
             /* child: Image.asset(ImageSrc.ic_loader,
                  // fit: BoxFit.cover,
                  // width: 150, height: 150
              )),*/
          child: const SpinKitCircle(color: primaryColor1))
    );
  }
}
