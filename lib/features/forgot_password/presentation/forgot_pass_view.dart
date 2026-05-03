import 'package:Match/core/global/app_global.dart';
import 'package:Match/features/forgot_password/logic/forgot_pass_cubit.dart';
import 'package:Match/features/forgot_password/logic/forgot_pass_state.dart';
import 'package:Match/features/forgot_password/presentation/widgets/set_pass_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_utils.dart';
import '../../widgets/cstm_flat_btn.dart';
import 'widgets/otp_card.dart';

class ForgotPassView extends StatelessWidget {
  final String email;
  const ForgotPassView({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    final colorScheme = Theme.of(context).colorScheme;
    bool isLoading = false;
    return BlocProvider(
      create: (context) => ForgotPassCubit(),
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (bool didPop, dynamic result) async {
          if (!didPop) {
            context.pop();
          }
        },
        child: Scaffold(
          backgroundColor: colorScheme.surface,
          appBar: AppBar(
            title: Text(
              'Forgot Password',
              style: TextStyle(
                fontSize: AppGlobal.screenWidth * 0.038,
                fontFamily: 'SemiBold',
              ),
            ),
            centerTitle: true,
            leading: IconButton(
              onPressed: () {
                context.pop();
              },
              icon: Icon(
                Icons.arrow_back_ios_new,
                color: AppColors.appColor,
                size: AppGlobal.screenWidth * 0.052,
              ),
            ),
          ),
          body: BlocConsumer<ForgotPassCubit, ForgotPassState>(
            listener: (context, state) {
              if (state is ForgotPassLoading) {
                if (state.showLoader) {
                  isLoading = true;
                }
              } else if (state is ForgotPassError) {
                AppUtils.showToast(
                  context,
                  colorScheme,
                  state.errorTitle,
                  state.errorMsg,
                  true,
                );
              } else if (state is ForgotPassOtpResent) {
                AppUtils.showToast(
                  context,
                  colorScheme,
                  state.successTitle,
                  state.successMessage,
                  false,
                );
              } else if (state is ForgotPassSuccess) {
                AppUtils.showToast(
                  context,
                  colorScheme,
                  state.successTitle,
                  state.successMessage,
                  false,
                );
                context.pop();
              }
            },
            builder: (context, state) {
              final cubit = context.read<ForgotPassCubit>();
              return SingleChildScrollView(
                child: SafeArea(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppGlobal.screenWidth * 0.04,
                      vertical: AppGlobal.screenHeight * 0.02,
                    ),
                    child: Form(
                      key: formKey,
                      child: Column(
                        children: <Widget>[
                          OtpCard(
                            colorScheme: colorScheme,
                            cubit: cubit,
                            email: email,
                          ),
                          SizedBox(height: AppGlobal.screenHeight * 0.03),
                          SetPassCard(colorScheme: colorScheme, cubit: cubit),
                          SizedBox(height: AppGlobal.screenHeight * 0.04),
                          CustomFlatButton(
                            isDisabled: cubit.buttonDisabled,
                            btnColor: AppColors.appColor,
                            textColor: Colors.white,
                            onPress: () {
                              if (formKey.currentState != null) {
                                if (formKey.currentState!.validate()) {
                                  cubit.updatePassword(email);
                                }
                              }
                            },
                            text: 'Reset Password',
                            isLoading: isLoading,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
