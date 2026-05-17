
import 'package:flutter/material.dart';

import 'LogHelper.dart';

class HexColor extends Color {
  static int _getColor(String hex) {
    String formattedHex =  "FF${hex.toUpperCase().replaceAll("#", "")}";
    LogHelper("new color : " + "${int.parse(formattedHex, radix: 16)}");
    return int.parse(formattedHex, radix: 16);
  }
  HexColor(final String hex) : super(_getColor(hex));
}