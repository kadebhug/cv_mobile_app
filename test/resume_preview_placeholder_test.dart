import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:cv_app/features/resume/pages/resume_preview_page.dart';
import 'package:cv_app/shared/services/sample_data_service.dart';
import 'package:cv_app/shared/models/resume_models.dart';
import 'package:cv_app/core/database/database.dart' as db;

void main() {
  group('ResumePreviewPage Placeholder Data Tests', () {
    test('SampleDataService should provide comprehensive placeholder data', () {
      final sampleData = SampleDataService.getSampleResumeData();
      
      // Verify personal info
      expect(sampleData.personalInfo, isNotNull);
      expect(sampleData.personalInfo!.firstName, equals('John'));
      expect(sampleData.personalInfo!.lastName, equals('Doe'));
      expect(sampleData.personalInfo!.email, equals('john.doe@email.com'));
      
      // Verify experiences
      expect(sampleData.experiences, isNotEmpty);
      expect(sampleData.experiences.length, greaterThan(0));
      expect(sampleData.experiences.first.companyName, equals('TechCorp Inc.'));
      
      // Verify education
      expect(sampleData.education, isNotEmpty);
      expect(sampleData.education.length, greaterThan(0));
      expect(sampleData.education.first.schoolName, equals('University of Technology'));
      
      // Verify skills
      expect(sampleData.skills, isNotEmpty);
      expect(sampleData.skills.length, greaterThan(0));
      expect(sampleData.skills.first.name, equals('Flutter'));
      
      // Verify projects
      expect(sampleData.projects, isNotEmpty);
      expect(sampleData.projects.length, greaterThan(0));
      expect(sampleData.projects.first.name, equals('E-commerce Mobile App'));
      
      // Verify certifications
      expect(sampleData.certifications, isNotEmpty);
      expect(sampleData.certifications.length, greaterThan(0));
      expect(sampleData.certifications.first.name, equals('Flutter Development Certification'));
      
      // Verify languages
      expect(sampleData.languages, isNotEmpty);
      expect(sampleData.languages.length, greaterThan(0));
      expect(sampleData.languages.first.name, equals('English'));
      
      // Verify hobbies
      expect(sampleData.hobbies, isNotEmpty);
      expect(sampleData.hobbies.length, greaterThan(0));
      expect(sampleData.hobbies.first.name, equals('Open Source Contribution'));
      
      // Verify custom sections
      expect(sampleData.customSections, isNotEmpty);
      expect(sampleData.customSections.length, greaterThan(0));
      expect(sampleData.customSections.first.title, equals('Awards & Recognition'));
    });

    test('SampleDataService should provide different types of sample data', () {
      // Test minimal sample data
      final minimalData = SampleDataService.getMinimalSampleData();
      expect(minimalData.personalInfo!.firstName, equals('Jane'));
      expect(minimalData.personalInfo!.lastName, equals('Smith'));
      expect(minimalData.experiences.length, equals(1));
      expect(minimalData.education.length, equals(1));
      
      // Test entry level sample data
      final entryLevelData = SampleDataService.getEntryLevelSampleData();
      expect(entryLevelData.personalInfo!.firstName, equals('Alex'));
      expect(entryLevelData.personalInfo!.lastName, equals('Johnson'));
      expect(entryLevelData.experiences.length, equals(1));
      expect(entryLevelData.projects.length, equals(1));
    });

    test('Placeholder data should be properly structured for PDF generation', () {
      final sampleData = SampleDataService.getSampleResumeData();
      
      // Verify that all required fields are present for PDF generation
      expect(sampleData.personalInfo, isNotNull);
      expect(sampleData.personalInfo!.firstName, isNotEmpty);
      expect(sampleData.personalInfo!.lastName, isNotEmpty);
      expect(sampleData.personalInfo!.email, isNotEmpty);
      
      // Verify that experiences have required fields
      for (final experience in sampleData.experiences) {
        expect(experience.companyName, isNotEmpty);
        expect(experience.jobTitle, isNotEmpty);
        expect(experience.description, isNotEmpty);
      }
      
      // Verify that education has required fields
      for (final education in sampleData.education) {
        expect(education.schoolName, isNotEmpty);
        expect(education.degree, isNotEmpty);
        expect(education.fieldOfStudy, isNotEmpty);
      }
      
      // Verify that skills have required fields
      for (final skill in sampleData.skills) {
        expect(skill.name, isNotEmpty);
        expect(skill.category, isNotEmpty);
      }
    });

    test('Placeholder data should have realistic content', () {
      final sampleData = SampleDataService.getSampleResumeData();
      
      // Verify job titles are realistic
      expect(sampleData.experiences.first.jobTitle, equals('Senior Mobile Developer'));
      
      // Verify company names are realistic
      expect(sampleData.experiences.first.companyName, equals('TechCorp Inc.'));
      
      // Verify skills are relevant to the job
      final flutterSkill = sampleData.skills.firstWhere((skill) => skill.name == 'Flutter');
      expect(flutterSkill.category, equals('Mobile Development'));
      
      // Verify project descriptions are detailed
      expect(sampleData.projects.first.description.length, greaterThan(50));
      
      // Verify education is realistic
      expect(sampleData.education.first.degree, equals('Bachelor of Science'));
      expect(sampleData.education.first.fieldOfStudy, equals('Computer Science'));
    });
  });
} 