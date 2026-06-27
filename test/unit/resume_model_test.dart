import 'package:flutter_test/flutter_test.dart';
import 'package:resume_ai/shared/models/personal_info.dart';
import 'package:resume_ai/shared/models/resume_model.dart';

void main() {
  group('ResumeModel', () {
    test('completionPercentage returns correct value for empty resume', () {
      final resume = ResumeModel.empty(id: '1', userId: 'guest');
      expect(resume.completionPercentage, 0);
    });

    test('completionPercentage increases with filled sections', () {
      final resume = ResumeModel.empty(id: '1', userId: 'guest').copyWith(
        personalInfo: const PersonalInfo(fullName: 'John', email: 'john@test.com'),
        summary: 'Experienced developer',
        skills: [],
      );
      expect(resume.completionPercentage, greaterThan(0));
    });

    test('plainTextContent includes key fields', () {
      final resume = ResumeModel.empty(id: '1', userId: 'guest').copyWith(
        personalInfo: const PersonalInfo(fullName: 'Jane Doe', jobTitle: 'Engineer'),
        summary: 'Professional summary',
      );
      expect(resume.plainTextContent, contains('Jane Doe'));
      expect(resume.plainTextContent, contains('Professional summary'));
    });
  });
}
