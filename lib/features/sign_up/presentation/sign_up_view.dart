import 'package:Match/features/sign_up/logic/sign_up_cubit.dart';
import 'package:Match/features/sign_up/logic/sign_up_state.dart';
import 'package:Match/features/sign_up/presentation/widget/sign_up_form.dart';
import 'package:Match/features/sign_up/presentation/widget/sign_up_otp_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/global/app_global.dart';
import '../../../core/route/route_names.dart';
import '../../../core/utils/app_utils.dart';
import '../../login/logic/password_toggle_cubit.dart';
import '../../widgets/app_header.dart';
import '../../widgets/auth_switch.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return BlocProvider(
      create: (context) => SignUpCubit(),
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (bool didPop, dynamic result) async {
          if (!didPop) {
            context.go(RouteNames.loginRoute);
          }
        },
        child: Scaffold(
          backgroundColor: colorScheme.surface,
          body: BlocListener<SignUpCubit, SignUpState>(
            listener: (context, state) {
              if (state is SignUpSuccess) {
                AppUtils.showToast(
                  context,
                  colorScheme,
                  state.title,
                  state.msg,
                  false,
                );
                context.go(RouteNames.homeRoute);
              } else if (state is SignUpOtpSent) {
                AppUtils.showToast(
                  context,
                  colorScheme,
                  state.title,
                  state.msg,
                  false,
                );
                final signUpCubit = context.read<SignUpCubit>();
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  enableDrag: true,
                  isDismissible: false,
                  useRootNavigator: true,
                  useSafeArea: true,
                  builder: (BuildContext bc) {
                    return BlocProvider.value(
                      value: signUpCubit,
                      child: SignUpOtpSheet(
                        colorScheme: colorScheme,
                        email: state.email,
                      ),
                    );
                  },
                );
              } else if (state is SignUpError) {
                AppUtils.showToast(
                  context,
                  colorScheme,
                  state.errorTitle,
                  state.errorMsg,
                  true,
                );
              } else if (state is SignUpOtpResent) {
                AppUtils.showToast(
                  context,
                  colorScheme,
                  state.title,
                  state.msg,
                  false,
                );
              }
            },
            child: SingleChildScrollView(
              child: SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const AppHeader(),
                    SizedBox(height: AppGlobal.screenHeight * 0.05),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppGlobal.screenWidth * 0.06,
                      ),
                      child: Text(
                        'Create your account\nLet the matching begin',
                        style: TextStyle(
                          letterSpacing: 0.5,
                          fontFamily: 'SemiBold',
                          fontSize: AppGlobal.screenWidth * 0.055,
                          color: colorScheme.primary,
                        ),
                      ),
                    ),
                    SizedBox(height: AppGlobal.screenHeight * 0.04),
                    BlocProvider(
                      create: (context) => PassToggleCubit(),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppGlobal.screenWidth * 0.06,
                        ),
                        child: SignUpForm(colorScheme: colorScheme),
                      ),
                    ),
                    SizedBox(height: AppGlobal.screenHeight * 0.1),
                    AuthSwitch(
                      colorScheme: colorScheme,
                      text: 'Already have an account. ',
                      buttonText: ' Login',
                      onPress: () => context.go(RouteNames.loginRoute),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
