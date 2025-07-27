import 'package:flutter_test/flutter_test.dart';
import 'package:cv_app/shared/models/resume_models.dart';

void main() {
  group('Skill Model Tests', () {
    test('should create a skill with default values', () {
      // Arrange & Act
      final skill = Skill(
        id: 'test-id',
        resumeId: 'resume-1',
        name: 'Flutter',
        category: 'Mobile Development',
        orderIndex: 0,
      );

      // Assert
      expect(skill.id, 'test-id');
      expect(skill.resumeId, 'resume-1');
      expect(skill.name, 'Flutter');
      expect(skill.category, 'Mobile Development');
      expect(skill.proficiencyLevel, 3); // default value
      expect(skill.orderIndex, 0);
    });

    test('should create a skill with custom proficiency level', () {
      // Arrange & Act
      final skill = Skill(
        id: 'test-id',
        resumeId: 'resume-1',
        name: 'Flutter',
        category: 'Mobile Development',
        proficiencyLevel: 5,
        orderIndex: 0,
      );

      // Assert
      expect(skill.proficiencyLevel, 5);
    });

    test('should return correct proficiency text', () {
      // Arrange
      final skill1 = Skill(
        id: 'test-1',
        resumeId: 'resume-1',
        name: 'Beginner Skill',
        category: 'Test',
        proficiencyLevel: 1,
        orderIndex: 0,
      );

      final skill3 = Skill(
        id: 'test-3',
        resumeId: 'resume-1',
        name: 'Intermediate Skill',
        category: 'Test',
        proficiencyLevel: 3,
        orderIndex: 1,
      );

      final skill5 = Skill(
        id: 'test-5',
        resumeId: 'resume-1',
        name: 'Expert Skill',
        category: 'Test',
        proficiencyLevel: 5,
        orderIndex: 2,
      );

      // Assert
      expect(skill1.proficiencyText, 'Beginner');
      expect(skill3.proficiencyText, 'Intermediate');
      expect(skill5.proficiencyText, 'Expert');
    });

    test('should copy skill with new values', () {
      // Arrange
      final originalSkill = Skill(
        id: 'test-id',
        resumeId: 'resume-1',
        name: 'Flutter',
        category: 'Mobile Development',
        proficiencyLevel: 3,
        orderIndex: 0,
      );

      // Act
      final copiedSkill = originalSkill.copyWith(
        name: 'Dart',
        proficiencyLevel: 4,
        orderIndex: 1,
      );

      // Assert
      expect(copiedSkill.id, 'test-id'); // unchanged
      expect(copiedSkill.resumeId, 'resume-1'); // unchanged
      expect(copiedSkill.name, 'Dart'); // changed
      expect(copiedSkill.category, 'Mobile Development'); // unchanged
      expect(copiedSkill.proficiencyLevel, 4); // changed
      expect(copiedSkill.orderIndex, 1); // changed
    });

    test('should convert to and from map', () {
      // Arrange
      final skill = Skill(
        id: 'test-id',
        resumeId: 'resume-1',
        name: 'Flutter',
        category: 'Mobile Development',
        proficiencyLevel: 4,
        orderIndex: 0,
      );

      // Act
      final map = skill.toMap();
      final fromMap = Skill.fromMap(map);

      // Assert
      expect(fromMap.id, skill.id);
      expect(fromMap.resumeId, skill.resumeId);
      expect(fromMap.name, skill.name);
      expect(fromMap.category, skill.category);
      expect(fromMap.proficiencyLevel, skill.proficiencyLevel);
      expect(fromMap.orderIndex, skill.orderIndex);
    });
  });
} 