import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/auth/presentation/screens/onboarding_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/signup_screen.dart';
import '../../features/dashboard/presentation/dashboard_shell.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/resume_builder/presentation/screens/resume_screen.dart';
import '../../features/resume_builder/presentation/screens/resume_builder_screen.dart';
import '../../features/resume_builder/presentation/screens/resume_preview_screen.dart';
import '../../features/ai_tools/presentation/screens/bullet_improver_screen.dart';
import '../../features/ai_tools/presentation/screens/ats_checker_screen.dart';
import '../../features/ai_tools/presentation/screens/pitch_generator_screen.dart';
import '../../features/interview/presentation/screens/practice_screen.dart';
import '../../features/jobs/presentation/screens/jobs_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

final goRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingScreen(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/signup',
      builder: (context, state) => const SignupScreen(),
    ),
    GoRoute(
      path: '/resume/builder',
      builder: (context, state) => const ResumeBuilderScreen(),
    ),
    GoRoute(
      path: '/resume/preview',
      builder: (context, state) => const ResumePreviewScreen(),
    ),
    GoRoute(
      path: '/ai/bullet',
      builder: (context, state) => const BulletImproverScreen(),
    ),
    GoRoute(
      path: '/ai/ats',
      builder: (context, state) => const AtsCheckerScreen(),
    ),
    GoRoute(
      path: '/ai/pitch',
      builder: (context, state) => const PitchGeneratorScreen(),
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return DashboardShell(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home',
              builder: (context, state) => const HomeScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/resume',
              builder: (context, state) => const ResumeScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/practice',
              builder: (context, state) => const PracticeScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/jobs',
              builder: (context, state) => const JobsScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              builder: (context, state) => const ProfileScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);
