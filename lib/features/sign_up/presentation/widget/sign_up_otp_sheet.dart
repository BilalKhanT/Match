import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:pinput/pinput.dart';
import '../../../../core/global/app_global.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../widgets/cstm_text_btn.dart';
import '../../logic/sign_up_cubit.dart';
import '../../logic/sign_up_state.dart';

class SignUpOtpSheet extends StatelessWidget {
  final ColorScheme colorScheme;
  final String email;
  const SignUpOtpSheet({super.key, required this.email, required this.colorScheme});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignUpCubit, SignUpState>(
      listener: (context, state) {
        if (state is SignUpSuccess) {
          context.pop();
        }
      },
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppGlobal.screenWidth * 0.06,
            vertical: AppGlobal.screenHeight * 0.03,
          ),
          decoration: BoxDecoration(
            color: colorScheme.surface,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(24.0),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: AppGlobal.screenWidth * 0.1,
                  height: AppGlobal.screenHeight * 0.005,
                  decoration: BoxDecoration(
                    color: colorScheme.shadow,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              SizedBox(height: AppGlobal.screenHeight * 0.025),
              Text(
                'Verify your email',
                style: TextStyle(
                  fontFamily: 'SemiBold',
                  color: colorScheme.primary,
                  fontSize: AppGlobal.screenWidth * 0.05,
                ),
              ),
              SizedBox(height: AppGlobal.screenHeight * 0.008),
              Text(
                'Enter the 6-digit code sent to $email',
                style: TextStyle(
                  fontFamily: 'Medium',
                  color: colorScheme.secondary,
                  fontSize: AppGlobal.screenWidth * 0.033,
                ),
              ),
              SizedBox(height: AppGlobal.screenHeight * 0.035),
              Center(
                child: Pinput(
                  length: 6,
                  pinAnimationType: PinAnimationType.fade,
                  mainAxisAlignment: MainAxisAlignment.center,
                  animationCurve: Curves.easeIn,
                  separatorBuilder: (index) =>
                      SizedBox(width: AppGlobal.screenWidth * 0.03),
                  keyboardType: TextInputType.number,
                  onCompleted: (value) {
                    context.read<SignUpCubit>().completeSignUp(value);
                  },
                ),
              ),
              SizedBox(height: AppGlobal.screenHeight * 0.04),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomTextButton(
                    text: 'Cancel',
                    onPress: () => Navigator.of(context).pop(),
                    textColor: colorScheme.secondary,
                    btnAlignment: Alignment.centerLeft,
                  ),
                  CustomTextButton(
                    text: 'Resend Code',
                    onPress: () => context.read<SignUpCubit>().resendOtp(),
                    textColor: AppColors.appColor,
                    btnAlignment: Alignment.centerRight,
                  ),
                ],
              ),
              SizedBox(height: AppGlobal.screenHeight * 0.03),
            ],
          ),
        ),
      ),
    );
  }
}
