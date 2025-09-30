import 'package:flutter/material.dart';

//Styles
import 'config/app_colors.dart';
import 'config/app_styles.dart'; 

//Widgets
import 'layout/dashboard_scaffold.dart'; 

void main() {
  // Aseguramos que la inicialización de Flutter esté completa
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Medizin Dashboard',
      debugShowCheckedModeBanner: false,
      
      // Centralización del Tema (ThemeData)
      theme: ThemeData(
        primaryColor: AppColors.primaryRed,
        
        fontFamily: 'Roboto', 
        
        textTheme: TextTheme(
          bodyMedium: AppStyles.rowData,
          titleLarge: AppStyles.pageTitle,
        ),
        
        scaffoldBackgroundColor: AppColors.backgroundWhite,

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryRed,
            foregroundColor: AppColors.backgroundWhite,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
          ),
        ),

        useMaterial3: true,
      ),
      
      // La aplicación inicia con nuestro componente de layout principal
      home: const DashboardScaffold(),
    );
  }
}