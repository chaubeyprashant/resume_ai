import 'package:flutter/material.dart';

class AppRoutes {
  AppRoutes._();

  static const splash = '/';
  static const login = '/login';
  static const register = '/register';
  static const forgotPassword = '/forgot-password';
  static const dashboard = '/dashboard';
  static const resumeEditor = '/resume/:id';
  static const resumePreview = '/resume/:id/preview';
  static const templates = '/templates';
  static const coverLetter = '/cover-letter';
  static const atsChecker = '/ats-checker';
  static const jobAnalyzer = '/job-analyzer';
  static const settings = '/settings';
  static const interviewQuestions = '/interview-questions';
}

extension ResponsiveContext on BuildContext {
  bool get isMobile => MediaQuery.sizeOf(this).width < 600;
  bool get isTablet =>
      MediaQuery.sizeOf(this).width >= 600 &&
      MediaQuery.sizeOf(this).width < 1200;
  bool get isDesktop => MediaQuery.sizeOf(this).width >= 1200;

  double get contentMaxWidth {
    final width = MediaQuery.sizeOf(this).width;
    if (width >= 1200) return 1200;
    if (width >= 600) return 900;
    return width;
  }
}
