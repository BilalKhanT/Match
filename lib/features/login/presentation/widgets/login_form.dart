import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/global/app_global.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../widgets/cstm_flat_btn.dart';
import '../../../widgets/cstm_text_btn.dart';
import '../../../widgets/cstm_text_field.dart';
import '../../logic/login_cubit.dart';
import '../../logic/login_state.dart';
import '../../logic/password_toggle_cubit.dart';
import '../../logic/password_toggle_state.dart';

class LoginForm extends StatelessWidget {
  final ColorScheme colorScheme;
  const LoginForm({super.key, required this.colorScheme});

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    final loginCubit = context.read<LoginCubit>();
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            'Email',
            style: TextStyle(
              fontFamily: 'Medium',
              color: colorScheme.primary,
              fontSize: AppGlobal.screenWidth * 0.035,
            ),
          ),
          SizedBox(height: AppGlobal.screenHeight * 0.01),
          CustomTextField(
            colorScheme: colorScheme,
            prefixIcon: Icon(Icons.email_outlined, color: AppColors.appColor),
            hintText: 'Enter your email',
            focusNode: loginCubit.emailFocusNode,
            obscureText: false,
            controller: loginCubit.emailController,
            editable: true,
            textInputAction: TextInputAction.next,
            onFieldSubmitted: (_) {
              loginCubit.passFocusNode.requestFocus();
            },
            validatorFunction: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Email is required';
              }
              final emailRegex = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w{2,}$');
              if (!emailRegex.hasMatch(value.trim())) {
                return 'Enter a valid email address';
              }
              return null;
            },
          ),
          SizedBox(height: AppGlobal.screenHeight * 0.015),
          Text(
            'Password',
            style: TextStyle(
              fontFamily: 'Medium',
              color: colorScheme.primary,
              fontSize: AppGlobal.screenWidth * 0.035,
            ),
          ),
          SizedBox(height: AppGlobal.screenHeight * 0.01),
          BlocBuilder<PassToggleCubit, PassToggleState>(
            builder: (context, state) {
              return CustomTextField(
                colorScheme: colorScheme,
                prefixIcon: Icon(Icons.lock_outline, color: AppColors.appColor),
                suffixIcon: IconButton(
                  onPressed: () => context
                      .read<PassToggleCubit>()
                      .togglePasswordVisibility(),
                  icon: context.read<PassToggleCubit>().passwordHidden
                      ? Icon(Icons.visibility_off, color: AppColors.appColor)
                      : Icon(Icons.visibility, color: AppColors.appColor),
                ),
                hintText: 'Enter your password',
                focusNode: loginCubit.passFocusNode,
                obscureText: context.read<PassToggleCubit>().passwordHidden,
                controller: loginCubit.passController,
                editable: true,
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) {
                  if (formKey.currentState != null &&
                      formKey.currentState!.validate()) {
                    loginCubit.loginUser();
                  }
                },
                validatorFunction: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Password is required';
                  }
                  if (value.length < 8) {
                    return 'Password must be at least 8 characters';
                  }
                  return null;
                },
              );
            },
          ),
          SizedBox(height: AppGlobal.screenHeight * 0.02),
          CustomTextButton(
            text: 'Forgot Password?',
            onPress: () => loginCubit.sendOtp(),
            textColor: colorScheme.secondary,
            btnAlignment: Alignment.centerRight,
          ),
          SizedBox(height: AppGlobal.screenHeight * 0.035),
          BlocBuilder<LoginCubit, LoginState>(
            builder: (context, state) {
              bool isLoading = false;
              if (state is LoginLoading) {
                isLoading = true;
              }
              return CustomFlatButton(
                isDisabled: false,
                btnColor: AppColors.appColor,
                textColor: Colors.white,
                onPress: () async {
                  if (formKey.currentState != null) {
                    if (formKey.currentState!.validate()) {
                      loginCubit.loginUser();
                    }
                  }
                },
                text: 'Submit',
                isLoading: isLoading,
              );
            },
          ),
        ],
      ),
    );
  }
}
