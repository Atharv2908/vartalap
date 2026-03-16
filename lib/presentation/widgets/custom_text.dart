import 'package:flutter/material.dart';

class CustomText {

  static Text headingText({
    required String text,
    Color color = Colors.black,
    double fontSize = 24,
    FontWeight fontWeight = FontWeight.bold,
  }) {
    return Text(
      text,
      style: TextStyle(
        color: color,
        fontSize: fontSize,
        fontWeight: fontWeight,
      ),
    );
  }

  static Text paragraphText({
    required String text,
    Color color = Colors.black87,
    double fontSize = 16,
    FontWeight fontWeight = FontWeight.normal,
  }) {
    return Text(
      text,
      style: TextStyle(
        color: color,
        fontSize: fontSize,
        fontWeight: fontWeight,
      ),
    );
  }
}
