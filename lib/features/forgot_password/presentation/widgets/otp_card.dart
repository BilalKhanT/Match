import 'package:Match/features/forgot_password/logic/forgot_pass_cubit.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import '../../../../core/global/app_global.dart';
import '../../../widgets/cstm_text_btn.dart';

class OtpCard extends StatelessWidget {
  final ColorScheme colorScheme;
  final ForgotPassCubit cubit;
  final String email;
  const OtpCard({
    super.key,
    required this.colorScheme,
    required this.cubit,
    required this.email
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppGlobal.screenWidth * 0.04,
        vertical: AppGlobal.screenHeight * 0.02,
      ),
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            'Enter OTP',
            style: TextStyle(
              fontFamily: 'SemiBold',
              color: colorScheme.primary,
              fontSize: AppGlobal.screenWidth * 0.045,
            ),
          ),
          SizedBox(height: AppGlobal.screenHeight * 0.005),
          Text(
            'Please enter the otp send to your email',
            style: TextStyle(
              fontFamily: 'Medium',
              color: colorScheme.secondary,
              fontSize: AppGlobal.screenWidth * 0.032,
            ),
          ),
          SizedBox(height: AppGlobal.screenHeight * 0.03),
          Pinput(
            length: 6,
            pinAnimationType: PinAnimationType.fade,
            mainAxisAlignment: MainAxisAlignment.center,
            animationCurve: Curves.easeIn,
            separatorBuilder: (index) => SizedBox(width: AppGlobal.screenWidth * 0.03),
            keyboardType: TextInputType.number,
            onCompleted: (value) {
              cubit.verifyOtp(email, value);
            },
          ),
          SizedBox(height: AppGlobal.screenHeight * 0.015),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppGlobal.screenWidth * 0.02),
            child: CustomTextButton(
              text: 'Resend Code',
              onPress: () {
                if (cubit.buttonDisabled) {
                  cubit.resendOtp(email);
                }
              },
              textColor: colorScheme.secondary,
              btnAlignment: Alignment.centerRight,
            ),
          ),
        ],
      ),
    );
  }
}