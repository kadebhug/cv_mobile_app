import 'package:flutter_test/flutter_test.dart';
import 'package:cv_app/shared/models/resume_models.dart';

void main() {
  group('Skills Debug Tests', () {
    test('Skill model creation and properties', () {
      final skill = Skill(
        id: 'test-id',
        resumeId: 'resume-id',
        name: 'Flutter',
        category: 'Technical Skills',
        proficiencyLevel: 4,
        orderIndex: 0,
      );

      expect(skill.id, equals('test-id'));
      expect(skill.name, equals('Flutter'));
      expect(skill.category, equals('Technical Skills'));
      expect(skill.proficiencyLevel, equals(4));
      expect(skill.proficiencyText, equals('Advanced'));
    });

    test('Skill copyWith functionality', () {
      final originalSkill = Skill(
        id: 'test-id',
        resumeId: 'resume-id',
        name: 'Flutter',
        category: 'Technical Skills',
        proficiencyLevel: 4,
        orderIndex: 0,
      );

      final updatedSkill = originalSkill.copyWith(
        proficiencyLevel: 5,
        name: 'Dart',
      );

      expect(updatedSkill.id, equals('test-id'));
      expect(updatedSkill.name, equals('Dart'));
      expect(updatedSkill.proficiencyLevel, equals(5));
      expect(updatedSkill.proficiencyText, equals('Expert'));
      expect(updatedSkill.category, equals('Technical Skills')); // unchanged
    });

    test('Skill proficiency text mapping', () {
      expect(Skill(
        id: '1',
        resumeId: 'resume',
        name: 'Test',
        category: 'Test',
        proficiencyLevel: 1,
        orderIndex: 0,
      ).proficiencyText, equals('Beginner'));

      expect(Skill(
        id: '2',
        resumeId: 'resume',
        name: 'Test',
        category: 'Test',
        proficiencyLevel: 2,
        orderIndex: 0,
      ).proficiencyText, equals('Elementary'));

      expect(Skill(
        id: '3',
        resumeId: 'resume',
        name: 'Test',
        category: 'Test',
        proficiencyLevel: 3,
        orderIndex: 0,
      ).proficiencyText, equals('Intermediate'));

      expect(Skill(
        id: '4',
        resumeId: 'resume',
        name: 'Test',
        category: 'Test',
        proficiencyLevel: 4,
        orderIndex: 0,
      ).proficiencyText, equals('Advanced'));

      expect(Skill(
        id: '5',
        resumeId: 'resume',
        name: 'Test',
        category: 'Test',
        proficiencyLevel: 5,
        orderIndex: 0,
      ).proficiencyText, equals('Expert'));
    });
  });
} 