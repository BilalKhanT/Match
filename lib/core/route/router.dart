import 'package:Match/core/route/route_names.dart';
import 'package:Match/features/chat/presentation/chat_view.dart';
import 'package:Match/features/forgot_password/presentation/forgot_pass_view.dart';
import 'package:Match/features/profile/presentation/profile_view.dart';
import 'package:Match/features/sign_up/presentation/sign_up_view.dart';
import 'package:Match/features/watch_list/presentation/watch_list_view.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/home/presentation/home_view.dart';
import '../../features/login/presentation/login_view.dart';
import '../../features/onboarding/presentation/onboarding_view.dart';
import '../../features/widgets/cstm_nav_bar.dart';
import '../local/preferences/secure_prefs.dart';

final navigatorKey = GlobalKey<NavigatorState>();
final _shellHomeNavigatorKey = GlobalKey<NavigatorState>();
final _shellWatchListNavigatorKey = GlobalKey<NavigatorState>();
final _shellChatNavigatorKey = GlobalKey<NavigatorState>();
final _shellProfileNavigatorKey = GlobalKey<NavigatorState>();

final router = GoRouter(
  navigatorKey: navigatorKey,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          NavBar(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          navigatorKey: _shellHomeNavigatorKey,
          routes: <RouteBase>[
            GoRoute(
              path: RouteNames.homeRoute,
              pageBuilder: (context, state) =>
                  const MaterialPage(child: HomeView()),
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: _shellWatchListNavigatorKey,
          routes: <RouteBase>[
            GoRoute(
              path: RouteNames.watchListRoute,
              pageBuilder: (context, state) =>
                  const MaterialPage(child: WatchListView()),
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: _shellChatNavigatorKey,
          routes: <RouteBase>[
            GoRoute(
              path: RouteNames.chatRoute,
              pageBuilder: (context, state) =>
              const MaterialPage(child: ChatView()),
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: _shellProfileNavigatorKey,
          routes: <RouteBase>[
            GoRoute(
              path: RouteNames.profileRoute,
              pageBuilder: (context, state) =>
                  const MaterialPage(child: ProfileView()),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      parentNavigatorKey: navigatorKey,
      path: RouteNames.onBoardingRoute,
      builder: (context, state) {
        return const OnboardingView();
      },
    ),
    GoRoute(
      parentNavigatorKey: navigatorKey,
      path: RouteNames.loginRoute,
      builder: (context, state) {
        return const LoginView();
      },
    ),
    GoRoute(
      parentNavigatorKey: navigatorKey,
      path: RouteNames.signUpRoute,
      builder: (context, state) {
        return const SignUpView();
      },
    ),
    GoRoute(
      parentNavigatorKey: navigatorKey,
      path: RouteNames.forgotPasswordRoute,
      builder: (context, state) {
        final String email = state.extra as String;
        return ForgotPassView(email: email);
      },
    ),
  ],
  initialLocation: SecurePreferences.instance.isLoggedIn
      ? RouteNames.homeRoute
      : RouteNames.onBoardingRoute,
);
