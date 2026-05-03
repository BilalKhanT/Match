import 'package:Match/core/global/app_global.dart';
import 'package:Match/core/local/preferences/secure_prefs.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/bloc_provider/theme_provider.dart';
import '../../../../core/utils/app_colors.dart';

class ThemeToggle extends StatelessWidget {
  const ThemeToggle({super.key});

  @override
  Widget build(BuildContext context) {
    final double switchWidth = AppGlobal.screenWidth * 0.1;
    final double switchHeight = AppGlobal.screenHeight * 0.023;
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;

    return Padding(
      padding: EdgeInsets.only(right: AppGlobal.screenWidth * 0.02),
      child: GestureDetector(
        onTap: () {
          if (isDark) {
            SecurePreferences.instance.setIsDarkMode(false);
          } else {
            SecurePreferences.instance.setIsDarkMode(true);
          }
          context.read<ThemeProvider>().toggleTheme();
        },
        child: Container(
          width: switchWidth,
          height: switchHeight,
          padding: EdgeInsets.symmetric(
            horizontal: AppGlobal.screenWidth * 0.005,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(switchHeight / 2),
            color: Theme.of(context).colorScheme.surface,
          ),
          child: AnimatedAlign(
            duration: const Duration(milliseconds: 50),
            alignment: isDark ? Alignment.centerRight : Alignment.centerLeft,
            child: Container(
              width: switchHeight - (AppGlobal.screenWidth * 0.01),
              height: switchHeight - (AppGlobal.screenWidth * 0.01),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isDark ? AppColors.appColor : Colors.grey,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
