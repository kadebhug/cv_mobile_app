import 'package:flutter_test/flutter_test.dart';
import 'package:cv_app/shared/services/template_engine.dart';
import 'package:cv_app/shared/services/resume_templates.dart';
import 'package:cv_app/shared/services/pdf_service.dart';
import 'package:cv_app/shared/services/sample_data_service.dart';
import 'package:cv_app/shared/models/resume_models.dart';

void main() {
  group('Template Engine Tests', () {
    setUp(() {
      // Initialize templates before each test
      TemplateFactory.initializeTemplates();
    });

    test('Template Factory should register and retrieve templates', () {
      // Test that templates are registered
      expect(TemplateFactory.getAvailableTemplates(), contains('classic'));
      expect(TemplateFactory.getAvailableTemplates(), contains('modern'));
      expect(TemplateFactory.getAvailableTemplates(), contains('minimal'));
      expect(TemplateFactory.getAvailableTemplates(), contains('creative'));

      // Test template retrieval
      final classicTemplate = TemplateFactory.getTemplate('classic');
      expect(classicTemplate.templateId, equals('classic'));
      expect(classicTemplate.templateName, equals('Classic'));
      expect(classicTemplate.category, equals('professional'));

      final modernTemplate = TemplateFactory.getTemplate('modern');
      expect(modernTemplate.templateId, equals('modern'));
      expect(modernTemplate.templateName, equals('Modern'));
      expect(modernTemplate.category, equals('creative'));
    });

    test('Template Factory should get templates by category', () {
      final professionalTemplates = TemplateFactory.getTemplatesByCategory('professional');
      expect(professionalTemplates.length, equals(4)); // classic, chronological, professional_sidebar, and architect
      expect(professionalTemplates.map((t) => t.templateId), containsAll(['classic', 'chronological', 'professional_sidebar', 'architect']));

      final creativeTemplates = TemplateFactory.getTemplatesByCategory('creative');
      expect(creativeTemplates.length, equals(3));
      expect(creativeTemplates.map((t) => t.templateId), containsAll(['modern', 'creative', 'timeline_sidebar']));

      final minimalTemplates = TemplateFactory.getTemplatesByCategory('minimal');
      expect(minimalTemplates.length, equals(1));
      expect(minimalTemplates.first.templateId, equals('minimal'));
    });

    test('Template Factory should throw exception for invalid template', () {
      expect(
        () => TemplateFactory.getTemplate('invalid-template'),
        throwsException,
      );
    });

    test('Template configurations should have required properties', () {
      final classicTemplate = TemplateFactory.getTemplate('classic');
      final config = classicTemplate.config;

      expect(config.pageFormat, isNotNull);
      expect(config.margin, isNotNull);
      expect(config.lineSpacing, isNotNull);
      expect(config.textStyles, isNotEmpty);
      expect(config.supportedSections, isNotEmpty);
    });

    test('Template text styles should be properly configured', () {
      final classicTemplate = TemplateFactory.getTemplate('classic');
      final textStyles = classicTemplate.config.textStyles;

      expect(textStyles.containsKey('header'), isTrue);
      expect(textStyles.containsKey('subheader'), isTrue);
      expect(textStyles.containsKey('sectionHeader'), isTrue);
      expect(textStyles.containsKey('body'), isTrue);
    });

    test('Template supported sections should be valid', () {
      final classicTemplate = TemplateFactory.getTemplate('classic');
      final supportedSections = classicTemplate.config.supportedSections;

      expect(supportedSections.contains('personal'), isTrue);
      expect(supportedSections.contains('experience'), isTrue);
      expect(supportedSections.contains('education'), isTrue);
      expect(supportedSections.contains('skills'), isTrue);
    });

    test('PDF Service should generate PDF with sample data', () async {
      final sampleData = SampleDataService.getSampleResumeData();
      
      // Test PDF generation for each template
      for (final templateId in TemplateFactory.getAvailableTemplates()) {
        final pdfData = await PDFService.generateResumePDF(sampleData, templateId);
        expect(pdfData, isNotNull);
        expect(pdfData.length, greaterThan(0));
      }
    });

    test('PDF Service should generate preview with sample data', () async {
      final sampleData = SampleDataService.getSampleResumeData();
      
      // Test preview generation for each template
      for (final templateId in TemplateFactory.getAvailableTemplates()) {
        final previewData = await PDFService.generateResumePreview(sampleData, templateId);
        expect(previewData, isNotNull);
        expect(previewData.length, greaterThan(0));
      }
    });

    test('PDF Service should get template information', () {
      final templateInfo = PDFService.getTemplateInfo();
      expect(templateInfo.length, equals(8)); // 8 templates: classic, modern, minimal, creative, chronological, professional_sidebar, timeline_sidebar, architect

      for (final info in templateInfo) {
        expect(info.containsKey('id'), isTrue);
        expect(info.containsKey('name'), isTrue);
        expect(info.containsKey('description'), isTrue);
        expect(info.containsKey('category'), isTrue);
        expect(info.containsKey('supportsPhoto'), isTrue);
        expect(info.containsKey('supportsCustomColors'), isTrue);
      }
    });

    test('PDF Service should validate template compatibility', () {
      final sampleData = SampleDataService.getSampleResumeData();
      
      // Check that at least some templates are compatible with sample data
      final compatibleTemplates = <String>[];
      for (final templateId in TemplateFactory.getAvailableTemplates()) {
        final isCompatible = PDFService.isTemplateCompatible(templateId, sampleData);
        if (isCompatible) {
          compatibleTemplates.add(templateId);
        }
      }
      
      expect(compatibleTemplates, isNotEmpty);
      expect(compatibleTemplates.length, greaterThanOrEqualTo(6)); // At least 6 templates should be compatible
    });

    test('PDF Service should get recommended templates', () {
      final sampleData = SampleDataService.getSampleResumeData();
      final recommendations = PDFService.getRecommendedTemplates(sampleData);
      
      expect(recommendations, isNotEmpty);
      expect(recommendations.length, equals(6)); // 6 templates are compatible with sample data
      
      // Professional templates should come first
      expect(recommendations.first, equals('classic'));
    });

    test('Sample data should be properly structured', () {
      final sampleData = SampleDataService.getSampleResumeData();
      
      expect(sampleData.personalInfo, isNotNull);
      expect(sampleData.experiences, isNotEmpty);
      expect(sampleData.education, isNotEmpty);
      expect(sampleData.skills, isNotEmpty);
      expect(sampleData.projects, isNotEmpty);
      expect(sampleData.certifications, isNotEmpty);
      expect(sampleData.languages, isNotEmpty);
      expect(sampleData.hobbies, isNotEmpty);
      expect(sampleData.customSections, isNotEmpty);
    });

    test('Minimal sample data should be properly structured', () {
      final minimalData = SampleDataService.getMinimalSampleData();
      
      expect(minimalData.personalInfo, isNotNull);
      expect(minimalData.experiences, isNotEmpty);
      expect(minimalData.education, isNotEmpty);
      expect(minimalData.skills, isNotEmpty);
      
      // Minimal data should have fewer sections
      expect(minimalData.projects, isEmpty);
      expect(minimalData.certifications, isEmpty);
      expect(minimalData.languages, isEmpty);
      expect(minimalData.hobbies, isEmpty);
      expect(minimalData.customSections, isEmpty);
    });

    test('Entry level sample data should be properly structured', () {
      final entryData = SampleDataService.getEntryLevelSampleData();
      
      expect(entryData.personalInfo, isNotNull);
      expect(entryData.experiences, isNotEmpty);
      expect(entryData.education, isNotEmpty);
      expect(entryData.skills, isNotEmpty);
      expect(entryData.projects, isNotEmpty);
      
      // Entry level data should have fewer sections
      expect(entryData.certifications, isEmpty);
      expect(entryData.languages, isEmpty);
      expect(entryData.hobbies, isEmpty);
      expect(entryData.customSections, isEmpty);
    });

    test('Template categories should be valid', () {
      final validCategories = ['professional', 'creative', 'minimal'];
      
      for (final template in TemplateFactory.getAllTemplates()) {
        expect(validCategories.contains(template.category), isTrue);
      }
    });

    test('Template IDs should be unique', () {
      final templateIds = TemplateFactory.getAvailableTemplates();
      final uniqueIds = templateIds.toSet();
      
      expect(templateIds.length, equals(uniqueIds.length));
    });

    test('Template names should not be empty', () {
      for (final template in TemplateFactory.getAllTemplates()) {
        expect(template.templateName, isNotEmpty);
        expect(template.description, isNotEmpty);
      }
    });

    test('Template configurations should have consistent properties', () {
      for (final template in TemplateFactory.getAllTemplates()) {
        final config = template.config;
        
        expect(config.margin, greaterThanOrEqualTo(0)); // Allow 0 margin for sidebar templates
        expect(config.lineSpacing, greaterThan(0));
        expect(config.textStyles, isNotEmpty);
        expect(config.supportedSections, isNotEmpty);
      }
    });
  });
} 