import 'package:Match/features/sign_up/logic/sign_up_cubit.dart';
import 'package:Match/features/sign_up/logic/sign_up_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/global/app_global.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../login/logic/password_toggle_cubit.dart';
import '../../../login/logic/password_toggle_state.dart';
import '../../../widgets/cstm_flat_btn.dart';
import '../../../widgets/cstm_text_field.dart';

class SignUpForm extends StatelessWidget {
  final ColorScheme colorScheme;
  const SignUpForm({
    super.key,
    required this.colorScheme,
  });

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    final signUpCubit = context.read<SignUpCubit>();
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            'Name',
            style: TextStyle(
              fontFamily: 'Medium',
              color: colorScheme.primary,
              fontSize: AppGlobal.screenWidth * 0.035,
            ),
          ),
          SizedBox(height: AppGlobal.screenHeight * 0.01),
          CustomTextField(
            colorScheme: colorScheme,
            prefixIcon: Icon(
              Icons.person_outline_rounded,
              color: AppColors.appColor,
            ),
            hintText: 'Enter your name',
            focusNode: signUpCubit.nameFocusNode,
            obscureText: false,
            controller: signUpCubit.nameController,
            editable: true,
            textInputAction: TextInputAction.next,
            onFieldSubmitted: (_) {
              signUpCubit.emailFocusNode.requestFocus();
            },
            validatorFunction: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Name is required';
              }
              if (value.trim().length < 2) {
                return 'Name must be at least 2 characters';
              }
              return null;
            },
          ),
          SizedBox(height: AppGlobal.screenHeight * 0.015),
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
            focusNode: signUpCubit.emailFocusNode,
            obscureText: false,
            controller: signUpCubit.emailController,
            editable: true,
            textInputAction: TextInputAction.next,
            onFieldSubmitted: (_) {
              signUpCubit.passFocusNode.requestFocus();
            },
            validatorFunction: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Email is required';
              }
              final emailRegex = RegExp(r'^[\w.-]+@[\w.-]+\.\w{2,}$');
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
                focusNode: signUpCubit.passFocusNode,
                obscureText: context.read<PassToggleCubit>().passwordHidden,
                controller: signUpCubit.passController,
                editable: true,
                textInputAction: TextInputAction.next,
                onFieldSubmitted: (_) {
                  signUpCubit.confirmPassFocusNode.requestFocus();
                },
                validatorFunction: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Password is required';
                  }
                  if (value.length < 6) {
                    return 'Password must be at least 6 characters';
                  }
                  return null;
                },
              );
            },
          ),
          SizedBox(height: AppGlobal.screenHeight * 0.015),
          Text(
            'Confirm Password',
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
                      .toggleConfirmPasswordVisibility(),
                  icon: context.read<PassToggleCubit>().confirmPasswordHidden
                      ? Icon(Icons.visibility_off, color: AppColors.appColor)
                      : Icon(Icons.visibility, color: AppColors.appColor),
                ),
                hintText: 'Confirm your password',
                focusNode: signUpCubit.confirmPassFocusNode,
                obscureText:
                    context.read<PassToggleCubit>().confirmPasswordHidden,
                controller: signUpCubit.confirmPassController,
                editable: true,
                textInputAction: TextInputAction.done,
                validatorFunction: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Confirm password is required';
                  }
                  if (value != signUpCubit.passController.text) {
                    return 'Passwords do not match';
                  }
                  return null;
                },
              );
            },
          ),
          SizedBox(height: AppGlobal.screenHeight * 0.035),
          BlocBuilder<SignUpCubit, SignUpState>(
            builder: (context, state) {
              bool isLoading = state is SignUpLoading;
              return CustomFlatButton(
                isDisabled: false,
                btnColor: AppColors.appColor,
                textColor: Colors.white,
                onPress: () {
                  if (formKey.currentState != null) {
                    if (formKey.currentState!.validate()) {
                      signUpCubit.initiateSignUp();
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
