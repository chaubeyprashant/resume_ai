import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:resume_ai/core/config/app_config.dart';
import 'package:resume_ai/core/config/env.dart';
import 'package:resume_ai/core/constants/app_constants.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final appConfigProvider = Provider<AppConfig>((_) => Env.load());

final secureStorageProvider = Provider<FlutterSecureStorage>(
  (_) => const FlutterSecureStorage(),
);

final supabaseClientProvider = Provider<SupabaseClient?>((ref) {
  try {
    return Supabase.instance.client;
  } catch (_) {
    return null;
  }
});

class SupabaseService {
  SupabaseService(this._client);

  final SupabaseClient? _client;

  static Future<void> initialize(AppConfig config) async {
    if (config.supabaseUrl.isEmpty || config.supabaseAnonKey.isEmpty) return;
    await Supabase.initialize(
      url: config.supabaseUrl,
      anonKey: config.supabaseAnonKey,
    );
  }

  SupabaseClient? get client => _client;

  User? get currentUser => _client?.auth.currentUser;

  Stream<AuthState> get authStateChanges =>
      _client?.auth.onAuthStateChange ?? const Stream.empty();

  Future<AuthResponse> signInWithEmail(String email, String password) {
    final client = _client;
    if (client == null) throw const AuthException('Supabase not configured');
    return client.auth.signInWithPassword(email: email, password: password);
  }

  Future<AuthResponse> signUpWithEmail(String email, String password) {
    final client = _client;
    if (client == null) throw const AuthException('Supabase not configured');
    return client.auth.signUp(email: email, password: password);
  }

  Future<void> signInAnonymously() async {
    final client = _client;
    if (client == null) return;
    await client.auth.signInAnonymously();
  }

  Future<void> signOut() async {
    final client = _client;
    if (client == null) return;
    await client.auth.signOut();
  }

  Future<void> resetPassword(String email) {
    final client = _client;
    if (client == null) throw const AuthException('Supabase not configured');
    return client.auth.resetPasswordForEmail(email);
  }

  Future<void> deleteAccount() async {
    final client = _client;
    if (client == null) return;
    final user = currentUser;
    if (user == null) return;
    await client.from('profiles').delete().eq('id', user.id);
    await signOut();
  }

  Future<void> upsertProfile(Map<String, dynamic> profile) async {
    final client = _client;
    if (client == null) return;
    await client.from('profiles').upsert(profile);
  }

  Future<List<Map<String, dynamic>>> fetchRemoteResumes(String userId) async {
    final client = _client;
    if (client == null) return [];
    final response = await client
        .from('resumes')
        .select()
        .eq('user_id', userId)
        .order('updated_at', ascending: false);
    return List<Map<String, dynamic>>.from(response);
  }

  Future<void> upsertResume(Map<String, dynamic> resume) async {
    final client = _client;
    if (client == null) return;
    await client.from('resumes').upsert(resume);
  }

  Future<void> deleteRemoteResume(String id) async {
    final client = _client;
    if (client == null) return;
    await client.from('resumes').delete().eq('id', id);
  }
}

final supabaseServiceProvider = Provider<SupabaseService>((ref) {
  return SupabaseService(ref.watch(supabaseClientProvider));
});

class SecureConfigService {
  SecureConfigService(this._storage, this._envConfig);

  final FlutterSecureStorage _storage;
  final AppConfig _envConfig;

  Future<String> getGeminiApiKey() async {
    final stored = await _storage.read(key: AppConstants.secureKeyGemini);
    return stored ?? _envConfig.geminiApiKey;
  }

  Future<void> saveGeminiApiKey(String key) {
    return _storage.write(key: AppConstants.secureKeyGemini, value: key);
  }
}

final secureConfigServiceProvider = Provider<SecureConfigService>((ref) {
  return SecureConfigService(
    ref.watch(secureStorageProvider),
    ref.watch(appConfigProvider),
  );
});
