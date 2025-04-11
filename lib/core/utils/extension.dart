import 'package:flutter/material.dart';

extension ColorExtension on String {
  Color toColor() {
    final hexString = replaceFirst('#', '');
    final hasAlpha = hexString.length == 8;
    final buffer = StringBuffer();
    if (!hasAlpha) buffer.write('ff');
    buffer.write(hexString);
    return Color(int.parse(buffer.toString(), radix: 16));
  }
}
