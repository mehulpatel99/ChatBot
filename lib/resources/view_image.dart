import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../values/ConstantLabels.dart';

class ViewImage extends StatelessWidget {
  File? file;
  String? type, assetImage, urlImage;
  double? width, height, radius;
  Alignment? alignment;
  BoxFit? fit;

  ViewImage(
      {this.file,
        required this.type,
        this.assetImage,
        this.urlImage,
        this.width,
        this.height,
        this.alignment = Alignment.center,
        this.fit,
        this.radius});

  @override
  Widget build(BuildContext context) {

    width ??= 100.w;
    height ??= 100.h;
    radius ??= 0.w;
    return ClipRRect(
        borderRadius: BorderRadius.all(Radius.circular(radius!)),
        // child: Transform(
        //   alignment: Alignment.center,
        // child: CameraPreview(_cameraController),
        // transform: Matrix4.rotationY(mirror!),
        child: type == ConstantLabels.img_type_file
            ? Image.file(
          file!,
          width: width,
          height: height,
          alignment: alignment!,
          fit: fit,
          // ),
        )
            : type == ConstantLabels.img_type_asset
            ? Image.asset(
          assetImage!,
          width: width,
          height: height,
          alignment: alignment!,
          fit: fit,
          // ),
        )
            : type == ConstantLabels.img_type_url
            ? CachedNetworkImage(
          imageUrl: urlImage!,
          width: width,
          height: height,
          alignment: alignment!,
          fit: fit,
          progressIndicatorBuilder: (context, url, downloadProgress) =>
              Center(child: CircularProgressIndicator(value: downloadProgress.progress)),
          errorWidget: (context, url, error) => Icon(Icons.error, size: 18.sp),
        )
            : Container());
  }
}


// class ViewImage extends StatefulWidget {
//   File? file;
//   String? type, assetImage, urlImage;
//   double? width, height, radius;
//   BoxFit? fit;
//
//   ViewImage(
//       {this.file,
//       required this.type,
//       this.assetImage,
//       this.urlImage,
//       this.width = 100,
//       this.height = 100,
//       this.fit,
//       this.radius = 0.0});
//
//   @override
//   _ViewImageState createState() => _ViewImageState();
// }
//
// class _ViewImageState extends State<ViewImage> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(body: ClipRRect(
//         borderRadius: BorderRadius.all(Radius.circular(widget.radius!)),
//         // child: Transform(
//         //   alignment: Alignment.center,
//         // child: CameraPreview(_cameraController),
//         // transform: Matrix4.rotationY(mirror!),
//         child: widget.type == "file"
//             ? Image.file(
//                 widget.file!,
//                 width: widget.width,
//                 height: widget.height,
//                 fit: widget.fit,
//                 // ),
//               )
//             : widget.type == ConstantLables.asset
//                 ? Image.asset(
//                     widget.assetImage!,
//                     width: widget.width,
//                     height: widget.height,
//                     fit: widget.fit,
//                     // ),
//                   )
//                 : widget.type == "url"
//                     ? CachedNetworkImage(
//                         imageUrl: widget.urlImage!,
//                         fit: widget.fit,
//                         width: widget.width,
//                         height: widget.height,
//                         progressIndicatorBuilder: (context, url, downloadProgress) =>
//                             Center(child: CircularProgressIndicator(value: downloadProgress.progress)),
//                         errorWidget: (context, url, error) => const Icon(Icons.error),
//                       )
//                     : Container()));
//   }
// }


