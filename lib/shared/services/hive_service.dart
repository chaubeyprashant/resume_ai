import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:resume_ai/core/constants/app_constants.dart';

final hiveServiceProvider = Provider<HiveService>((ref) {
  throw UnimplementedError('HiveService must be overridden at bootstrap');
});

class HiveService {
  HiveService(this._resumesBox, this._settingsBox, this._aiUsageBox);

  final Box<Map> _resumesBox;
  final Box<Map> _settingsBox;
  final Box<dynamic> _aiUsageBox;

  static Future<HiveService> init() async {
    await Hive.initFlutter();
    final resumesBox = await Hive.openBox<Map>(AppConstants.hiveBoxResumes);
    final settingsBox = await Hive.openBox<Map>(AppConstants.hiveBoxSettings);
    final aiUsageBox = await Hive.openBox(AppConstants.hiveBoxAiUsage);
    return HiveService(resumesBox, settingsBox, aiUsageBox);
  }

  Box<Map> get resumesBox => _resumesBox;
  Box<Map> get settingsBox => _settingsBox;
  Box<dynamic> get aiUsageBox => _aiUsageBox;

  Future<void> saveResume(String id, Map<String, dynamic> data) async {
    await _resumesBox.put(id, data);
  }

  Map<String, dynamic>? getResume(String id) {
    final data = _resumesBox.get(id);
    if (data == null) return null;
    return Map<String, dynamic>.from(data);
  }

  List<Map<String, dynamic>> getAllResumes() {
    return _resumesBox.values
        .map((e) => Map<String, dynamic>.from(e))
        .toList();
  }

  Future<void> deleteResume(String id) async {
    await _resumesBox.delete(id);
  }

  Future<void> saveSettings(Map<String, dynamic> data) async {
    await _settingsBox.put('settings', data);
  }

  Map<String, dynamic>? getSettings() {
    final data = _settingsBox.get('settings');
    if (data == null) return null;
    return Map<String, dynamic>.from(data);
  }

  int getAiUsageToday() => _aiUsageBox.get('count', defaultValue: 0) as int;

  Future<void> incrementAiUsage() async {
    await _aiUsageBox.put('count', getAiUsageToday() + 1);
  }

  Future<void> resetAiUsageIfNeeded() async {
    final lastReset = _aiUsageBox.get('lastReset') as String?;
    final today = DateTime.now().toIso8601String().substring(0, 10);
    if (lastReset != today) {
      await _aiUsageBox.put('count', 0);
      await _aiUsageBox.put('lastReset', today);
    }
  }
}
