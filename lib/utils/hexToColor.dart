import 'package:flutter/material.dart';

import 'LogHelper.dart';

Color hexToColor(String code) {
  Color color = const Color(0xFF000000);
  if(code.isNotEmpty) {
    color = Color(int.parse(code.substring(1, 7), radix: 16) + 0xFF000000);
  }
  return color;
}

Color newHexToColor(String code) {
  final original = code.toUpperCase();
  final find = '#';
  final replaceWith = '0xFF';
  final newString = original.replaceAll(find, replaceWith);
  int color = int.parse(newString);
  LogHelper("color : $color");
  Color _color = Color(color);
  return _color;
}

Color colorToHexColor(String code) {
  final original = code.toUpperCase();
  final find = '0xFF';
  final replaceWith = '#';
  final newString = original.replaceAll(find, replaceWith);
  int color = int.parse(newString);
  LogHelper("color : $color");
  Color _color = Color(color);
  return _color;
}