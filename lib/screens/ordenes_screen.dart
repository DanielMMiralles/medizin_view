import 'package:flutter/material.dart';

//Styles
import '../config/app_dimens.dart';
import '../config/app_styles.dart';
import '../config/app_colors.dart';

//Widgets
import '../layout/dashboard_header.dart';
import '../widgets/order_filter_bar.dart';
import '../widgets/order_list.dart';

class OrdenesScreen extends StatelessWidget {
  const OrdenesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        const DashboardHeader(),

        Expanded(
          child: SingleChildScrollView(
            child: Container(
              padding: const EdgeInsets.all(AppDimens.paddingMedium),
              color: const Color.fromARGB(255, 247, 249, 250),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  // Título de la Sección
                  const Text('Órdenes', style: AppStyles.pageTitle),
                  AppDimens.spacerVLarge,

                  const OrderFilterBar(),
                  AppDimens.spacerVMedium,

                  const OrderList(),
                  AppDimens.spacerVLarge,

                  _buildPagination(),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPagination() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: AppDimens.paddingSmall,
        horizontal: AppDimens.paddingMedium,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: <Widget>[
          Text(
            'Mostrando 1-09 de 78',
            style: TextStyle(fontSize: 12.0, color: AppColors.textMedium),
          ),
        ],
      ),
    );
  }
}
