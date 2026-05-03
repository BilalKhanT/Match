import 'package:Match/core/global/app_global.dart';
import 'package:Match/features/profile/presentation/widgets/theme_toggle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class MoreTab extends StatelessWidget {
  const MoreTab({
    super.key,
    this.isSettings = false,
    this.showSuffix = false,
    required this.icon,
    required this.text,
    required this.onTap,
  });
  final String icon;
  final bool isSettings;
  final String text;
  final bool showSuffix;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              SvgPicture.asset(
                icon,
                // ignore: deprecated_member_use
                color: colorScheme.secondary,
                height:
                isSettings ? AppGlobal.screenHeight * 0.027 : AppGlobal.screenHeight * 0.023,
              ),
              SizedBox(
                width: AppGlobal.screenWidth * 0.03,
              ),
              FittedBox(
                child: Text(
                  text,
                  style: TextStyle(
                    fontFamily: "Medium",
                    fontSize:
                    isSettings ? AppGlobal.screenWidth * 0.035 : AppGlobal.screenWidth * 0.03,
                    color: colorScheme.secondary,
                    fontWeight: FontWeight.w400,
                  ),
                  maxLines: 1,
                ),
              ),
            ],
          ),
          showSuffix ? const ThemeToggle() : const SizedBox.shrink()
        ],
      ),
    );
  }
}