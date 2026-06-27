import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:resume_ai/core/router/routes.dart';
import 'package:resume_ai/features/ai/presentation/screens/ats_checker_screen.dart';
import 'package:resume_ai/features/ai/presentation/screens/cover_letter_screen.dart';
import 'package:resume_ai/features/ai/presentation/screens/interview_questions_screen.dart';
import 'package:resume_ai/features/ai/presentation/screens/job_analyzer_screen.dart';
import 'package:resume_ai/features/authentication/presentation/providers/auth_provider.dart';
import 'package:resume_ai/features/authentication/presentation/screens/forgot_password_screen.dart';
import 'package:resume_ai/features/authentication/presentation/screens/login_screen.dart';
import 'package:resume_ai/features/authentication/presentation/screens/register_screen.dart';
import 'package:resume_ai/features/authentication/presentation/screens/splash_screen.dart';
import 'package:resume_ai/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:resume_ai/features/resume/presentation/screens/resume_editor_screen.dart';
import 'package:resume_ai/features/resume/presentation/screens/resume_preview_screen.dart';
import 'package:resume_ai/features/settings/presentation/screens/settings_screen.dart';
import 'package:resume_ai/features/templates/presentation/screens/templates_screen.dart';
import 'package:resume_ai/shared/services/supabase_service.dart';

final authRefreshStreamProvider = Provider<Stream<dynamic>>((ref) {
  final config = ref.watch(appConfigProvider);
  if (config.supabaseUrl.isEmpty) {
    return Stream.value(null);
  }
  return ref.watch(supabaseServiceProvider).authStateChanges;
});

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);

  return GoRouter(
    initialLocation: AppRoutes.splash,
    refreshListenable: GoRouterRefreshStream(
      ref.watch(authRefreshStreamProvider),
    ),
    redirect: (context, state) {
      final isLoggedIn = authState.valueOrNull != null;
      final isGuest = ref.read(isGuestProvider);
      final isAuthRoute = state.matchedLocation == AppRoutes.login ||
          state.matchedLocation == AppRoutes.register ||
          state.matchedLocation == AppRoutes.forgotPassword;
      final isSplash = state.matchedLocation == AppRoutes.splash;

      if (isSplash) return null;
      if (!isLoggedIn && !isGuest && !isAuthRoute) return AppRoutes.login;
      if ((isLoggedIn || isGuest) && isAuthRoute) return AppRoutes.dashboard;
      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (_, __) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (_, __) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (_, __) => const RegisterScreen(),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        builder: (_, __) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: AppRoutes.dashboard,
        builder: (_, __) => const DashboardScreen(),
      ),
      GoRoute(
        path: AppRoutes.templates,
        builder: (_, __) => const TemplatesScreen(),
      ),
      GoRoute(
        path: AppRoutes.coverLetter,
        builder: (_, __) => const CoverLetterScreen(),
      ),
      GoRoute(
        path: AppRoutes.atsChecker,
        builder: (_, __) => const AtsCheckerScreen(),
      ),
      GoRoute(
        path: AppRoutes.jobAnalyzer,
        builder: (_, __) => const JobAnalyzerScreen(),
      ),
      GoRoute(
        path: AppRoutes.interviewQuestions,
        builder: (_, __) => const InterviewQuestionsScreen(),
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (_, __) => const SettingsScreen(),
      ),
      GoRoute(
        path: AppRoutes.resumeEditor,
        builder: (_, state) => ResumeEditorScreen(
          resumeId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: AppRoutes.resumePreview,
        builder: (_, state) => ResumePreviewScreen(
          resumeId: state.pathParameters['id']!,
        ),
      ),
    ],
  );
});

class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    _subscription = stream.listen((_) => notifyListeners());
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
