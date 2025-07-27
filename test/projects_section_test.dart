import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:cv_app/features/resume/pages/sections/projects_section.dart';
import 'package:cv_app/shared/models/resume_models.dart';

void main() {
  group('ProjectsSection', () {
    testWidgets('should display empty state when no projects', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: ProjectsSection(
            projects: [],
            resumeId: 'test-resume-id',
            onSave: (projects) {},
          ),
        ),
      );

      expect(find.text('No projects added yet'), findsOneWidget);
      expect(find.text('Add First Project'), findsOneWidget);
    });

    testWidgets('should display projects when available', (WidgetTester tester) async {
      final projects = [
        Project(
          id: '1',
          resumeId: 'test-resume-id',
          name: 'Test Project',
          description: 'A test project description',
          technologies: 'Flutter, Dart, Firebase',
          startDate: DateTime(2023, 1, 1),
          endDate: DateTime(2023, 12, 31),
          isCurrent: false,
          orderIndex: 0,
        ),
      ];

      await tester.pumpWidget(
        MaterialApp(
          home: ProjectsSection(
            projects: projects,
            resumeId: 'test-resume-id',
            onSave: (projects) {},
          ),
        ),
      );

      expect(find.text('Test Project'), findsOneWidget);
      expect(find.text('A test project description'), findsOneWidget);
      expect(find.text('Flutter'), findsOneWidget);
      expect(find.text('Dart'), findsOneWidget);
      expect(find.text('Firebase'), findsOneWidget);
    });

    testWidgets('should show add project button', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: ProjectsSection(
            projects: [],
            resumeId: 'test-resume-id',
            onSave: (projects) {},
          ),
        ),
      );

      expect(find.text('Add Project'), findsOneWidget);
    });
  });

  group('Project Model', () {
    test('should create project with correct properties', () {
      final project = Project(
        id: '1',
        resumeId: 'resume-1',
        name: 'Test Project',
        description: 'Test description',
        technologies: 'Flutter, Dart',
        url: 'https://github.com/test',
        startDate: DateTime(2023, 1, 1),
        endDate: DateTime(2023, 12, 31),
        isCurrent: false,
        orderIndex: 0,
      );

      expect(project.id, '1');
      expect(project.name, 'Test Project');
      expect(project.description, 'Test description');
      expect(project.technologies, 'Flutter, Dart');
      expect(project.url, 'https://github.com/test');
      expect(project.isCurrent, false);
      expect(project.orderIndex, 0);
    });

    test('should return correct duration for current project', () {
      final project = Project(
        id: '1',
        resumeId: 'resume-1',
        name: 'Test Project',
        description: 'Test description',
        technologies: 'Flutter',
        startDate: DateTime(2023, 1, 1),
        isCurrent: true,
        orderIndex: 0,
      );

      expect(project.duration, '2023 - Present');
    });

    test('should return correct duration for completed project', () {
      final project = Project(
        id: '1',
        resumeId: 'resume-1',
        name: 'Test Project',
        description: 'Test description',
        technologies: 'Flutter',
        startDate: DateTime(2023, 1, 1),
        endDate: DateTime(2023, 12, 31),
        isCurrent: false,
        orderIndex: 0,
      );

      expect(project.duration, '2023 - 2023');
    });

    test('should parse technologies correctly', () {
      final project = Project(
        id: '1',
        resumeId: 'resume-1',
        name: 'Test Project',
        description: 'Test description',
        technologies: 'Flutter, Dart, Firebase',
        startDate: DateTime(2023, 1, 1),
        isCurrent: false,
        orderIndex: 0,
      );

      expect(project.technologyList, ['Flutter', 'Dart', 'Firebase']);
    });

    test('should handle empty technologies', () {
      final project = Project(
        id: '1',
        resumeId: 'resume-1',
        name: 'Test Project',
        description: 'Test description',
        technologies: '',
        startDate: DateTime(2023, 1, 1),
        isCurrent: false,
        orderIndex: 0,
      );

      expect(project.technologyList, ['']);
    });
  });
} 