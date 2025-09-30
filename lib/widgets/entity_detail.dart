import 'package:flutter/material.dart';

//Styles
import '../config/app_styles.dart';

class EntityDetail extends StatelessWidget {
  final String groupName;
  final String pharmacyName;
  final String agentName;

  const EntityDetail({
    super.key,
    required this.groupName,
    required this.pharmacyName,
    required this.agentName,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[

        Text(
          groupName,
          style: AppStyles.entityLink, 
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
        ),

        Text(
          pharmacyName,
          style: AppStyles.tableHeader,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
        ),

        Text(
          agentName,
          style: AppStyles.secondaryDetail,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}