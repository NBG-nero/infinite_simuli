import 'package:flutter/material.dart';

class ResponsiveUtils {
  static double responsiveFontSize(BuildContext context, double baseSize) {
    final width = MediaQuery.of(context).size.width;
    if (width > 1200) return baseSize * 1.6; 
    if (width > 800) return baseSize * 1.3;  
    return baseSize;                         
  }
}
