import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:cv_app/shared/models/resume_models.dart';
import 'package:cv_app/features/resume/pages/resume_edit_page.dart';

void main() {
  group('Core Resume Editing Tests', () {
    testWidgets('ResumeEditPage loads and displays sections', (WidgetTester tester) async {
      // Build the ResumeEditPage
      await tester.pumpWidget(
        MaterialApp(
          home: ResumeEditPage(resumeId: 'test-resume-id'),
        ),
      );

      // Wait for the page to load
      await tester.pumpAndSettle();

      // Verify that the main sections are displayed
      expect(find.text('Personal Information'), findsOneWidget);
      expect(find.text('Work Experience'), findsOneWidget);
      expect(find.text('Education'), findsOneWidget);
      expect(find.text('Skills'), findsOneWidget);
      
      // These sections are marked as "Coming Soon" in the current implementation
      // expect(find.text('Projects'), findsOneWidget);
      // expect(find.text('Certifications'), findsOneWidget);
      // expect(find.text('Languages'), findsOneWidget);
      // expect(find.text('Custom Sections'), findsOneWidget);

      // Verify that the save button is present
      expect(find.text('Save Resume'), findsOneWidget);
    });

    testWidgets('ResumeEditPage shows completion progress', (WidgetTester tester) async {
      // Build the ResumeEditPage
      await tester.pumpWidget(
        MaterialApp(
          home: ResumeEditPage(resumeId: 'test-resume-id'),
        ),
      );

      // Wait for the page to load
      await tester.pumpAndSettle();

      // Verify that the progress indicator is displayed
      expect(find.text('Resume Completion'), findsOneWidget);
      expect(find.text('0%'), findsOneWidget);
    });

    test('PersonalInfo model creation and validation', () {
      final personalInfo = PersonalInfo(
        id: 'test-id',
        resumeId: 'resume-id',
        firstName: 'John',
        lastName: 'Doe',
        email: 'john.doe@example.com',
        phone: '+1234567890',
        address: '123 Main St',
        city: 'New York',
        state: 'NY',
        zipCode: '10001',
        country: 'USA',
        summary: 'Experienced software developer with 5+ years of experience.',
      );

      expect(personalInfo.fullName, equals('John Doe'));
      expect(personalInfo.email, equals('john.doe@example.com'));
      expect(personalInfo.summary.length, greaterThan(0));
    });

    test('Experience model creation and validation', () {
      final experience = Experience(
        id: 'exp-id',
        resumeId: 'resume-id',
        companyName: 'Tech Corp',
        jobTitle: 'Senior Developer',
        location: 'San Francisco, CA',
        startDate: DateTime(2020, 1, 1),
        endDate: DateTime(2023, 12, 31),
        isCurrent: false,
        description: 'Led development of multiple web applications.',
        orderIndex: 0,
      );

      expect(experience.companyName, equals('Tech Corp'));
      expect(experience.jobTitle, equals('Senior Developer'));
      expect(experience.duration, equals('2020 - 2023'));
      expect(experience.isCurrent, isFalse);
    });

    test('Education model creation and validation', () {
      final education = Education(
        id: 'edu-id',
        resumeId: 'resume-id',
        schoolName: 'University of Technology',
        degree: 'Bachelor of Science',
        fieldOfStudy: 'Computer Science',
        location: 'Boston, MA',
        startDate: DateTime(2016, 9, 1),
        endDate: DateTime(2020, 5, 15),
        isCurrent: false,
        gpa: 3.8,
        honors: 'Magna Cum Laude',
        orderIndex: 0,
      );

      expect(education.schoolName, equals('University of Technology'));
      expect(education.degreeWithField, equals('Bachelor of Science in Computer Science'));
      expect(education.gpa, equals(3.8));
      expect(education.honors, equals('Magna Cum Laude'));
    });

    test('Skill model creation and validation', () {
      final skill = Skill(
        id: 'skill-id',
        resumeId: 'resume-id',
        name: 'JavaScript',
        category: 'Technical Skills',
        proficiencyLevel: 4,
        orderIndex: 0,
      );

      expect(skill.name, equals('JavaScript'));
      expect(skill.category, equals('Technical Skills'));
      expect(skill.proficiencyLevel, equals(4));
      expect(skill.proficiencyText, equals('Advanced'));
    });

    test('CompleteResume model validation', () {
      final personalInfo = PersonalInfo(
        id: 'pi-id',
        resumeId: 'resume-id',
        firstName: 'John',
        lastName: 'Doe',
        email: 'john@example.com',
        phone: '1234567890',
        address: '123 Main St',
        city: 'New York',
        state: 'NY',
        zipCode: '10001',
        country: 'USA',
        summary: 'Experienced developer.',
      );

      final experience = Experience(
        id: 'exp-id',
        resumeId: 'resume-id',
        companyName: 'Tech Corp',
        jobTitle: 'Developer',
        location: 'NYC',
        startDate: DateTime(2020, 1, 1),
        description: 'Developed applications.',
        orderIndex: 0,
      );

      final education = Education(
        id: 'edu-id',
        resumeId: 'resume-id',
        schoolName: 'University',
        degree: 'BS',
        fieldOfStudy: 'CS',
        location: 'NYC',
        startDate: DateTime(2016, 1, 1),
        orderIndex: 0,
      );

      final skill = Skill(
        id: 'skill-id',
        resumeId: 'resume-id',
        name: 'JavaScript',
        category: 'Technical',
        orderIndex: 0,
      );

      final resume = Resume(
        id: 'resume-id',
        title: 'My Resume',
        template: 'chronological',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      final completeResume = CompleteResume(
        resume: resume,
        personalInfo: personalInfo,
        experiences: [experience],
        education: [education],
        skills: [skill],
      );

      expect(completeResume.isComplete, isTrue);
      expect(completeResume.completionPercentage, equals(100));
    });
  });
} 