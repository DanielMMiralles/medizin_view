import 'package:flutter/material.dart';

//Styles
import '../config/app_colors.dart';
import '../config/app_dimens.dart';

//Widgets
import '../widgets/svg_logo.dart';

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(

      padding: const EdgeInsets.symmetric(
        vertical: AppDimens.paddingSmall, 
        horizontal: AppDimens.paddingLarge, 
      ),
      height: 60, 

      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: <Widget>[

          SvgLogo(assetCode: 'notification'),
          
          AppDimens.spacerHSmall, 

          _buildLanguageSelector(),

          AppDimens.spacerHSmall, 
          
          _buildUserProfile(),
        ],
      ),
    );
  }

  // Widget para el selector de idioma
  Widget _buildLanguageSelector() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppDimens.paddingSmall),
      child: Row(
        children: <Widget> [
          SvgLogo(assetCode: 'spainFlag'), 
          AppDimens.spacerHSmall,
          
          Text(
            'Spanish',
            style: TextStyle(fontSize: 14.0, color: AppColors.textDark),
          ),
          Icon(Icons.keyboard_arrow_down, color: AppColors.textMedium, size: 20),
        ],
      ),
    );
  }

  // Widget perfil de usuario
  Widget _buildUserProfile() {
    return Row(
      children: <Widget>[
        const CircleAvatar(
          radius: 15,
          backgroundColor: AppColors.primaryRed,
          child: Icon(Icons.person, size: 18, color: AppColors.backgroundWhite),
        ),
        AppDimens.spacerHSmall,


        const Column(
          children: <Widget> [
            Text(
              '@tusalud',
              style: TextStyle(
                fontSize: 14.0,
                color: AppColors.textDark,
              ),
            ),
            Text(
              'Admin',
              style: TextStyle(
                fontSize: 14.0,
                color: AppColors.textMedium,
              ),
            ),
          ],
        ),
        AppDimens.spacerHSmall,
        const Icon(Icons.keyboard_arrow_down, color: AppColors.textMedium, size: 20),
      ],
    );
  }
}