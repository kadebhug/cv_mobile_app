import 'package:flutter_test/flutter_test.dart';
import 'package:cv_app/shared/models/resume_models.dart';

void main() {
  group('Skills Mock Tests', () {
    test('should create skill with correct data', () {
      // Arrange & Act
      final skill = Skill(
        id: 'test-id',
        resumeId: 'resume-1',
        name: 'Flutter',
        category: 'Technical Skills',
        proficiencyLevel: 4,
        orderIndex: 0,
      );

      // Assert
      expect(skill.id, 'test-id');
      expect(skill.resumeId, 'resume-1');
      expect(skill.name, 'Flutter');
      expect(skill.category, 'Technical Skills');
      expect(skill.proficiencyLevel, 4);
      expect(skill.orderIndex, 0);
      expect(skill.proficiencyText, 'Advanced');
    });

    test('should copy skill with new values', () {
      // Arrange
      final originalSkill = Skill(
        id: 'test-id',
        resumeId: 'resume-1',
        name: 'Flutter',
        category: 'Technical Skills',
        proficiencyLevel: 4,
        orderIndex: 0,
      );

      // Act
      final copiedSkill = originalSkill.copyWith(
        name: 'Dart',
        proficiencyLevel: 5,
        orderIndex: 1,
      );

      // Assert
      expect(copiedSkill.id, 'test-id'); // unchanged
      expect(copiedSkill.resumeId, 'resume-1'); // unchanged
      expect(copiedSkill.name, 'Dart'); // changed
      expect(copiedSkill.category, 'Technical Skills'); // unchanged
      expect(copiedSkill.proficiencyLevel, 5); // changed
      expect(copiedSkill.orderIndex, 1); // changed
      expect(copiedSkill.proficiencyText, 'Expert');
    });

    test('should filter skills by category', () {
      // Arrange
      final skills = [
        Skill(
          id: '1',
          resumeId: 'resume-1',
          name: 'Flutter',
          category: 'Technical Skills',
          proficiencyLevel: 4,
          orderIndex: 0,
        ),
        Skill(
          id: '2',
          resumeId: 'resume-1',
          name: 'Leadership',
          category: 'Soft Skills',
          proficiencyLevel: 3,
          orderIndex: 1,
        ),
        Skill(
          id: '3',
          resumeId: 'resume-1',
          name: 'Dart',
          category: 'Technical Skills',
          proficiencyLevel: 5,
          orderIndex: 2,
        ),
      ];

      // Act
      final technicalSkills = skills.where((s) => s.category == 'Technical Skills').toList();
      final softSkills = skills.where((s) => s.category == 'Soft Skills').toList();

      // Assert
      expect(technicalSkills.length, 2);
      expect(softSkills.length, 1);
      expect(technicalSkills.map((s) => s.name).toList(), containsAll(['Flutter', 'Dart']));
      expect(softSkills.first.name, 'Leadership');
    });

    test('should get correct proficiency text for all levels', () {
      // Arrange & Act
      final skill1 = Skill(
        id: '1',
        resumeId: 'resume-1',
        name: 'Beginner',
        category: 'Test',
        proficiencyLevel: 1,
        orderIndex: 0,
      );

      final skill2 = Skill(
        id: '2',
        resumeId: 'resume-1',
        name: 'Elementary',
        category: 'Test',
        proficiencyLevel: 2,
        orderIndex: 1,
      );

      final skill3 = Skill(
        id: '3',
        resumeId: 'resume-1',
        name: 'Intermediate',
        category: 'Test',
        proficiencyLevel: 3,
        orderIndex: 2,
      );

      final skill4 = Skill(
        id: '4',
        resumeId: 'resume-1',
        name: 'Advanced',
        category: 'Test',
        proficiencyLevel: 4,
        orderIndex: 3,
      );

      final skill5 = Skill(
        id: '5',
        resumeId: 'resume-1',
        name: 'Expert',
        category: 'Test',
        proficiencyLevel: 5,
        orderIndex: 4,
      );

      // Assert
      expect(skill1.proficiencyText, 'Beginner');
      expect(skill2.proficiencyText, 'Elementary');
      expect(skill3.proficiencyText, 'Intermediate');
      expect(skill4.proficiencyText, 'Advanced');
      expect(skill5.proficiencyText, 'Expert');
    });
  });
} 