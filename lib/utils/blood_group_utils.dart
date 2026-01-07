import 'package:flutter/material.dart';

class BloodGroupUtils {
  static Color getBloodGroupColor(BuildContext context, String? group) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    switch (group) {
      case 'O+':
      case 'O-':
        return isDark ? Colors.redAccent : Colors.red;

      case 'A+':
      case 'A-':
        return isDark ? Colors.greenAccent : Colors.green;

      case 'B+':
      case 'B-':
        return isDark ? Colors.blueAccent : Colors.blue;

      case 'AB+':
      case 'AB-':
        return isDark ? Colors.purpleAccent : Colors.purple;

      default:
        return Colors.grey;
    }
  }
}
