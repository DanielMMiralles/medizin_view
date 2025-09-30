import 'package:flutter/material.dart';

//Widgets
import 'sidebar.dart';
import '../screens/ordenes_screen.dart';

class DashboardScaffold extends StatelessWidget {
  const DashboardScaffold({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: <Widget>[

          const SizedBox(width: 200.0, child: Sidebar()),
          
          const Expanded(
          
            child: OrdenesScreen()
          
          ),
        ],
      ),
    );
  }
}
