import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:resume_ai/shared/services/supabase_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final isGuestProvider = StateProvider<bool>((_) => false);

final authStateProvider = StreamProvider<User?>((ref) {
  final supabase = ref.watch(supabaseServiceProvider);
  return supabase.authStateChanges.map((event) => event.session?.user);
});

final currentUserIdProvider = Provider<String>((ref) {
  final isGuest = ref.watch(isGuestProvider);
  if (isGuest) return 'guest';
  final user = ref.watch(authStateProvider).valueOrNull;
  return user?.id ?? 'guest';
});

class AuthNotifier extends StateNotifier<AsyncValue<void>> {
  AuthNotifier(this._supabaseService, this._ref) : super(const AsyncData(null));

  final SupabaseService _supabaseService;
  final Ref _ref;

  Future<void> signInWithEmail(String email, String password) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      _ref.read(isGuestProvider.notifier).state = false;
      await _supabaseService.signInWithEmail(email, password);
    });
  }

  Future<void> signUpWithEmail(String email, String password) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      _ref.read(isGuestProvider.notifier).state = false;
      await _supabaseService.signUpWithEmail(email, password);
    });
  }

  Future<void> signInWithGoogle() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      _ref.read(isGuestProvider.notifier).state = false;
      final client = _supabaseService.client;
      if (client == null) throw Exception('Supabase not configured');
      final googleSignIn = GoogleSignIn();
      final googleUser = await googleSignIn.signIn();
      if (googleUser == null) return;
      final googleAuth = await googleUser.authentication;
      final idToken = googleAuth.idToken;
      final accessToken = googleAuth.accessToken;
      if (idToken == null || accessToken == null) {
        throw Exception('Missing Google auth tokens');
      }
      await client.auth.signInWithIdToken(
        provider: OAuthProvider.google,
        idToken: idToken,
        accessToken: accessToken,
      );
    });
  }

  Future<void> continueAsGuest() async {
    _ref.read(isGuestProvider.notifier).state = true;
    try {
      await _supabaseService.signInAnonymously();
    } catch (_) {
      // Offline guest mode still works locally.
    }
  }

  Future<void> resetPassword(String email) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await _supabaseService.resetPassword(email);
    });
  }

  Future<void> signOut() async {
    _ref.read(isGuestProvider.notifier).state = false;
    await _supabaseService.signOut();
  }
}

final authNotifierProvider =
    StateNotifierProvider<AuthNotifier, AsyncValue<void>>((ref) {
  return AuthNotifier(ref.watch(supabaseServiceProvider), ref);
});