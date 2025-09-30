import 'package:flutter/material.dart';

//Styles
import '../config/app_colors.dart';
import '../config/app_dimens.dart';

//Widgets
import '../widgets/sidebar_item.dart';
import '../widgets/svg_logo.dart';

class Sidebar extends StatelessWidget {
  const Sidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color.fromARGB(255, 255, 255, 255),
      child: Column(
        children: <Widget>[
          Container(
            padding: const EdgeInsets.all(AppDimens.paddingLarge),
            alignment: Alignment.center,
            child: const SvgLogo(assetCode: 'medizin',height: 30.0),
          ),

          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: <Widget>[
                const SidebarItem(
                  assetCode: 'layout',
                  title: 'Panel de control',
                ),
                const SidebarItem(
                  assetCode: 'stats',
                  title: 'Estadísticas',
                  hasTrailingIcon: true,
                ),

                const SidebarItem(
                  assetCode: 'house',
                  title: 'Mis Farmacias',
                  isSelected: true,
                ),

                Container(
                  color:AppColors.borderLight,
                  child: const SidebarItem(assetCode: 'house', title: 'Farmacias', isClicked: true,),
                ),

                Container(
                  color:AppColors.borderLight,
                  child: const SidebarItem(assetCode: 'person', title: 'Agentes'),
                ),
                

                const SidebarItem(
                  assetCode: 'order',
                  title: 'Órdenes',
                  hasTrailingIcon: true,
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(bottom: AppDimens.paddingLarge),
            child: Column(
              children: const <Widget>[
                //Separador
                Divider(height: 1, color: AppColors.borderLight),
                AppDimens.spacerVMedium,

                SidebarItem(assetCode: 'config', title: 'Configuraciones'),
                SidebarItem(assetCode: 'logout', title: 'Cerrar sesión'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
