import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:cv_app/features/resume/pages/sections/skills_section.dart';
import 'package:cv_app/shared/models/resume_models.dart';

void main() {
  group('Skills Section UI Tests', () {
    testWidgets('should display empty state when no skills', (WidgetTester tester) async {
      // Arrange
      const resumeId = 'test-resume-1';
      final skills = <Skill>[];

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SkillsSection(
              resumeId: resumeId,
              skills: skills,
              onSave: (skills) {},
            ),
          ),
        ),
      );

      // Assert
      expect(find.text('No skills added yet'), findsOneWidget);
      expect(find.text('Add First Skill'), findsOneWidget);
    });

    testWidgets('should display skills when provided', (WidgetTester tester) async {
      // Arrange
      const resumeId = 'test-resume-1';
      final skills = [
        Skill(
          id: '1',
          resumeId: resumeId,
          name: 'Flutter',
          category: 'Technical Skills',
          proficiencyLevel: 4,
          orderIndex: 0,
        ),
        Skill(
          id: '2',
          resumeId: resumeId,
          name: 'Leadership',
          category: 'Soft Skills',
          proficiencyLevel: 3,
          orderIndex: 1,
        ),
      ];

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SkillsSection(
              resumeId: resumeId,
              skills: skills,
              onSave: (skills) {},
            ),
          ),
        ),
      );

      // Assert
      expect(find.text('Flutter'), findsOneWidget);
      expect(find.text('Leadership'), findsOneWidget);
      expect(find.text('Technical Skills'), findsOneWidget);
      expect(find.text('Soft Skills'), findsOneWidget);
      expect(find.text('Advanced'), findsOneWidget); // Proficiency text for level 4
      expect(find.text('Intermediate'), findsOneWidget); // Proficiency text for level 3
    });

    testWidgets('should show add skill button', (WidgetTester tester) async {
      // Arrange
      const resumeId = 'test-resume-1';
      final skills = <Skill>[];

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SkillsSection(
              resumeId: resumeId,
              skills: skills,
              onSave: (skills) {},
            ),
          ),
        ),
      );

      // Assert
      expect(find.text('Add Skill'), findsOneWidget);
    });
  });
} 