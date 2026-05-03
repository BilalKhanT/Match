import 'package:Match/features/onboarding/presentation/widgets/movie_poster.dart';
import 'package:Match/features/onboarding/presentation/widgets/services_policy.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/global/app_global.dart';
import '../../../core/route/route_names.dart';
import '../../../core/utils/app_colors.dart';
import '../../widgets/cstm_flat_btn.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            SizedBox(height: AppGlobal.screenHeight * 0.1),

            MoviePoster(colorScheme: colorScheme),

            SizedBox(height: AppGlobal.screenHeight * 0.05),

            Text(
              'CONGRATULATIONS',
              style: TextStyle(
                letterSpacing: 2,
                fontFamily: 'SemiBold',
                fontSize: AppGlobal.screenWidth * 0.035,
                color: AppColors.appColor,
              ),
            ),

            SizedBox(height: AppGlobal.screenHeight * 0.02),

            Text(
              'It\'s a match, Mate!!',
              style: TextStyle(
                fontFamily: 'Bold',
                fontSize: AppGlobal.screenWidth * 0.065,
                color: colorScheme.primary,
              ),
            ),

            SizedBox(height: AppGlobal.screenHeight * 0.02),

            Text(
              'Find a perfect movie with each other',
              style: TextStyle(
                fontFamily: 'Medium',
                fontSize: AppGlobal.screenWidth * 0.035,
                color: colorScheme.secondary,
              ),
            ),

            SizedBox(height: AppGlobal.screenHeight * 0.1),

            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppGlobal.screenWidth * 0.15,
              ),
              child: CustomFlatButton(
                btnColor: AppColors.appColor,
                textColor: AppColors.primaryBtnTextColor,
                onPress: () => context.go(RouteNames.loginRoute),
                text: 'Get Started',
                isLoading: false,
                isDisabled: false,
              ),
            ),

            SizedBox(height: AppGlobal.screenHeight * 0.1),

            ServicesPolicy(colorScheme: colorScheme),
          ],
        ),
      ),
    );
  }
}
