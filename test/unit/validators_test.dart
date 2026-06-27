import 'package:flutter_test/flutter_test.dart';
import 'package:resume_ai/core/utils/validators.dart';

void main() {
  group('Validators', () {
    test('email validator rejects invalid emails', () {
      expect(Validators.email('invalid'), isNotNull);
      expect(Validators.email('test@example.com'), isNull);
    });

    test('password validator requires minimum length', () {
      expect(Validators.password('short'), isNotNull);
      expect(Validators.password('longenough'), isNull);
    });

    test('sanitizePrompt trims and limits input', () {
      final result = Validators.sanitizePrompt('  hello world  ');
      expect(result, 'hello world');
    });
  });
}
