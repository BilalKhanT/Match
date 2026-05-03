import 'package:flutter/material.dart';
import 'package:superellipse_shape/superellipse_shape.dart';
import '../../core/global/app_global.dart';
import '../../core/utils/app_colors.dart';

class CustomTextField extends StatelessWidget {
  final ColorScheme colorScheme;
  final bool isDense;
  final bool isSearch;
  final bool isNumber;
  final bool isInside;
  final String hintText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool obscureText;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final FocusNode focusNode;
  final TextInputType? textInputType;
  final FormFieldValidator<String> validatorFunction;
  final Function(String)? onChanged;
  final Function(String)? onFieldSubmitted;
  final TextInputAction? textInputAction;
  final bool editable;
  const CustomTextField({
    super.key,
    required this.hintText,
    this.isDense = false,
    this.isSearch = false,
    this.isInside = false,
    this.isNumber = false,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.textInputType,
    required this.focusNode,
    required this.obscureText,
    required this.controller,
    required this.editable,
    required this.validatorFunction,
    this.onChanged,
    this.onFieldSubmitted,
    this.textInputAction,
    required this.colorScheme,
  });

  @override
  Widget build(BuildContext context) {
    return FormField<String>(
      initialValue: controller.text,
      validator: (_) => validatorFunction(controller.text),
      builder: (FormFieldState<String> field) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Material(
              color: isDense
                  ? colorScheme.primaryContainer
                  : colorScheme.surface,
              shape: SuperellipseShape(
                borderRadius: BorderRadius.circular(28.0),
                side: BorderSide(
                  color: field.hasError
                      ? AppColors.appColor
                      : isInside
                          ? Colors.transparent
                          : colorScheme.shadow,
                  width: 1,
                ),
              ),
              child: TextField(
                keyboardType:
                    isNumber ? TextInputType.phone : TextInputType.text,
                textInputAction: textInputAction,
                onChanged: (value) {
                  field.didChange(value);
                  onChanged?.call(value);
                },
                onSubmitted: onFieldSubmitted,
                obscureText: obscureText,
                readOnly: !editable,
                controller: controller,
                focusNode: focusNode,
                cursorColor: AppColors.appColor,
                textAlignVertical: TextAlignVertical.center,
                style: TextStyle(
                  fontFamily: 'InterRegular',
                  color: colorScheme.primary,
                  fontSize: AppGlobal.screenWidth * 0.035,
                ),
                decoration: InputDecoration(
                  isDense: true,
                  prefixIcon: prefixIcon,
                  suffixIcon: suffixIcon,
                  hintStyle: TextStyle(
                    fontFamily: 'InterRegular',
                    color: colorScheme.secondary,
                    fontSize: AppGlobal.screenWidth * 0.035,
                  ),
                  hintText: hintText,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: AppGlobal.screenWidth * 0.05,
                    vertical: AppGlobal.screenHeight * 0.01,
                  ),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                ),
              ),
            ),
            if (field.hasError)
              Padding(
                padding: EdgeInsets.only(
                  left: AppGlobal.screenWidth * 0.04,
                  top: AppGlobal.screenHeight * 0.005,
                ),
                child: Text(
                  field.errorText!,
                  style: TextStyle(
                    fontFamily: 'Regular',
                    color: AppColors.appColor,
                    fontSize: AppGlobal.screenWidth * 0.03,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
