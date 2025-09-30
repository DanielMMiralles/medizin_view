import 'package:flutter/material.dart';

//Styles
import '../config/app_colors.dart';
import '../config/app_dimens.dart';

//Widgets
import 'custom_dropdown_filter.dart';

const double _filterWidth = 180.0;
const double _filterHeight = 45.0;

class OrderFilterBar extends StatelessWidget {
  const OrderFilterBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimens.paddingLarge), 
      child: Row(
        children: <Widget>[
          const SizedBox(
            width: _filterWidth,
            height: _filterHeight,
            child: CustomDropdownFilter(label: 'Por estado'),
          ),
          AppDimens.spacerHMedium,

          const SizedBox(
            width: _filterWidth,
            height: _filterHeight,
            child: CustomDropdownFilter(label: 'Por farmacia'),
          ),
          AppDimens.spacerHMedium,

          const SizedBox(
            width: _filterWidth,
            height: _filterHeight,
            child: CustomDropdownFilter(label: 'Tipo de venta'),
          ),
          AppDimens.spacerHMedium,

          const SizedBox(
            width: _filterWidth,
            height: _filterHeight,
            child: CustomDropdownFilter(label: 'Por fecha'),
          ),

          const SizedBox(width: AppDimens.paddingMedium),

          SizedBox(
            width: _filterWidth,
            height: _filterHeight,
            child: ElevatedButton.icon(
            onPressed: () {},
            icon: Icon(Icons.restart_alt, size: 16, color: Colors.white),
            label: Text('Restablecer'),
            style: ElevatedButton.styleFrom(
              textStyle: TextStyle(fontSize: 14.0, color: Colors.white),
              backgroundColor: AppColors.primaryRed,
              elevation: null,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20.0),
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimens.paddingMedium,
                vertical: AppDimens.paddingSmall,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}