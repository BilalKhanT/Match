import 'package:Match/core/utils/app_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/global/app_global.dart';
import '../../../core/route/route_names.dart';
import '../../widgets/auth_switch.dart';
import '../../widgets/app_header.dart';
import '../logic/login_cubit.dart';
import '../logic/login_state.dart';
import '../logic/password_toggle_cubit.dart';
import 'widgets/alt_login.dart';
import 'widgets/login_form.dart';
import 'widgets/social_login_btn.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return BlocProvider(
      create: (context) => LoginCubit(),
      child: Scaffold(
        backgroundColor: colorScheme.surface,
        body: BlocListener<LoginCubit, LoginState>(
          listener: (context, state) {
            if (state is LoginSuccess) {
              AppUtils.showToast(
                context,
                colorScheme,
                state.successTitle,
                state.successMessage,
                false,
              );
              context.go(RouteNames.homeRoute);
            } else if (state is LoginError) {
              AppUtils.showToast(
                context,
                colorScheme,
                state.errorTitle,
                state.errorMsg,
                true,
              );
            } else if (state is NavigateToForgotPass) {
              AppUtils.showToast(
                context,
                colorScheme,
                state.successTitle,
                state.successMessage,
                false,
              );
              context.push(RouteNames.forgotPasswordRoute, extra: state.email);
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
                      'Welcome Back!\nGlad to see you again',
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
                      child: LoginForm(colorScheme: colorScheme),
                    ),
                  ),
                  SizedBox(height: AppGlobal.screenHeight * 0.04),
                  AltLogin(colorScheme: colorScheme),
                  SizedBox(height: AppGlobal.screenHeight * 0.025),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppGlobal.screenWidth * 0.06,
                    ),
                    child: SocialLoginBtn(
                      btnColor: colorScheme.outline,
                      textColor: colorScheme.secondary,
                      text: 'Continue with Google',
                      onPress: () {},
                      isLoading: false,
                      isDisabled: false,
                    ),
                  ),
                  SizedBox(height: AppGlobal.screenHeight * 0.1),
                  AuthSwitch(
                    colorScheme: colorScheme,
                    text: 'Don\'t have an account. ',
                    buttonText: ' Create',
                    onPress: () => context.go(RouteNames.signUpRoute),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
