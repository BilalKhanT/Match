import 'package:Match/core/global/app_global.dart';
import 'package:Match/core/local/preferences/secure_prefs.dart';
import 'package:Match/features/profile/presentation/widgets/more_tab.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import '../../../core/route/route_names.dart';
import '../../../core/utils/app_colors.dart';
import '../../widgets/cstm_divider.dart';
import 'widgets/cstm_app_bar.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              CustomAppBar(svgPath: 'assets/svgs/settings.svg', onPress: () {}),
              SizedBox(height: AppGlobal.screenHeight * 0.015),
              Container(
                padding: EdgeInsets.all(AppGlobal.screenHeight * 0.015),
                decoration: const BoxDecoration(color: AppColors.appColor),
                child: GestureDetector(
                  onTap: () {
                    // context.push(RouteNames.scanDiscoverRoute);
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      vertical: AppGlobal.screenHeight * 0.017,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: colorScheme.primaryContainer,
                    ),
                    child: Center(
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: <Widget>[
                              SvgPicture.asset(
                                "assets/svgs/scan.svg",
                                // ignore: deprecated_member_use
                                color: AppColors.appColor,
                              ),
                              SizedBox(width: AppGlobal.screenWidth * 0.02),
                              Text(
                                'Match',
                                style: TextStyle(
                                  letterSpacing: 0.3,
                                  fontFamily: 'Bold',
                                  color: AppColors.appColor,
                                  fontWeight: FontWeight.w600,
                                  fontSize: AppGlobal.screenWidth * 0.04,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: AppGlobal.screenHeight * 0.005),
                          Text(
                            "Everything You Need, One App",
                            style: TextStyle(
                              fontFamily: 'Font',
                              color: colorScheme.secondary,
                              fontWeight: FontWeight.w400,
                              fontSize: AppGlobal.screenWidth * 0.03,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: AppGlobal.screenHeight * 0.02),
              Container(
                margin: EdgeInsets.symmetric(
                  horizontal: AppGlobal.screenWidth * 0.035,
                ),
                padding: EdgeInsets.symmetric(
                  vertical: AppGlobal.screenHeight * 0.017,
                  horizontal: AppGlobal.screenWidth * 0.025,
                ),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    MoreTab(
                      text: "Profile",
                      icon: "assets/svgs/profile.svg",
                      onTap: () {},
                    ),
                    const CustomDivider(),
                    MoreTab(
                      showSuffix: true,
                      text: "Dark Mode",
                      icon: "assets/svgs/theme.svg",
                      onTap: () {},
                    ),
                    const CustomDivider(),
                    MoreTab(
                      text: "Preferences",
                      icon: "assets/svgs/map.svg",
                      onTap: () {},
                    ),
                    const CustomDivider(),
                    MoreTab(
                      text: "Friends",
                      icon: "assets/svgs/savedGym.svg",
                      onTap: () {
                        // context.read<SavedGymCubit>().loadSavedGyms();
                        // context.push(RouteNames.savedGymRoute);
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: AppGlobal.screenHeight * 0.02),
              Container(
                margin: EdgeInsets.symmetric(
                  horizontal: AppGlobal.screenWidth * 0.035,
                ),
                padding: EdgeInsets.symmetric(
                  vertical: AppGlobal.screenHeight * 0.017,
                  horizontal: AppGlobal.screenWidth * 0.025,
                ),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    MoreTab(
                      text: "Feedback",
                      icon: "assets/svgs/feedback.svg",
                      onTap: () {
                        // context.read<FeedbackCubit>().emitInitial();
                        // context.push(RouteNames.feedbackRoute);
                      },
                    ),
                    const CustomDivider(),
                    MoreTab(
                      text: "Rate Us",
                      icon: "assets/svgs/rateUs.svg",
                      onTap: () async {
                        // if (Platform.isIOS) {
                        //   const url =
                        //       'https://apps.apple.com/app/id389801252?action=write-review';
                        //   if (await canLaunchUrl(Uri.parse(url))) {
                        //     await launchUrl(Uri.parse(url),
                        //         mode: LaunchMode.externalApplication);
                        //   }
                        // } else if (Platform.isAndroid) {
                        //   const url =
                        //       'market://details?id=com.instagram.android';
                        //   if (await canLaunchUrl(Uri.parse(url))) {
                        //     await launchUrl(Uri.parse(url),
                        //         mode: LaunchMode.externalApplication);
                        //   } else {
                        //     const fallbackUrl =
                        //         'https://play.google.com/store/apps/details?id=com.instagram.android';
                        //     await launchUrl(Uri.parse(fallbackUrl),
                        //         mode: LaunchMode.externalApplication);
                        //   }
                        // }
                      },
                    ),
                    const CustomDivider(),
                    MoreTab(
                      text: "Terms of Use",
                      icon: "assets/svgs/terms.svg",
                      onTap: () async {
                        // const url =
                        //     'https://oculastatic.web.app/terms_conditions.html';
                        // Uri tcLaunchUrl = Uri.parse(
                        //   url,
                        // );
                        // if (await canLaunchUrl(tcLaunchUrl)) {
                        //   await launchUrl(tcLaunchUrl);
                        // }
                      },
                    ),
                    const CustomDivider(),
                    MoreTab(
                      text: "Privacy Policy",
                      icon: "assets/svgs/premium.svg",
                      onTap: () {
                        // sharedPrefs.subscription == ''
                        //     ? context
                        //     .read<SubscriptionCubit>()
                        //     .emitInitial(false, false)
                        //     : sharedPrefs.subscription == 'month'
                        //     ? context
                        //     .read<SubscriptionCubit>()
                        //     .emitInitial(true, false)
                        //     : context
                        //     .read<SubscriptionCubit>()
                        //     .emitInitial(false, true);
                        // context.push(RouteNames.subscriptionRoute);
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: AppGlobal.screenHeight * 0.02),
              Container(
                margin: EdgeInsets.symmetric(
                  horizontal: AppGlobal.screenWidth * 0.035,
                ),
                padding: EdgeInsets.symmetric(
                  vertical: AppGlobal.screenHeight * 0.017,
                  horizontal: AppGlobal.screenWidth * 0.025,
                ),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: MoreTab(
                  text: "Logout",
                  icon: "assets/svgs/logout.svg",
                  onTap: () {
                    SecurePreferences.instance.setIsLoggedIn(false);
                    context.go(RouteNames.loginRoute);
                  },
                ),
              ),
              SizedBox(height: AppGlobal.screenHeight * 0.02),
              Container(
                alignment: Alignment.center,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Version 1.0.0 - ${DateTime.now().year}",
                      style: TextStyle(
                        fontSize: AppGlobal.screenWidth * 0.025,
                        color: colorScheme.secondary,
                        fontFamily: 'Medium',
                      ),
                    ),
                    Text(
                      "BridgeFrame All Rights Reserved.",
                      style: TextStyle(
                        color: colorScheme.secondary,
                        fontSize: AppGlobal.screenWidth * 0.025,
                        fontFamily: 'Medium',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
