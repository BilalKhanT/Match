import 'package:flutter/material.dart';
import '../../../../core/global/app_global.dart';

class AltLogin extends StatelessWidget {
  final ColorScheme colorScheme;
  const AltLogin({
    super.key,
    required this.colorScheme,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Container(
          color: colorScheme.outline,
          height: AppGlobal.screenHeight * 0.0015,
          width: AppGlobal.screenWidth * 0.25,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppGlobal.screenWidth * 0.03),
          child: Text(
            'or',
            style: TextStyle(
              fontFamily: 'Regular',
              fontSize: AppGlobal.screenWidth * 0.035,
              color: colorScheme.secondary,
            ),
          ),
        ),
        Container(
          color: colorScheme.outline,
          height: AppGlobal.screenHeight * 0.0015,
          width: AppGlobal.screenWidth * 0.25,
        ),
      ],
    );
  }
}