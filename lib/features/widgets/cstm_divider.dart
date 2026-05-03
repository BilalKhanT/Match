import 'package:Match/core/global/app_global.dart';
import 'package:flutter/material.dart';

class CustomDivider extends StatelessWidget {
  const CustomDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppGlobal.screenHeight * 0.017),
      child: Divider(height: 0.2, color: Colors.grey.withOpacity(0.2)),
    );
  }
}
