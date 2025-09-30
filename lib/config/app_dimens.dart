import 'package:flutter/material.dart';

class AppDimens {
  // PADDINGS y MARGINS
  static const double paddingLarge = 20.0;
  static const double paddingMedium = 16.0;
  static const double paddingSmall = 8.0;

  // RADIOS DE BORDE
  static const double borderRadiusMedium = 8.0;
  static const double borderRadiusSmall = 4.0;

  // SPACERS
  static const Widget spacerVMedium = SizedBox(height: paddingMedium);
  static const Widget spacerVLarge = SizedBox(height: paddingLarge);
  static const Widget spacerHSmall = SizedBox(width: paddingSmall);
  static const Widget spacerHMedium = SizedBox(width: paddingMedium);
}
