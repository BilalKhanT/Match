import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import '../../../../core/global/app_global.dart';
import '../../../../core/utils/app_colors.dart';

class ServicesPolicy extends StatelessWidget {
  final ColorScheme colorScheme;
  const ServicesPolicy({super.key, required this.colorScheme});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: TextStyle(
          fontFamily: 'Medium',
          fontSize: AppGlobal.screenWidth * 0.025,
          color: colorScheme.secondary,
        ),
        children: [
          const TextSpan(text: 'By continuing, you agree to our '),
          TextSpan(
            text: 'Terms of Use',
            style: TextStyle(fontFamily: 'SemiBold', color: AppColors.appColor),
            recognizer: TapGestureRecognizer()..onTap = () {},
          ),
          const TextSpan(text: ' and '),
          TextSpan(
            text: 'Privacy Policy',
            style: TextStyle(fontFamily: 'SemiBold', color: AppColors.appColor),
            recognizer: TapGestureRecognizer()..onTap = () {},
          ),
        ],
      ),
    );
  }
}
