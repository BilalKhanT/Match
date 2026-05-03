import 'package:Match/core/global/app_global.dart';
import 'package:Match/features/forgot_password/logic/forgot_pass_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../login/logic/password_toggle_cubit.dart';
import '../../../login/logic/password_toggle_state.dart';
import '../../../widgets/cstm_text_field.dart';

class SetPassCard extends StatelessWidget {
  final ColorScheme colorScheme;
  final ForgotPassCubit cubit;
  const SetPassCard({
    super.key,
    required this.colorScheme,
    required this.cubit,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PassToggleCubit(),
      child: Container(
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
              'Create New Password',
              style: TextStyle(
                fontFamily: 'SemiBold',
                color: colorScheme.primary,
                fontSize: AppGlobal.screenWidth * 0.045,
              ),
            ),
            SizedBox(height: AppGlobal.screenHeight * 0.005),
            Text(
              'Please enter a password and ensure it is unique',
              style: TextStyle(
                fontFamily: 'Medium',
                color: colorScheme.secondary,
                fontSize: AppGlobal.screenWidth * 0.032,
              ),
            ),
            SizedBox(height: AppGlobal.screenHeight * 0.03),
            BlocBuilder<PassToggleCubit, PassToggleState>(
              builder: (context, state) {
                return CustomTextField(
                  isInside: true,
                  colorScheme: colorScheme,
                  prefixIcon: Icon(
                    Icons.lock_outline,
                    color: colorScheme.tertiary,
                  ),
                  suffixIcon: IconButton(
                    onPressed: () => context
                        .read<PassToggleCubit>()
                        .togglePasswordVisibility(),
                    icon: context.read<PassToggleCubit>().passwordHidden
                        ? Icon(
                            Icons.visibility_off,
                            color: colorScheme.tertiary,
                          )
                        : Icon(Icons.visibility, color: colorScheme.tertiary),
                  ),
                  hintText: 'Enter password',
                  focusNode: cubit.passFocusNode,
                  obscureText: context.read<PassToggleCubit>().passwordHidden,
                  controller: cubit.passController,
                  editable: true,
                  validatorFunction: (value) {
                    if (value == null || value.trim().isEmpty) {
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
            BlocBuilder<PassToggleCubit, PassToggleState>(
              builder: (context, state) {
                return CustomTextField(
                  isInside: true,
                  colorScheme: colorScheme,
                  prefixIcon: Icon(
                    Icons.lock_outline,
                    color: colorScheme.tertiary,
                  ),
                  suffixIcon: IconButton(
                    onPressed: () => context
                        .read<PassToggleCubit>()
                        .toggleConfirmPasswordVisibility(),
                    icon: context.read<PassToggleCubit>().confirmPasswordHidden
                        ? Icon(
                            Icons.visibility_off,
                            color: colorScheme.tertiary,
                          )
                        : Icon(Icons.visibility, color: colorScheme.tertiary),
                  ),
                  hintText: 'Confirm password',
                  focusNode: cubit.confirmPassFocusNode,
                  obscureText: context
                      .read<PassToggleCubit>()
                      .confirmPasswordHidden,
                  controller: cubit.confirmPassController,
                  editable: true,
                  validatorFunction: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Confirm password is required';
                    }
                    if (value != cubit.passController.text) {
                      return 'Passwords do not match';
                    }
                    return null;
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
