import 'package:flutter/material.dart';
import '../../core/global/app_global.dart';
import '../../core/utils/app_colors.dart';

class AppHeader extends StatelessWidget {
  const AppHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppGlobal.screenWidth * 0.015,
      ),
      child: Row(
        children: <Widget>[
          Image.asset(
            'assets/images/app_icon.png',
            height: AppGlobal.screenHeight * 0.06,
          ),
          Text(
            'Match',
            style: TextStyle(
              letterSpacing: 0.5,
              fontFamily: 'Bold',
              fontSize: AppGlobal.screenWidth * 0.05,
              color: AppColors.appColor,
            ),
          ),
        ],
      ),
    );
  }
}
