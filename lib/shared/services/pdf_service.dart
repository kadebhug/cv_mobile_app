import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import '../models/resume_models.dart';
import 'template_engine.dart';
import 'resume_templates.dart';

class PDFService {
  static Future<Uint8List> generateResumePDF(ResumeData resumeData, String templateId) async {
    try {
      // Get the template
      final template = TemplateFactory.getTemplate(templateId);
      
      // Generate the PDF document
      final document = await template.generatePDF(resumeData);
      
      // Convert to bytes
      final pdfBytes = await document.save();
      
      return Uint8List.fromList(pdfBytes);
    } catch (e) {
      throw Exception('Failed to generate PDF: $e');
    }
  }
  
  static Future<Uint8List> generateResumePreview(ResumeData resumeData, String templateId) async {
    try {
      // Get the template
      final template = TemplateFactory.getTemplate(templateId);
      
      // Generate preview
      final previewBytes = await template.generatePreview(resumeData);
      
      return Uint8List.fromList(previewBytes);
    } catch (e) {
      throw Exception('Failed to generate preview: $e');
    }
  }
  
  static Future<List<Uint8List>> generateAllTemplatePreviews(ResumeData resumeData) async {
    try {
      final templates = TemplateFactory.getAllTemplates();
      final previews = <Uint8List>[];
      
      for (final template in templates) {
        final preview = await template.generatePreview(resumeData);
        previews.add(Uint8List.fromList(preview));
      }
      
      return previews;
    } catch (e) {
      throw Exception('Failed to generate template previews: $e');
    }
  }
  
  static Future<Map<String, Uint8List>> generateTemplatePreviewsByCategory(
    ResumeData resumeData,
    String category,
  ) async {
    try {
      final templates = TemplateFactory.getTemplatesByCategory(category);
      final previews = <String, Uint8List>{};
      
      for (final template in templates) {
        final preview = await template.generatePreview(resumeData);
        previews[template.templateId] = Uint8List.fromList(preview);
      }
      
      return previews;
    } catch (e) {
      throw Exception('Failed to generate category previews: $e');
    }
  }
  
  // Generate sample resume data for previews
  static ResumeData getSampleResumeData() {
    return ResumeData(
      personalInfo: PersonalInfo(
        id: 'sample-personal',
        resumeId: 'sample-resume',
        firstName: 'John',
        lastName: 'Doe',
        email: 'john.doe@email.com',
        phone: '+1 (555) 123-4567',
        address: '123 Main Street',
        city: 'New York',
        state: 'NY',
        zipCode: '10001',
        country: 'USA',
        summary: 'Experienced software developer with 5+ years of expertise in mobile app development, specializing in Flutter and React Native. Passionate about creating user-friendly applications and solving complex technical challenges.',
        linkedinUrl: 'linkedin.com/in/johndoe',
        websiteUrl: 'johndoe.dev',
      ),
      experiences: [
        Experience(
          id: 'sample-exp-1',
          resumeId: 'sample-resume',
          companyName: 'TechCorp Inc.',
          jobTitle: 'Senior Mobile Developer',
          location: 'New York, NY',
          startDate: DateTime(2022, 1),
          endDate: null,
          isCurrent: true,
          description: 'Lead mobile development team of 5 developers. Developed and maintained 3 Flutter applications with over 100k downloads. Implemented CI/CD pipeline reducing deployment time by 60%.',
          orderIndex: 0,
        ),
        Experience(
          id: 'sample-exp-2',
          resumeId: 'sample-resume',
          companyName: 'StartupXYZ',
          jobTitle: 'Mobile Developer',
          location: 'San Francisco, CA',
          startDate: DateTime(2020, 3),
          endDate: DateTime(2021, 12),
          isCurrent: false,
          description: 'Built and launched 2 React Native applications. Collaborated with design team to implement pixel-perfect UI. Reduced app crash rate by 40% through improved error handling.',
          orderIndex: 1,
        ),
      ],
      education: [
        Education(
          id: 'sample-edu-1',
          resumeId: 'sample-resume',
          schoolName: 'University of Technology',
          degree: 'Bachelor of Science',
          fieldOfStudy: 'Computer Science',
          location: 'Boston, MA',
          startDate: DateTime(2016, 9),
          endDate: DateTime(2020, 5),
          isCurrent: false,
          gpa: 3.8,
          honors: 'Magna Cum Laude',
          orderIndex: 0,
        ),
      ],
      skills: [
        Skill(
          id: 'sample-skill-1',
          resumeId: 'sample-resume',
          name: 'Flutter',
          category: 'Mobile Development',
          proficiencyLevel: 5,
          orderIndex: 0,
        ),
        Skill(
          id: 'sample-skill-2',
          resumeId: 'sample-resume',
          name: 'Dart',
          category: 'Programming Languages',
          proficiencyLevel: 5,
          orderIndex: 1,
        ),
        Skill(
          id: 'sample-skill-3',
          resumeId: 'sample-resume',
          name: 'React Native',
          category: 'Mobile Development',
          proficiencyLevel: 4,
          orderIndex: 2,
        ),
        Skill(
          id: 'sample-skill-4',
          resumeId: 'sample-resume',
          name: 'JavaScript',
          category: 'Programming Languages',
          proficiencyLevel: 4,
          orderIndex: 3,
        ),
        Skill(
          id: 'sample-skill-5',
          resumeId: 'sample-resume',
          name: 'Git',
          category: 'Tools & Technologies',
          proficiencyLevel: 4,
          orderIndex: 4,
        ),
        Skill(
          id: 'sample-skill-6',
          resumeId: 'sample-resume',
          name: 'Agile',
          category: 'Methodologies',
          proficiencyLevel: 4,
          orderIndex: 5,
        ),
      ],
      projects: [
        Project(
          id: 'sample-project-1',
          resumeId: 'sample-resume',
          name: 'E-commerce Mobile App',
          description: 'Built a full-featured e-commerce app using Flutter with Firebase backend. Features include user authentication, product catalog, shopping cart, and payment integration.',
          technologies: 'Flutter, Dart, Firebase, Stripe',
          url: 'github.com/johndoe/ecommerce-app',
          startDate: DateTime(2023, 1),
          endDate: DateTime(2023, 6),
          isCurrent: false,
          orderIndex: 0,
        ),
        Project(
          id: 'sample-project-2',
          resumeId: 'sample-resume',
          name: 'Task Management App',
          description: 'Developed a collaborative task management application with real-time updates and team collaboration features.',
          technologies: 'React Native, Node.js, Socket.io, MongoDB',
          url: 'github.com/johndoe/task-app',
          startDate: DateTime(2022, 8),
          endDate: DateTime(2022, 12),
          isCurrent: false,
          orderIndex: 1,
        ),
      ],
      certifications: [
        Certification(
          id: 'sample-cert-1',
          resumeId: 'sample-resume',
          name: 'Flutter Development Certification',
          issuingOrganization: 'Google',
          issueDate: DateTime(2022, 6),
          expiryDate: DateTime(2025, 6),
          credentialId: 'FLUTTER-2022-001',
          url: 'developers.google.com/certification/flutter',
          orderIndex: 0,
        ),
        Certification(
          id: 'sample-cert-2',
          resumeId: 'sample-resume',
          name: 'AWS Certified Developer',
          issuingOrganization: 'Amazon Web Services',
          issueDate: DateTime(2021, 12),
          expiryDate: DateTime(2024, 12),
          credentialId: 'AWS-DEV-2021-123',
          url: 'aws.amazon.com/certification',
          orderIndex: 1,
        ),
      ],
      languages: [
        Language(
          id: 'sample-lang-1',
          resumeId: 'sample-resume',
          name: 'English',
          proficiency: 'Native',
          orderIndex: 0,
        ),
        Language(
          id: 'sample-lang-2',
          resumeId: 'sample-resume',
          name: 'Spanish',
          proficiency: 'Intermediate',
          orderIndex: 1,
        ),
      ],
      hobbies: [
        Hobby(
          id: 'sample-hobby-1',
          resumeId: 'sample-resume',
          name: 'Open Source Contribution',
          description: 'Active contributor to Flutter and React Native communities',
          category: 'Technology',
          orderIndex: 0,
        ),
        Hobby(
          id: 'sample-hobby-2',
          resumeId: 'sample-resume',
          name: 'Hiking',
          description: 'Weekend hiking trips and nature photography',
          category: 'Outdoor Activities',
          orderIndex: 1,
        ),
      ],
    );
  }
  
  // Initialize the template system
  static void initialize() {
    TemplateFactory.initializeTemplates();
  }
  
  // Get template information
  static List<Map<String, dynamic>> getTemplateInfo() {
    final templates = TemplateFactory.getAllTemplates();
    return templates.map((template) => {
      'id': template.templateId,
      'name': template.templateName,
      'description': template.description,
      'category': template.category,
      'supportsPhoto': template.config.supportsPhoto,
      'supportsCustomColors': template.config.supportsCustomColors,
    }).toList();
  }
  
  // Validate template compatibility with resume data
  static bool isTemplateCompatible(String templateId, ResumeData resumeData) {
    try {
      final template = TemplateFactory.getTemplate(templateId);
      
      // Check if template supports photo when resume has photo
      if (resumeData.personalInfo?.photoPath != null && !template.config.supportsPhoto) {
        return false;
      }
      
      // Check if template supports required sections
      final requiredSections = <String>[];
      if (resumeData.personalInfo != null) requiredSections.add('personal');
      if (resumeData.experiences.isNotEmpty) requiredSections.add('experience');
      if (resumeData.education.isNotEmpty) requiredSections.add('education');
      if (resumeData.skills.isNotEmpty) requiredSections.add('skills');
      if (resumeData.projects.isNotEmpty) requiredSections.add('projects');
      if (resumeData.certifications.isNotEmpty) requiredSections.add('certifications');
      
      for (final section in requiredSections) {
        if (!template.config.supportedSections.contains(section)) {
          return false;
        }
      }
      
      return true;
    } catch (e) {
      return false;
    }
  }
  
  // Get recommended templates based on resume data
  static List<String> getRecommendedTemplates(ResumeData resumeData) {
    final templates = TemplateFactory.getAllTemplates();
    final recommendations = <String>[];
    
    for (final template in templates) {
      if (isTemplateCompatible(template.templateId, resumeData)) {
        recommendations.add(template.templateId);
      }
    }
    
    // Sort by category preference: professional first, then creative, then minimal
    recommendations.sort((a, b) {
      final templateA = TemplateFactory.getTemplate(a);
      final templateB = TemplateFactory.getTemplate(b);
      
      final categoryOrder = {'professional': 0, 'creative': 1, 'minimal': 2};
      final orderA = categoryOrder[templateA.category] ?? 3;
      final orderB = categoryOrder[templateB.category] ?? 3;
      
      return orderA.compareTo(orderB);
    });
    
    return recommendations;
  }
} 