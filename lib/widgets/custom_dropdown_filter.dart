import 'package:flutter/material.dart';

//Styles
import '../config/app_colors.dart';
import '../config/app_dimens.dart';
import '../config/app_styles.dart';

class CustomDropdownFilter extends StatelessWidget {
  final String label;
  final String? selectedValue; //En este caso utilizo un string para simular la selección, sin embargo, en un caso real podría ser un objeto más complejo.


  const CustomDropdownFilter({
    super.key,
    required this.label,
    this.selectedValue,
  });

    @override
  Widget build(BuildContext context) {
    final displayValue = selectedValue ?? label;

    return Container( 
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimens.paddingMedium, 
        vertical: AppDimens.paddingSmall,   
      ),
      decoration: BoxDecoration(
        color: AppColors.backgroundWhite,
        borderRadius: BorderRadius.circular(20.0), 
        border: Border.all(color: AppColors.textDark, width: 0.5),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween, 
        children: <Widget>[
          Expanded( 
            child: Text(
              displayValue,
              style: AppStyles.rowData.copyWith(
                color: AppColors.textDark, 
                fontWeight: FontWeight.w600, 
              ),
              overflow: TextOverflow.ellipsis, 
            ),
          ),
          
          const SizedBox(width: AppDimens.paddingSmall), 
          
          // Ícono de flecha de dropdown
          const Icon(
            Icons.keyboard_arrow_down,
            color: AppColors.textDark,
            size: 20,
          ),
        ],
      ),
    );
  }
}