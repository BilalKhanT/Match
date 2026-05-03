import 'package:Match/core/global/app_global.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../core/utils/app_colors.dart';

class CustomAppBar extends StatelessWidget {
  final String svgPath;
  final Function() onPress;
  const CustomAppBar({super.key, required this.svgPath, required this.onPress});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: AppGlobal.screenWidth * 0.01,
        right: AppGlobal.screenWidth * 0.05,
        top: AppGlobal.screenHeight * 0.01,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset(
            'assets/images/app_icon.png',
            height: AppGlobal.screenWidth * 0.125,
          ),
          InkWell(
            onTap: onPress,
            child: SvgPicture.asset(
              svgPath,
              colorFilter: ColorFilter.mode(
                AppColors.appColor,
                BlendMode.srcIn,
              ),
              height: AppGlobal.screenWidth * 0.065,
              width: AppGlobal.screenWidth * 0.065,
            ),
          ),
        ],
      ),
    );
  }
}
