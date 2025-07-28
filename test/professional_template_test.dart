import 'package:flutter_test/flutter_test.dart';
import 'package:pdf/pdf.dart';
import 'package:cv_app/shared/services/template_engine.dart';
import 'package:cv_app/shared/services/pdf_service.dart';
import 'package:cv_app/shared/services/sample_data_service.dart';
import 'package:cv_app/features/resume/pages/templates/professional_template.dart';
import 'package:cv_app/shared/models/resume_models.dart';

void main() {
  group('Professional Sidebar Template Tests', () {
    setUpAll(() {
      TemplateFactory.initializeTemplates();
    });

    test('Professional Sidebar Template should be registered', () {
      final template = TemplateFactory.getTemplate('professional_sidebar');
      expect(template, isNotNull);
      expect(template.templateName, equals('Professional Sidebar'));
      expect(template.templateId, equals('professional_sidebar'));
      expect(template.category, equals('professional'));
      expect(template.description, equals('Modern sidebar layout with dark accent'));
    });

    test('Professional Sidebar Template should have correct configuration', () {
      final template = TemplateFactory.getTemplate('professional_sidebar');
      final config = template.config;

      expect(config.pageFormat, equals(PdfPageFormat.a4));
      expect(config.margin, equals(0.0)); // Sidebar templates have no margin
      expect(config.lineSpacing, equals(1.3));
      expect(config.supportsPhoto, isTrue);
      expect(config.supportsCustomColors, isFalse);
      expect(config.supportedSections, containsAll(['personal', 'experience', 'education', 'skills', 'languages', 'certifications']));
    });

    test('Professional Sidebar Template should generate PDF', () async {
      final sampleData = SampleDataService.getSampleResumeData();
      final pdfData = await PDFService.generateResumePDF(sampleData, 'professional_sidebar');
      
      expect(pdfData, isNotNull);
      expect(pdfData.length, greaterThan(0));
    });

    test('Professional Sidebar Template should handle empty data gracefully', () async {
      final emptyData = ResumeData();
      final pdfData = await PDFService.generateResumePDF(emptyData, 'professional_sidebar');
      
      expect(pdfData, isNotNull);
      expect(pdfData.length, greaterThan(0));
    });

    test('Professional Sidebar Template should be in professional category', () {
      final professionalTemplates = TemplateFactory.getTemplatesByCategory('professional');
      final templateIds = professionalTemplates.map((t) => t.templateId).toList();
      
      expect(templateIds, contains('professional_sidebar'));
    });

    test('Professional Sidebar Template should have required text styles', () {
      final template = TemplateFactory.getTemplate('professional_sidebar');
      final textStyles = template.config.textStyles;

      expect(textStyles.containsKey('header'), isTrue);
      expect(textStyles.containsKey('subheader'), isTrue);
      expect(textStyles.containsKey('sectionHeader'), isTrue);
      expect(textStyles.containsKey('jobTitle'), isTrue);
      expect(textStyles.containsKey('company'), isTrue);
      expect(textStyles.containsKey('body'), isTrue);
      expect(textStyles.containsKey('date'), isTrue);
      expect(textStyles.containsKey('skill'), isTrue);
    });

    test('Professional Sidebar Template should support languages section', () {
      final template = TemplateFactory.getTemplate('professional_sidebar');
      final supportedSections = template.config.supportedSections;
      
      expect(supportedSections.contains('languages'), isTrue);
    });

    test('Sample data should work with professional sidebar template', () {
      final sampleData = getSampleSidebarResumeData();
      
      expect(sampleData.personalInfo, isNotNull);
      expect(sampleData.experiences, isNotEmpty);
      expect(sampleData.education, isNotEmpty);
      expect(sampleData.skills, isNotEmpty);
      expect(sampleData.languages, isNotEmpty);
      expect(sampleData.certifications, isNotEmpty);
    });
  });
} 