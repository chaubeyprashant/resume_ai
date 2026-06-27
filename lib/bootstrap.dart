import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:resume_ai/app.dart';
import 'package:resume_ai/core/config/env.dart';
import 'package:resume_ai/shared/services/hive_service.dart';
import 'package:resume_ai/shared/services/supabase_service.dart';

Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();

  final config = Env.load();
  await SupabaseService.initialize(config);
  final hiveService = await HiveService.init();

  runApp(
    ProviderScope(
      overrides: [
        hiveServiceProvider.overrideWithValue(hiveService),
      ],
      child: const ResumeAiApp(),
    ),
  );
}
