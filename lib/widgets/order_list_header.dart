import 'package:flutter/material.dart';

//Styles
import '../config/app_colors.dart';
import '../config/app_dimens.dart';
import '../config/app_styles.dart';

// Uso flex para que se adapte a diferentes tamaños de pantalla y ocupe su espacio relativo
const List<Map<String, dynamic>> _headerColumns = [
  {'title': 'ID DE LA ORDEN', 'flex': 1.5},
  {'title': 'FECHA / HORA', 'flex': 2.5},
  {'title': 'TIPO DE VENTA', 'flex': 1.5},
  {'title': 'ENTIDAD', 'flex': 4.0}, 
  {'title': 'MONTO', 'flex': 1.0},
  {'title': 'ACCIÓN', 'flex': 1.5}, 
];

class OrderListHeader extends StatelessWidget {
  const OrderListHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(

      decoration: const BoxDecoration(
        color: AppColors.backgroundWhite,
        border: Border(
          bottom: BorderSide(color: AppColors.borderLight, width: 1.0),
        ),
        borderRadius: BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10)),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimens.paddingMedium, 
        vertical: AppDimens.paddingSmall, 
      ),
      
      child: Row(
        children: _headerColumns.map((column) {

          return Expanded(
            flex: (column['flex'] as double).round(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppDimens.paddingSmall / 2),
              child: Text(
                column['title'] as String,
                style: AppStyles.tableHeader, 
                overflow: TextOverflow.ellipsis,

                textAlign: TextAlign.center,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}