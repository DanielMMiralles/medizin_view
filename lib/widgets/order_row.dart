import 'package:flutter/material.dart';
import '../config/app_colors.dart';
import '../config/app_dimens.dart';
import '../config/app_styles.dart';
import '../models/order_model.dart';
import 'entity_detail.dart';
import 'row_action_button.dart';

// Mantenemos la coherencia con los flex usados en el encabezado
const List<double> _columnFlexes = [1.5, 2.5, 1.5, 4.0, 1.0, 1.5];

class OrderRow extends StatelessWidget {
  final OrderModel order;

  const OrderRow({super.key, required this.order});

  @override
  Widget build(BuildContext context) {

    final List<Widget> cellWidgets = [

      Text(order.id, style: AppStyles.rowData),
      
      Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('${order.date}, ${order.time}', style: AppStyles.rowData),
        ],
      ),
      
      Text(order.type, style: AppStyles.rowData),
      
      EntityDetail(
        groupName: order.groupName,
        pharmacyName: order.pharmacyName, 
        agentName: order.agentName,
      ),
      
      Text(
        '${order.amount}', 
        style: AppStyles.rowData.copyWith(fontWeight: FontWeight.w600)
      ),

      Container(
        height: 35,
        width: 100,
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 247, 249, 250),
          border: Border.all(color: AppColors.borderLight, width: 1),
          borderRadius: BorderRadius.circular(10),
          
        ),
        child:       
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              RowActionButton(
                icon: Icons.remove_red_eye_outlined,
                color: AppColors.secondaryBlue,
                onPressed: () {}, 
              ),
              VerticalDivider(color: AppColors.borderLight, width: 1),
              RowActionButton(
                icon: Icons.delete_outline,
                color: AppColors.primaryRed,
                onPressed: () {}, 
            ),
        ],
      ),
      ),
    ];

    return Container(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.borderLight, width: 0.5),
        ),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimens.paddingMedium,
        vertical: AppDimens.paddingSmall,
      ),
      
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: List.generate(cellWidgets.length, (index) {
            return Expanded(
              flex: _columnFlexes[index].round(),
              child: Align(
                alignment: Alignment.center,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppDimens.paddingSmall / 2),
                  child: cellWidgets[index],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}