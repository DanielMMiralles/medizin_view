import 'package:flutter/material.dart';

//Styles
import '../config/app_colors.dart';

//Models
import '../models/order_model.dart';

//Mock Data
import '../mock/order_mock_data.dart';

//Widgets
import 'order_list_header.dart'; 
import 'order_row.dart'; 

class OrderList extends StatelessWidget {
  const OrderList({super.key});

  @override
  Widget build(BuildContext context) {

    return Container(
      padding: const EdgeInsets.only(top: 3.0),
      decoration: BoxDecoration(
        color: AppColors.backgroundWhite,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.borderLight, width: 1.0),
      ),
      child: Column(
        children: <Widget>[

          const OrderListHeader(),
          
          _buildOrderRows(mockOrders),
        ],
      ),
    );
  }

  // Genera rows de acuerdo al mapeo del mock data
  Widget _buildOrderRows(List<OrderModel> orders) {
    return Column(
      children: orders.map((order) => OrderRow(order: order)).toList(),
    );
  }

  // Widget para la sección de Paginación

}