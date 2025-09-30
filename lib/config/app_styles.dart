import 'package:flutter/material.dart';
import 'app_colors.dart'; 

class AppStyles {
  // Títulos y Encabezados
  static const TextStyle pageTitle = TextStyle(
    fontSize: 24.0,
    fontWeight: FontWeight.bold,
    color: AppColors.textDark,
  );

  static const TextStyle tableHeader = TextStyle(
    fontSize: 14.0,
    fontWeight: FontWeight.w600, 
    color: AppColors.textDark,
  );

  // Datos
  static const TextStyle rowData = TextStyle(
    fontSize: 14.0,
    color: AppColors.textDark,
  );

  static const TextStyle secondaryDetail = TextStyle(
    fontSize: 12.0,
    color: AppColors.textMedium,
  );

  // Enlaces/Entidades (Azul)
  static const TextStyle entityLink = TextStyle(
    fontSize: 14.0,
    fontWeight: FontWeight.w500,
    color: AppColors.secondaryBlue,
  );
}