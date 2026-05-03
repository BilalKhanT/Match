import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:superellipse_shape/superellipse_shape.dart';
import '../../core/global/app_global.dart';

class CustomFlatButton extends StatelessWidget {
  final Color btnColor;
  final Color textColor;
  final String text;
  final Function() onPress;
  final bool isLoading;
  final bool isDisabled;
  const CustomFlatButton({
    super.key,
    required this.btnColor,
    required this.textColor,
    required this.onPress,
    required this.text,
    required this.isLoading,
    required this.isDisabled,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: isDisabled ? () {} : onPress,
      child: Material(
        color: !isDisabled ? btnColor : Colors.grey,
        shape: SuperellipseShape(
          borderRadius: BorderRadius.circular(28.0),
        ),
        child: SizedBox(
          width: AppGlobal.screenWidth,
          child: Center(
            child: Padding(
              padding: EdgeInsets.symmetric(
                vertical: AppGlobal.screenHeight * 0.015,
              ),
              child: isLoading
                  ? Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppGlobal.screenWidth * 0.05,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          SizedBox(
                            height: AppGlobal.screenWidth * 0.05,
                            width: AppGlobal.screenWidth * 0.05,
                          ),
                          FadeInUp(
                            duration: Duration(milliseconds: 500),
                            child: Text(
                              'Processing',
                              style: TextStyle(
                                fontFamily: 'Bold',
                                fontSize: AppGlobal.screenWidth * 0.035,
                                color: textColor,
                              ),
                            ),
                          ),
                          FadeInLeft(
                            duration: Duration(milliseconds: 500),
                            child: SizedBox(
                              height: AppGlobal.screenWidth * 0.05,
                              width: AppGlobal.screenWidth * 0.05,
                              child: CircularProgressIndicator(
                                color: textColor,
                                strokeWidth: 2.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  : Text(
                      text,
                      style: TextStyle(
                        fontFamily: 'Bold',
                        fontSize: AppGlobal.screenWidth * 0.035,
                        color: !isDisabled ? textColor : Colors.white,
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
