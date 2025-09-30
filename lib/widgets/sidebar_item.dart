import 'package:flutter/material.dart';
import 'svg_logo.dart';

//Styles
import '../config/app_colors.dart';
import '../config/app_dimens.dart';

class SidebarItem extends StatelessWidget {
  final String assetCode;
  final String title;
  final bool isSelected;
  final bool isClicked;
  final bool hasTrailingIcon;

  const SidebarItem({
    super.key,
    required this.assetCode,
    required this.title,
    this.isSelected = false,
    this.isClicked = false,
    this.hasTrailingIcon = false,
  });

  @override
  Widget build(BuildContext context) {
    final itemColor = isSelected
        ? AppColors.backgroundWhite
          : isClicked 
          ? AppColors.secondaryBlue 
        : AppColors.textDark;
    final backgroundColor = isSelected
        ? AppColors.secondaryBlue
        : Colors.transparent;
    final arrowIcon = isSelected
        ? Icons.keyboard_arrow_down
        : Icons.chevron_right;

    return Container(
      color: backgroundColor,
      padding: const EdgeInsets.symmetric(
        vertical: AppDimens.paddingSmall,
        horizontal: AppDimens.paddingMedium,
      ),
      child: Row(
        children: <Widget>[
          SvgLogo(
            assetCode: assetCode,
            colorOverride: itemColor,
            height: 20.0,
            width: 20.0,
          ),
          AppDimens.spacerHMedium,
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                color: itemColor,
                fontSize: 14.0,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ),

          if (hasTrailingIcon) Icon(arrowIcon, color: itemColor, size: 20.0),
        ],
      ),
    );
  }
}
