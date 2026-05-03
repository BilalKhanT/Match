import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:superellipse_shape/superellipse_shape.dart';
import '../../core/global/app_global.dart';
import '../../core/utils/app_colors.dart';

class NavBar extends StatelessWidget {
  const NavBar({required this.navigationShell, Key? key})
    : super(key: key ?? const ValueKey<String>('ScaffoldNavBar'));

  final StatefulNavigationShell navigationShell;

  static const _icons = [
    'assets/svgs/movie.svg',
    'assets/svgs/heart.svg',
    'assets/svgs/chat.svg',
    'assets/svgs/profile.svg',
  ];

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final iconSize = AppGlobal.screenWidth * 0.065;
    final indicatorSize = AppGlobal.screenWidth * 0.11;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, dynamic result) async {
        if (!didPop) {
          _onTap(context, 0);
        }
      },
      child: Scaffold(
        body: navigationShell,
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: colorScheme.surface,
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: EdgeInsets.symmetric(
                vertical: AppGlobal.screenHeight * 0.012,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(_icons.length, (index) {
                  final isActive = navigationShell.currentIndex == index;
                  return GestureDetector(
                    onTap: () => _onTap(context, index),
                    behavior: HitTestBehavior.opaque,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeInOut,
                      width: indicatorSize,
                      height: indicatorSize,
                      child: Material(
                        color: isActive
                            ? AppColors.appColor
                            : Colors.transparent,
                        shape: SuperellipseShape(
                          borderRadius: BorderRadius.circular(
                            indicatorSize * 0.65,
                          ),
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            _icons[index],
                            colorFilter: ColorFilter.mode(
                              isActive
                                  ? Colors.white
                                  : colorScheme.surfaceTint,
                              BlendMode.srcIn,
                            ),
                            height: iconSize,
                            width: iconSize,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _onTap(BuildContext context, int index) {
    navigationShell.goBranch(index, initialLocation: true);
  }
}
