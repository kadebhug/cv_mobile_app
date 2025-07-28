import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import '../models/resume_models.dart';
import 'dart:typed_data';
import 'resume_templates.dart';
import '../../features/resume/pages/templates/professional_template.dart';
import '../../features/resume/pages/templates/timeline_sidebar_template.dart';
import '../../features/resume/pages/templates/architect_template.dart';

// Base template interface
abstract class ResumeTemplate {
  String get templateId;
  String get templateName;
  String get description;
  String get category; // 'professional', 'creative', 'minimal', etc.
  
  // Generate PDF document
  Future<pw.Document> generatePDF(ResumeData resumeData);
  
  // Get template preview thumbnail
  Future<List<int>> generatePreview(ResumeData resumeData);
  
  // Get template configuration
  TemplateConfig get config;
}

// Template configuration
class TemplateConfig {
  final PdfPageFormat pageFormat;
  final double margin;
  final double lineSpacing;
  final Map<String, pw.TextStyle> textStyles;
  final Map<String, pw.BoxDecoration> decorations;
  final List<String> supportedSections;
  final bool supportsPhoto;
  final bool supportsCustomColors;

  TemplateConfig({
    this.pageFormat = PdfPageFormat.a4,
    this.margin = 20.0,
    this.lineSpacing = 1.2,
    required this.textStyles,
    required this.decorations,
    required this.supportedSections,
    this.supportsPhoto = true,
    this.supportsCustomColors = false,
  });
}

// Template factory
class TemplateFactory {
  static final Map<String, ResumeTemplate> _templates = {};
  
  static void registerTemplate(ResumeTemplate template) {
    _templates[template.templateId] = template;
  }
  
  static ResumeTemplate getTemplate(String templateId) {
    final template = _templates[templateId];
    if (template == null) {
      throw Exception('Template not found: $templateId');
    }
    return template;
  }
  
  static List<String> getAvailableTemplates() {
    return _templates.keys.toList();
  }
  
  static List<ResumeTemplate> getAllTemplates() {
    return _templates.values.toList();
  }
  
  static List<ResumeTemplate> getTemplatesByCategory(String category) {
    return _templates.values
        .where((template) => template.category == category)
        .toList();
  }
  
  // Initialize default templates
  static void initializeTemplates() {
    registerTemplate(ClassicTemplate());
    registerTemplate(ModernTemplate());
    registerTemplate(MinimalTemplate());
    registerTemplate(CreativeTemplate());
    // Register chronological as an alias for classic template
    registerTemplate(ChronologicalTemplate());
    // Register the new professional sidebar template
    registerTemplate(ProfessionalSidebarTemplate());
    // Register the new timeline sidebar template
    registerTemplate(TimelineSidebarTemplate());
    // Register the new architect template
    registerTemplate(ArchitectProfessionalTemplate());
  }
}

// Base template implementation with common functionality
abstract class BaseTemplate implements ResumeTemplate {
  @override
  Future<pw.Document> generatePDF(ResumeData resumeData) async {
    final document = pw.Document();
    
    document.addPage(
      pw.Page(
        pageFormat: config.pageFormat,
        margin: pw.EdgeInsets.all(config.margin),
        build: (context) => buildResumeContent(resumeData),
      ),
    );
    
    return document;
  }
  
  @override
  Future<List<int>> generatePreview(ResumeData resumeData) async {
    final document = await generatePDF(resumeData);
    return await document.save();
  }
  
  // Abstract method to be implemented by specific templates
  pw.Widget buildResumeContent(ResumeData resumeData);
  
  // Helper methods for common sections
  pw.Widget buildHeader(ResumeData resumeData) {
    if (resumeData.personalInfo == null) return pw.SizedBox.shrink();
    
    final info = resumeData.personalInfo!;
    
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          info.fullName,
          style: config.textStyles['header'] ?? pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold),
        ),
        pw.SizedBox(height: 8),
        pw.Text(
          info.jobTitle ?? '',
          style: config.textStyles['subheader'] ?? pw.TextStyle(fontSize: 16, color: PdfColors.grey700),
        ),
        pw.SizedBox(height: 12),
        pw.Row(
          children: [
            pw.Expanded(
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  if (info.email.isNotEmpty)
                    pw.Text(info.email, style: config.textStyles['body']),
                  if (info.phone.isNotEmpty)
                    pw.Text(info.phone, style: config.textStyles['body']),
                  if (info.address.isNotEmpty)
                    pw.Text(info.address, style: config.textStyles['body']),
                ],
              ),
            ),
            if (resumeData.personalInfo?.photoPath != null)
              pw.Container(
                width: 60,
                height: 60,
                decoration: pw.BoxDecoration(
                  shape: pw.BoxShape.circle,
                  border: pw.Border.all(color: PdfColors.grey300),
                ),
                child: pw.ClipOval(
                  child: pw.Image(
                    pw.MemoryImage(
                      // This would need to be implemented with actual image loading
                      Uint8List(0),
                    ),
                  ),
                ),
              ),
          ],
        ),
        if (info.summary.isNotEmpty) ...[
          pw.SizedBox(height: 16),
          pw.Text(
            'Summary',
            style: config.textStyles['sectionHeader'] ?? pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 8),
          pw.Text(
            info.summary,
            style: config.textStyles['body'] ?? pw.TextStyle(fontSize: 12),
          ),
        ],
      ],
    );
  }
  
  pw.Widget buildExperienceSection(ResumeData resumeData) {
    if (resumeData.experiences.isEmpty) return pw.SizedBox.shrink();
    
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          'Experience',
          style: config.textStyles['sectionHeader'] ?? pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
        ),
        pw.SizedBox(height: 12),
        ...resumeData.experiences.map((exp) => buildExperienceItem(exp)),
      ],
    );
  }
  
  pw.Widget buildExperienceItem(Experience experience) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Expanded(
              child: pw.Text(
                experience.jobTitle,
                style: config.textStyles['jobTitle'] ?? pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
              ),
            ),
            pw.Text(
              experience.duration,
              style: config.textStyles['date'] ?? pw.TextStyle(fontSize: 12, color: PdfColors.grey600),
            ),
          ],
        ),
        pw.Text(
          '${experience.companyName} - ${experience.location}',
          style: config.textStyles['company'] ?? pw.TextStyle(fontSize: 12, color: PdfColors.grey700),
        ),
        pw.SizedBox(height: 8),
        pw.Text(
          experience.description,
          style: config.textStyles['body'] ?? pw.TextStyle(fontSize: 12),
        ),
        pw.SizedBox(height: 16),
      ],
    );
  }
  
  pw.Widget buildEducationSection(ResumeData resumeData) {
    if (resumeData.education.isEmpty) return pw.SizedBox.shrink();
    
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          'Education',
          style: config.textStyles['sectionHeader'] ?? pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
        ),
        pw.SizedBox(height: 12),
        ...resumeData.education.map((edu) => buildEducationItem(edu)),
      ],
    );
  }
  
  pw.Widget buildEducationItem(Education education) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Expanded(
              child: pw.Text(
                education.degreeWithField,
                style: config.textStyles['degree'] ?? pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
              ),
            ),
            pw.Text(
              education.duration,
              style: config.textStyles['date'] ?? pw.TextStyle(fontSize: 12, color: PdfColors.grey600),
            ),
          ],
        ),
        pw.Text(
          '${education.schoolName} - ${education.location}',
          style: config.textStyles['school'] ?? pw.TextStyle(fontSize: 12, color: PdfColors.grey700),
        ),
        if (education.gpa != null || education.honors != null) ...[
          pw.SizedBox(height: 4),
          pw.Text(
            [
              if (education.gpa != null) 'GPA: ${education.gpa}',
              if (education.honors != null) education.honors,
            ].join(' • '),
            style: config.textStyles['details'] ?? pw.TextStyle(fontSize: 11, color: PdfColors.grey600),
          ),
        ],
        pw.SizedBox(height: 16),
      ],
    );
  }
  
  pw.Widget buildSkillsSection(ResumeData resumeData) {
    if (resumeData.skills.isEmpty) return pw.SizedBox.shrink();
    
    final skillsByCategory = <String, List<Skill>>{};
    for (final skill in resumeData.skills) {
      skillsByCategory.putIfAbsent(skill.category, () => []).add(skill);
    }
    
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          'Skills',
          style: config.textStyles['sectionHeader'] ?? pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
        ),
        pw.SizedBox(height: 12),
        ...skillsByCategory.entries.map((entry) => buildSkillCategory(entry.key, entry.value)),
      ],
    );
  }
  
  pw.Widget buildSkillCategory(String category, List<Skill> skills) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          category,
          style: config.textStyles['category'] ?? pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
        ),
        pw.SizedBox(height: 8),
        pw.Wrap(
          spacing: 8,
          runSpacing: 4,
          children: skills.map((skill) => pw.Container(
            padding: pw.EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: pw.BoxDecoration(
              color: PdfColors.grey200,
              borderRadius: pw.BorderRadius.circular(12),
            ),
            child: pw.Text(
              skill.name,
              style: config.textStyles['skill'] ?? pw.TextStyle(fontSize: 11),
            ),
          )).toList(),
        ),
        pw.SizedBox(height: 12),
      ],
    );
  }
} 