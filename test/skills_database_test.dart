import 'package:flutter_test/flutter_test.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:cv_app/core/database/database.dart' as db;
import 'package:cv_app/shared/models/resume_models.dart';
import 'package:cv_app/shared/services/skills_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  group('Skills Database Integration Tests', () {
    late db.ResumeDatabase database;
    late SkillsService skillsService;

    setUp(() async {
      // Create an in-memory database for testing
      database = db.ResumeDatabase();
      skillsService = SkillsService(database);
    });

    tearDown(() async {
      await database.close();
    });

    test('should create and retrieve a skill', () async {
      // Arrange
      const resumeId = 'test-resume-1';
      final skill = Skill(
        id: '',
        resumeId: resumeId,
        name: 'Flutter',
        category: 'Mobile Development',
        proficiencyLevel: 5,
        orderIndex: 0,
      );

      // Act
      await skillsService.saveSkill(skill);
      final skills = await skillsService.getSkillsStream(resumeId).first;

      // Assert
      expect(skills.length, 1);
      expect(skills.first.name, 'Flutter');
      expect(skills.first.category, 'Mobile Development');
      expect(skills.first.proficiencyLevel, 5);
      expect(skills.first.orderIndex, 0);
    });

    test('should update an existing skill', () async {
      // Arrange
      const resumeId = 'test-resume-1';
      final skill = Skill(
        id: '',
        resumeId: resumeId,
        name: 'Flutter',
        category: 'Mobile Development',
        proficiencyLevel: 5,
        orderIndex: 0,
      );

      // Act - Create skill
      await skillsService.saveSkill(skill);
      final createdSkills = await skillsService.getSkillsStream(resumeId).first;
      final createdSkill = createdSkills.first;

      // Update skill
      final updatedSkill = createdSkill.copyWith(
        name: 'Flutter Development',
        proficiencyLevel: 4,
      );
      await skillsService.saveSkill(updatedSkill);

      // Assert
      final updatedSkills = await skillsService.getSkillsStream(resumeId).first;
      expect(updatedSkills.length, 1);
      expect(updatedSkills.first.name, 'Flutter Development');
      expect(updatedSkills.first.proficiencyLevel, 4);
    });

    test('should delete a skill', () async {
      // Arrange
      const resumeId = 'test-resume-1';
      final skill = Skill(
        id: '',
        resumeId: resumeId,
        name: 'Flutter',
        category: 'Mobile Development',
        proficiencyLevel: 5,
        orderIndex: 0,
      );

      // Act - Create skill
      await skillsService.saveSkill(skill);
      final createdSkills = await skillsService.getSkillsStream(resumeId).first;
      final createdSkill = createdSkills.first;

      // Delete skill
      await skillsService.deleteSkill(createdSkill.id);

      // Assert
      final remainingSkills = await skillsService.getSkillsStream(resumeId).first;
      expect(remainingSkills.length, 0);
    });

    test('should get skills by category', () async {
      // Arrange
      const resumeId = 'test-resume-1';
      final skills = [
        Skill(
          id: '',
          resumeId: resumeId,
          name: 'Flutter',
          category: 'Mobile Development',
          proficiencyLevel: 5,
          orderIndex: 0,
        ),
        Skill(
          id: '',
          resumeId: resumeId,
          name: 'Dart',
          category: 'Programming Languages',
          proficiencyLevel: 4,
          orderIndex: 1,
        ),
        Skill(
          id: '',
          resumeId: resumeId,
          name: 'React Native',
          category: 'Mobile Development',
          proficiencyLevel: 3,
          orderIndex: 2,
        ),
      ];

      // Act - Create skills
      for (final skill in skills) {
        await skillsService.saveSkill(skill);
      }

      // Get skills by category
      final mobileDevSkills = await skillsService.getSkillsByCategoryStream(resumeId, 'Mobile Development').first;

      // Assert
      expect(mobileDevSkills.length, 2);
      expect(mobileDevSkills.any((s) => s.name == 'Flutter'), true);
      expect(mobileDevSkills.any((s) => s.name == 'React Native'), true);
    });

    test('should replace all skills for a resume', () async {
      // Arrange
      const resumeId = 'test-resume-1';
      final initialSkills = [
        Skill(
          id: '',
          resumeId: resumeId,
          name: 'Flutter',
          category: 'Mobile Development',
          proficiencyLevel: 5,
          orderIndex: 0,
        ),
        Skill(
          id: '',
          resumeId: resumeId,
          name: 'Dart',
          category: 'Programming Languages',
          proficiencyLevel: 4,
          orderIndex: 1,
        ),
      ];

      final newSkills = [
        Skill(
          id: '',
          resumeId: resumeId,
          name: 'React',
          category: 'Web Development',
          proficiencyLevel: 4,
          orderIndex: 0,
        ),
        Skill(
          id: '',
          resumeId: resumeId,
          name: 'TypeScript',
          category: 'Programming Languages',
          proficiencyLevel: 3,
          orderIndex: 1,
        ),
      ];

      // Act - Create initial skills
      for (final skill in initialSkills) {
        await skillsService.saveSkill(skill);
      }

      // Replace with new skills
      await skillsService.replaceSkills(resumeId, newSkills);

      // Assert
      final finalSkills = await skillsService.getSkillsStream(resumeId).first;
      expect(finalSkills.length, 2);
      expect(finalSkills.any((s) => s.name == 'React'), true);
      expect(finalSkills.any((s) => s.name == 'TypeScript'), true);
      expect(finalSkills.any((s) => s.name == 'Flutter'), false);
      expect(finalSkills.any((s) => s.name == 'Dart'), false);
    });
  });
} 