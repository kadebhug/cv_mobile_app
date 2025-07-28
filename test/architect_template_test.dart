import 'package:flutter_test/flutter_test.dart';
import 'package:cv_app/shared/services/template_engine.dart';
import 'package:cv_app/shared/services/pdf_service.dart';
import 'package:cv_app/features/resume/pages/templates/architect_template.dart';
import 'package:cv_app/shared/models/resume_models.dart';

void main() {
  group('Architect Template Tests', () {
    setUpAll(() {
      TemplateFactory.initializeTemplates();
    });

    test('Architect template should be registered', () {
      final template = TemplateFactory.getTemplate('architect');
      expect(template, isNotNull);
      expect(template.templateName, equals('Architect Professional'));
      expect(template.templateId, equals('architect'));
      expect(template.category, equals('professional'));
      expect(template.description, equals('Professional architect template with detailed personal information and organization experiences'));
    });

    test('Architect template should have correct configuration', () {
      final template = TemplateFactory.getTemplate('architect');
      final config = template.config;

      expect(config.pageFormat, isNotNull);
      expect(config.margin, equals(0.0)); // Sidebar templates have no margin
      expect(config.lineSpacing, equals(1.2));
      expect(config.supportsPhoto, isTrue);
      expect(config.supportsCustomColors, isFalse);
      expect(config.supportedSections, containsAll(['personal', 'experience', 'education', 'skills', 'hobbies', 'projects', 'certifications', 'languages']));
    });

    test('Architect template should generate PDF', () async {
      final template = TemplateFactory.getTemplate('architect');
      final sampleData = getSampleArchitectResumeData();
      
      // Convert to ResumeData format
      final resumeData = ResumeData(
        personalInfo: PersonalInfo(
          id: '1',
          resumeId: '1',
          firstName: 'Jeremy',
          lastName: 'Corkery',
          email: 'jeremycorkery@gmail.com',
          phone: '1-382-456-0437',
          address: 'Jl. Jakarta, Jakarta,Indonesia',
          city: 'Jakarta',
          state: 'Jakarta',
          zipCode: '12345',
          country: 'Indonesia',
          summary: 'Mid-level architect with comprehensive experience preparing architectural designs for the full completion of commercial, public, and residential buildings.',
        ),
        experiences: sampleData.workExperiences,
        education: sampleData.educations,
        skills: sampleData.skills,
        hobbies: sampleData.hobbies.map((h) => Hobby(
          id: '1',
          resumeId: '1',
          name: h.name,
          description: '',
          category: 'Other',
          orderIndex: 0,
        )).toList(),
      );

      final pdfData = await template.generatePDF(resumeData);
      expect(pdfData, isNotNull);
      
      final pdfBytes = await pdfData.save();
      expect(pdfBytes, isNotEmpty);
    });

    test('Architect template should be available in template factory', () {
      final availableTemplates = TemplateFactory.getAvailableTemplates();
      expect(availableTemplates, contains('architect'));
      
      final professionalTemplates = TemplateFactory.getTemplatesByCategory('professional');
      expect(professionalTemplates.map((t) => t.templateId), contains('architect'));
    });
  });
} 