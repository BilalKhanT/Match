import 'package:flutter/material.dart';
import '../../core/global/app_global.dart';
import '../../core/utils/app_colors.dart';

class AuthSwitch extends StatelessWidget {
  final String text;
  final String buttonText;
  final Function() onPress;
  final ColorScheme colorScheme;
  const AuthSwitch({
    super.key,
    required this.text,
    required this.buttonText,
    required this.onPress,
    required this.colorScheme,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'Regular',
            fontSize: AppGlobal.screenWidth * 0.035,
            color: colorScheme.secondary,
          ),
        ),
        GestureDetector(
          onTap: onPress,
          child: Text(
            buttonText,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'SemiBold',
              fontSize: AppGlobal.screenWidth * 0.035,
              color: AppColors.appColor,
            ),
          ),
        ),
      ],
    );
  }
}
