import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../config/app_colors.dart'; 

const Map<String, String>_assetPaths = {
  'house': 'assets/images/icons/house.svg',
  'layout': 'assets/images/icons/layout.svg',
  'notification': 'assets/images/icons/notification.svg',
  'order': 'assets/images/icons/order.svg',
  'person': 'assets/images/icons/person.svg',
  'reload': 'assets/images/icons/reload.svg',
  'spainFlag': 'assets/images/icons/spainFlag.svg',
  'stats': 'assets/images/icons/stats.svg',
  'config': 'assets/images/icons/config.svg',
  'logout': 'assets/images/icons/logout.svg',   

  'medizin': 'assets/images/logo_medizin.svg',
};


class SvgLogo extends StatelessWidget {
  final String assetCode;
  final double height;
  final double width;
  final Color? colorOverride;

  const SvgLogo({
    super.key,
    required this.assetCode,
    this.height = 30.0,
    this.width = 80.0,
    this.colorOverride,
  });

  @override
  Widget build(BuildContext context) {
    final String? assetPath = _assetPaths[assetCode]; 

    if (assetPath == null) {
      return SizedBox(
        width: width,
        height: height,
        child: const Center(
          child: Icon(Icons.error, color: Colors.red),
        ),
      );
    }

    
    final bool isMultiColor = (assetCode == 'spainFlag' || assetCode == 'medizin' || assetCode == 'notification'); 

    final Color? effectiveColor = isMultiColor ? null : (colorOverride ?? AppColors.secondaryBlue);

    return SvgPicture.asset(
      assetPath,
      height: height,
      width: width,
      colorFilter: isMultiColor
          ? null 
          : ColorFilter.mode(effectiveColor!, BlendMode.srcIn),
    );
  }
}