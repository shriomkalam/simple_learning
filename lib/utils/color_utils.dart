import 'package:flutter/material.dart';

class ColorUtils {
  static Color fromString(String colorString) {
    RegExp regex = RegExp(r"([0-9a-f]{8})");
    RegExpMatch? match = regex.firstMatch(colorString);
    String hexColor = match?.group(1) ?? "0x00000000";

    // return Color(int.parse(hexColor, radix: 16));
    try {
      return Color(int.parse(hexColor, radix: 16));
    } catch (e) {
      print("Invalid hexadecimal color value: $hexColor");
      return Color.fromARGB(255, 0, 0, 0);
    }
  }
}
