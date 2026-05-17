// import 'dart:convert';

import 'dart:developer';

import 'package:flutter/foundation.dart';

import '../values/ConstantLabels.dart';

String TAG="${ConstantLabels.appName} ---";

//Used for print log for whole application

LogHelper(Object str){
   if(kDebugMode) {
      // log(TAG + str.toString());
      print(TAG + str.toString());
      // printInChunks(str.toString());
   }
  // print("$TAG -> ${const JsonEncoder.withIndent(' ').convert(str)}"); //.toString()}");
}

void printInChunks(String text) {
   const chunkSize = 800;
   for (var i = 0; i < text.length; i += chunkSize) {
      print(text.substring(i, i + chunkSize > text.length ? text.length : i + chunkSize));
   }
}