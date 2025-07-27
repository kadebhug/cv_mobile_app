import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import '../models/resume_models.dart';
import 'template_engine.dart';
import 'dart:typed_data';

// Classic Template - Traditional professional layout
class ClassicTemplate extends BaseTemplate {
  @override
  String get templateId => 'classic';
  
  @override
  String get templateName => 'Classic';
  
  @override
  String get description => 'Traditional & Professional';
  
  @override
  String get category => 'professional';
  
  @override
  TemplateConfig get config => TemplateConfig(
    pageFormat: PdfPageFormat.a4,
    margin: 25.0,
    lineSpacing: 1.3,
    textStyles: {
      'header': pw.TextStyle(
        fontSize: 28,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.black,
      ),
      'subheader': pw.TextStyle(
        fontSize: 16,
        color: PdfColors.grey700,
      ),
      'sectionHeader': pw.TextStyle(
        fontSize: 18,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.black,
      ),
      'jobTitle': pw.TextStyle(
        fontSize: 16,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.black,
      ),
      'company': pw.TextStyle(
        fontSize: 14,
        color: PdfColors.grey700,
      ),
      'degree': pw.TextStyle(
        fontSize: 16,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.black,
      ),
      'school': pw.TextStyle(
        fontSize: 14,
        color: PdfColors.grey700,
      ),
      'body': pw.TextStyle(
        fontSize: 12,
        color: PdfColors.black,
      ),
      'date': pw.TextStyle(
        fontSize: 12,
        color: PdfColors.grey600,
        fontWeight: pw.FontWeight.bold,
      ),
      'category': pw.TextStyle(
        fontSize: 14,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.black,
      ),
      'skill': pw.TextStyle(
        fontSize: 11,
        color: PdfColors.black,
      ),
      'details': pw.TextStyle(
        fontSize: 11,
        color: PdfColors.grey600,
      ),
    },
    decorations: {},
    supportedSections: ['personal', 'experience', 'education', 'skills', 'projects', 'certifications'],
    supportsPhoto: true,
    supportsCustomColors: false,
  );
  
  @override
  pw.Widget buildResumeContent(ResumeData resumeData) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        buildHeader(resumeData),
        pw.SizedBox(height: 24),
        buildExperienceSection(resumeData),
        pw.SizedBox(height: 24),
        buildEducationSection(resumeData),
        pw.SizedBox(height: 24),
        buildSkillsSection(resumeData),
        if (resumeData.projects.isNotEmpty) ...[
          pw.SizedBox(height: 24),
          buildProjectsSection(resumeData),
        ],
        if (resumeData.certifications.isNotEmpty) ...[
          pw.SizedBox(height: 24),
          buildCertificationsSection(resumeData),
        ],
      ],
    );
  }
  
  pw.Widget buildProjectsSection(ResumeData resumeData) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          'Projects',
          style: config.textStyles['sectionHeader'],
        ),
        pw.SizedBox(height: 12),
        ...resumeData.projects.map((project) => buildProjectItem(project)),
      ],
    );
  }
  
  pw.Widget buildProjectItem(Project project) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Expanded(
              child: pw.Text(
                project.name,
                style: config.textStyles['jobTitle'],
              ),
            ),
            pw.Text(
              project.duration,
              style: config.textStyles['date'],
            ),
          ],
        ),
        pw.Text(
          project.technologies,
          style: config.textStyles['company'],
        ),
        pw.SizedBox(height: 8),
        pw.Text(
          project.description,
          style: config.textStyles['body'],
        ),
        pw.SizedBox(height: 16),
      ],
    );
  }
  
  pw.Widget buildCertificationsSection(ResumeData resumeData) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          'Certifications',
          style: config.textStyles['sectionHeader'],
        ),
        pw.SizedBox(height: 12),
        ...resumeData.certifications.map((cert) => buildCertificationItem(cert)),
      ],
    );
  }
  
  pw.Widget buildCertificationItem(Certification certification) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Expanded(
              child: pw.Text(
                certification.name,
                style: config.textStyles['jobTitle'],
              ),
            ),
            pw.Text(
              '${certification.issueDate.year}',
              style: config.textStyles['date'],
            ),
          ],
        ),
        pw.Text(
          certification.issuingOrganization,
          style: config.textStyles['company'],
        ),
        if (certification.credentialId != null) ...[
          pw.SizedBox(height: 4),
          pw.Text(
            'ID: ${certification.credentialId}',
            style: config.textStyles['details'],
          ),
        ],
        pw.SizedBox(height: 16),
      ],
    );
  }
}

// Modern Template - Contemporary design with accent colors
class ModernTemplate extends BaseTemplate {
  @override
  String get templateId => 'modern';
  
  @override
  String get templateName => 'Modern';
  
  @override
  String get description => 'Creative & Contemporary';
  
  @override
  String get category => 'creative';
  
  @override
  TemplateConfig get config => TemplateConfig(
    pageFormat: PdfPageFormat.a4,
    margin: 30.0,
    lineSpacing: 1.4,
    textStyles: {
      'header': pw.TextStyle(
        fontSize: 32,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.blue900,
      ),
      'subheader': pw.TextStyle(
        fontSize: 18,
        color: PdfColors.blue700,
        fontWeight: pw.FontWeight.bold,
      ),
      'sectionHeader': pw.TextStyle(
        fontSize: 20,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.blue900,
      ),
      'jobTitle': pw.TextStyle(
        fontSize: 16,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.blue800,
      ),
      'company': pw.TextStyle(
        fontSize: 14,
        color: PdfColors.blue600,
        fontWeight: pw.FontWeight.bold,
      ),
      'degree': pw.TextStyle(
        fontSize: 16,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.blue800,
      ),
      'school': pw.TextStyle(
        fontSize: 14,
        color: PdfColors.blue600,
        fontWeight: pw.FontWeight.bold,
      ),
      'body': pw.TextStyle(
        fontSize: 12,
        color: PdfColors.black,
        lineSpacing: 1.5,
      ),
      'date': pw.TextStyle(
        fontSize: 12,
        color: PdfColors.blue600,
        fontWeight: pw.FontWeight.bold,
      ),
      'category': pw.TextStyle(
        fontSize: 14,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.blue800,
      ),
      'skill': pw.TextStyle(
        fontSize: 11,
        color: PdfColors.white,
      ),
      'details': pw.TextStyle(
        fontSize: 11,
        color: PdfColors.blue600,
      ),
    },
    decorations: {
      'skillChip': pw.BoxDecoration(
        color: PdfColors.blue600,
        borderRadius: pw.BorderRadius.circular(16),
      ),
    },
    supportedSections: ['personal', 'experience', 'education', 'skills', 'projects', 'certifications'],
    supportsPhoto: true,
    supportsCustomColors: true,
  );
  
  @override
  pw.Widget buildResumeContent(ResumeData resumeData) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        buildModernHeader(resumeData),
        pw.SizedBox(height: 32),
        buildExperienceSection(resumeData),
        pw.SizedBox(height: 32),
        buildEducationSection(resumeData),
        pw.SizedBox(height: 32),
        buildModernSkillsSection(resumeData),
        if (resumeData.projects.isNotEmpty) ...[
          pw.SizedBox(height: 32),
          buildProjectsSection(resumeData),
        ],
        if (resumeData.certifications.isNotEmpty) ...[
          pw.SizedBox(height: 32),
          buildCertificationsSection(resumeData),
        ],
      ],
    );
  }
  
  pw.Widget buildModernHeader(ResumeData resumeData) {
    if (resumeData.personalInfo == null) return pw.SizedBox.shrink();
    
    final info = resumeData.personalInfo!;
    
    return pw.Container(
      padding: pw.EdgeInsets.all(20),
      decoration: pw.BoxDecoration(
        color: PdfColors.blue50,
        borderRadius: pw.BorderRadius.circular(12),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            info.fullName,
            style: config.textStyles['header'],
          ),
          pw.SizedBox(height: 8),
          pw.Text(
            info.jobTitle ?? '',
            style: config.textStyles['subheader'],
          ),
          pw.SizedBox(height: 16),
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
                  width: 80,
                  height: 80,
                  decoration: pw.BoxDecoration(
                    shape: pw.BoxShape.circle,
                    border: pw.Border.all(color: PdfColors.blue300, width: 3),
                  ),
                  child: pw.ClipOval(
                    child: pw.Container(
                      color: PdfColors.grey300,
                      child: pw.Center(
                        child: pw.Text('Photo', style: pw.TextStyle(fontSize: 10)),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          if (info.summary.isNotEmpty) ...[
            pw.SizedBox(height: 20),
            pw.Container(
              padding: pw.EdgeInsets.all(16),
              decoration: pw.BoxDecoration(
                color: PdfColors.white,
                borderRadius: pw.BorderRadius.circular(8),
              ),
              child: pw.Text(
                info.summary,
                style: config.textStyles['body'],
              ),
            ),
          ],
        ],
      ),
    );
  }
  
  pw.Widget buildModernSkillsSection(ResumeData resumeData) {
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
          style: config.textStyles['sectionHeader'],
        ),
        pw.SizedBox(height: 16),
        ...skillsByCategory.entries.map((entry) => buildModernSkillCategory(entry.key, entry.value)),
      ],
    );
  }
  
  pw.Widget buildModernSkillCategory(String category, List<Skill> skills) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          category,
          style: config.textStyles['category'],
        ),
        pw.SizedBox(height: 12),
        pw.Wrap(
          spacing: 10,
          runSpacing: 8,
          children: skills.map((skill) => pw.Container(
            padding: pw.EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: config.decorations['skillChip']!,
            child: pw.Text(
              skill.name,
              style: config.textStyles['skill'],
            ),
          )).toList(),
        ),
        pw.SizedBox(height: 16),
      ],
    );
  }
  
  pw.Widget buildProjectsSection(ResumeData resumeData) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          'Projects',
          style: config.textStyles['sectionHeader'],
        ),
        pw.SizedBox(height: 16),
        ...resumeData.projects.map((project) => buildProjectItem(project)),
      ],
    );
  }
  
  pw.Widget buildProjectItem(Project project) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Expanded(
              child: pw.Text(
                project.name,
                style: config.textStyles['jobTitle'],
              ),
            ),
            pw.Text(
              project.duration,
              style: config.textStyles['date'],
            ),
          ],
        ),
        pw.Text(
          project.technologies,
          style: config.textStyles['company'],
        ),
        pw.SizedBox(height: 8),
        pw.Text(
          project.description,
          style: config.textStyles['body'],
        ),
        pw.SizedBox(height: 20),
      ],
    );
  }
  
  pw.Widget buildCertificationsSection(ResumeData resumeData) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          'Certifications',
          style: config.textStyles['sectionHeader'],
        ),
        pw.SizedBox(height: 16),
        ...resumeData.certifications.map((cert) => buildCertificationItem(cert)),
      ],
    );
  }
  
  pw.Widget buildCertificationItem(Certification certification) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Expanded(
              child: pw.Text(
                certification.name,
                style: config.textStyles['jobTitle'],
              ),
            ),
            pw.Text(
              '${certification.issueDate.year}',
              style: config.textStyles['date'],
            ),
          ],
        ),
        pw.Text(
          certification.issuingOrganization,
          style: config.textStyles['company'],
        ),
        if (certification.credentialId != null) ...[
          pw.SizedBox(height: 4),
          pw.Text(
            'ID: ${certification.credentialId}',
            style: config.textStyles['details'],
          ),
        ],
        pw.SizedBox(height: 20),
      ],
    );
  }
}

// Minimal Template - Clean and simple design
class MinimalTemplate extends BaseTemplate {
  @override
  String get templateId => 'minimal';
  
  @override
  String get templateName => 'Minimal';
  
  @override
  String get description => 'Clean & Simple';
  
  @override
  String get category => 'minimal';
  
  @override
  TemplateConfig get config => TemplateConfig(
    pageFormat: PdfPageFormat.a4,
    margin: 35.0,
    lineSpacing: 1.6,
    textStyles: {
      'header': pw.TextStyle(
        fontSize: 24,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.black,
      ),
      'subheader': pw.TextStyle(
        fontSize: 14,
        color: PdfColors.grey600,
        fontWeight: pw.FontWeight.bold,
      ),
      'sectionHeader': pw.TextStyle(
        fontSize: 16,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.black,
      ),
      'jobTitle': pw.TextStyle(
        fontSize: 14,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.black,
      ),
      'company': pw.TextStyle(
        fontSize: 12,
        color: PdfColors.grey600,
        fontWeight: pw.FontWeight.bold,
      ),
      'degree': pw.TextStyle(
        fontSize: 14,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.black,
      ),
      'school': pw.TextStyle(
        fontSize: 12,
        color: PdfColors.grey600,
        fontWeight: pw.FontWeight.bold,
      ),
      'body': pw.TextStyle(
        fontSize: 11,
        color: PdfColors.black,
        lineSpacing: 1.8,
      ),
      'date': pw.TextStyle(
        fontSize: 11,
        color: PdfColors.grey500,
        fontWeight: pw.FontWeight.bold,
      ),
      'category': pw.TextStyle(
        fontSize: 12,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.black,
      ),
      'skill': pw.TextStyle(
        fontSize: 10,
        color: PdfColors.black,
      ),
      'details': pw.TextStyle(
        fontSize: 10,
        color: PdfColors.grey500,
      ),
    },
    decorations: {},
    supportedSections: ['personal', 'experience', 'education', 'skills', 'projects', 'certifications'],
    supportsPhoto: false,
    supportsCustomColors: false,
  );
  
  @override
  pw.Widget buildResumeContent(ResumeData resumeData) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        buildMinimalHeader(resumeData),
        pw.SizedBox(height: 40),
        buildExperienceSection(resumeData),
        pw.SizedBox(height: 40),
        buildEducationSection(resumeData),
        pw.SizedBox(height: 40),
        buildMinimalSkillsSection(resumeData),
        if (resumeData.projects.isNotEmpty) ...[
          pw.SizedBox(height: 40),
          buildProjectsSection(resumeData),
        ],
        if (resumeData.certifications.isNotEmpty) ...[
          pw.SizedBox(height: 40),
          buildCertificationsSection(resumeData),
        ],
      ],
    );
  }
  
  pw.Widget buildMinimalHeader(ResumeData resumeData) {
    if (resumeData.personalInfo == null) return pw.SizedBox.shrink();
    
    final info = resumeData.personalInfo!;
    
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          info.fullName,
          style: config.textStyles['header'],
        ),
        pw.SizedBox(height: 8),
        pw.Text(
          info.jobTitle ?? '',
          style: config.textStyles['subheader'],
        ),
        pw.SizedBox(height: 16),
        pw.Column(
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
        if (info.summary.isNotEmpty) ...[
          pw.SizedBox(height: 24),
          pw.Text(
            info.summary,
            style: config.textStyles['body'],
          ),
        ],
      ],
    );
  }
  
  pw.Widget buildMinimalSkillsSection(ResumeData resumeData) {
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
          style: config.textStyles['sectionHeader'],
        ),
        pw.SizedBox(height: 16),
        ...skillsByCategory.entries.map((entry) => buildMinimalSkillCategory(entry.key, entry.value)),
      ],
    );
  }
  
  pw.Widget buildMinimalSkillCategory(String category, List<Skill> skills) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          category,
          style: config.textStyles['category'],
        ),
        pw.SizedBox(height: 8),
        pw.Text(
          skills.map((skill) => skill.name).join(' • '),
          style: config.textStyles['skill'],
        ),
        pw.SizedBox(height: 16),
      ],
    );
  }
  
  pw.Widget buildProjectsSection(ResumeData resumeData) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          'Projects',
          style: config.textStyles['sectionHeader'],
        ),
        pw.SizedBox(height: 16),
        ...resumeData.projects.map((project) => buildProjectItem(project)),
      ],
    );
  }
  
  pw.Widget buildProjectItem(Project project) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Expanded(
              child: pw.Text(
                project.name,
                style: config.textStyles['jobTitle'],
              ),
            ),
            pw.Text(
              project.duration,
              style: config.textStyles['date'],
            ),
          ],
        ),
        pw.Text(
          project.technologies,
          style: config.textStyles['company'],
        ),
        pw.SizedBox(height: 8),
        pw.Text(
          project.description,
          style: config.textStyles['body'],
        ),
        pw.SizedBox(height: 20),
      ],
    );
  }
  
  pw.Widget buildCertificationsSection(ResumeData resumeData) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          'Certifications',
          style: config.textStyles['sectionHeader'],
        ),
        pw.SizedBox(height: 16),
        ...resumeData.certifications.map((cert) => buildCertificationItem(cert)),
      ],
    );
  }
  
  pw.Widget buildCertificationItem(Certification certification) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Expanded(
              child: pw.Text(
                certification.name,
                style: config.textStyles['jobTitle'],
              ),
            ),
            pw.Text(
              '${certification.issueDate.year}',
              style: config.textStyles['date'],
            ),
          ],
        ),
        pw.Text(
          certification.issuingOrganization,
          style: config.textStyles['company'],
        ),
        if (certification.credentialId != null) ...[
          pw.SizedBox(height: 4),
          pw.Text(
            'ID: ${certification.credentialId}',
            style: config.textStyles['details'],
          ),
        ],
        pw.SizedBox(height: 20),
      ],
    );
  }
}

// Creative Template - Artistic and unique design
class CreativeTemplate extends BaseTemplate {
  @override
  String get templateId => 'creative';
  
  @override
  String get templateName => 'Creative';
  
  @override
  String get description => 'Artistic & Unique';
  
  @override
  String get category => 'creative';
  
  @override
  TemplateConfig get config => TemplateConfig(
    pageFormat: PdfPageFormat.a4,
    margin: 25.0,
    lineSpacing: 1.4,
    textStyles: {
      'header': pw.TextStyle(
        fontSize: 36,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.purple900,
      ),
      'subheader': pw.TextStyle(
        fontSize: 18,
        color: PdfColors.purple700,
        fontWeight: pw.FontWeight.bold,
      ),
      'sectionHeader': pw.TextStyle(
        fontSize: 22,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.purple800,
      ),
      'jobTitle': pw.TextStyle(
        fontSize: 16,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.purple800,
      ),
      'company': pw.TextStyle(
        fontSize: 14,
        color: PdfColors.purple600,
        fontWeight: pw.FontWeight.bold,
      ),
      'degree': pw.TextStyle(
        fontSize: 16,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.purple800,
      ),
      'school': pw.TextStyle(
        fontSize: 14,
        color: PdfColors.purple600,
        fontWeight: pw.FontWeight.bold,
      ),
      'body': pw.TextStyle(
        fontSize: 12,
        color: PdfColors.black,
        lineSpacing: 1.5,
      ),
      'date': pw.TextStyle(
        fontSize: 12,
        color: PdfColors.purple600,
        fontWeight: pw.FontWeight.bold,
      ),
      'category': pw.TextStyle(
        fontSize: 14,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.purple800,
      ),
      'skill': pw.TextStyle(
        fontSize: 11,
        color: PdfColors.white,
      ),
      'details': pw.TextStyle(
        fontSize: 11,
        color: PdfColors.purple600,
      ),
    },
    decorations: {
      'skillChip': pw.BoxDecoration(
        gradient: pw.LinearGradient(
          colors: [PdfColors.purple600, PdfColors.purple800],
        ),
        borderRadius: pw.BorderRadius.circular(20),
      ),
    },
    supportedSections: ['personal', 'experience', 'education', 'skills', 'projects', 'certifications'],
    supportsPhoto: true,
    supportsCustomColors: true,
  );
  
  @override
  pw.Widget buildResumeContent(ResumeData resumeData) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        buildCreativeHeader(resumeData),
        pw.SizedBox(height: 30),
        buildExperienceSection(resumeData),
        pw.SizedBox(height: 30),
        buildEducationSection(resumeData),
        pw.SizedBox(height: 30),
        buildCreativeSkillsSection(resumeData),
        if (resumeData.projects.isNotEmpty) ...[
          pw.SizedBox(height: 30),
          buildProjectsSection(resumeData),
        ],
        if (resumeData.certifications.isNotEmpty) ...[
          pw.SizedBox(height: 30),
          buildCertificationsSection(resumeData),
        ],
      ],
    );
  }
  
  pw.Widget buildCreativeHeader(ResumeData resumeData) {
    if (resumeData.personalInfo == null) return pw.SizedBox.shrink();
    
    final info = resumeData.personalInfo!;
    
    return pw.Container(
      padding: pw.EdgeInsets.all(25),
      decoration: pw.BoxDecoration(
        gradient: pw.LinearGradient(
          colors: [PdfColors.purple50, PdfColors.purple100],
        ),
        borderRadius: pw.BorderRadius.circular(16),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            info.fullName,
            style: config.textStyles['header'],
          ),
          pw.SizedBox(height: 8),
          pw.Text(
            info.jobTitle ?? '',
            style: config.textStyles['subheader'],
          ),
          pw.SizedBox(height: 20),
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
                  width: 100,
                  height: 100,
                  decoration: pw.BoxDecoration(
                    shape: pw.BoxShape.circle,
                    border: pw.Border.all(color: PdfColors.purple300, width: 4),
                  ),
                  child: pw.ClipOval(
                    child: pw.Container(
                      color: PdfColors.grey300,
                      child: pw.Center(
                        child: pw.Text('Photo', style: pw.TextStyle(fontSize: 10)),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          if (info.summary.isNotEmpty) ...[
            pw.SizedBox(height: 24),
            pw.Container(
              padding: pw.EdgeInsets.all(20),
              decoration: pw.BoxDecoration(
                color: PdfColors.white,
                borderRadius: pw.BorderRadius.circular(12),
              ),
              child: pw.Text(
                info.summary,
                style: config.textStyles['body'],
              ),
            ),
          ],
        ],
      ),
    );
  }
  
  pw.Widget buildCreativeSkillsSection(ResumeData resumeData) {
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
          style: config.textStyles['sectionHeader'],
        ),
        pw.SizedBox(height: 16),
        ...skillsByCategory.entries.map((entry) => buildCreativeSkillCategory(entry.key, entry.value)),
      ],
    );
  }
  
  pw.Widget buildCreativeSkillCategory(String category, List<Skill> skills) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          category,
          style: config.textStyles['category'],
        ),
        pw.SizedBox(height: 12),
        pw.Wrap(
          spacing: 12,
          runSpacing: 10,
          children: skills.map((skill) => pw.Container(
            padding: pw.EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: config.decorations['skillChip']!,
            child: pw.Text(
              skill.name,
              style: config.textStyles['skill'],
            ),
          )).toList(),
        ),
        pw.SizedBox(height: 16),
      ],
    );
  }
  
  pw.Widget buildProjectsSection(ResumeData resumeData) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          'Projects',
          style: config.textStyles['sectionHeader'],
        ),
        pw.SizedBox(height: 16),
        ...resumeData.projects.map((project) => buildProjectItem(project)),
      ],
    );
  }
  
  pw.Widget buildProjectItem(Project project) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Expanded(
              child: pw.Text(
                project.name,
                style: config.textStyles['jobTitle'],
              ),
            ),
            pw.Text(
              project.duration,
              style: config.textStyles['date'],
            ),
          ],
        ),
        pw.Text(
          project.technologies,
          style: config.textStyles['company'],
        ),
        pw.SizedBox(height: 8),
        pw.Text(
          project.description,
          style: config.textStyles['body'],
        ),
        pw.SizedBox(height: 20),
      ],
    );
  }
  
  pw.Widget buildCertificationsSection(ResumeData resumeData) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          'Certifications',
          style: config.textStyles['sectionHeader'],
        ),
        pw.SizedBox(height: 16),
        ...resumeData.certifications.map((cert) => buildCertificationItem(cert)),
      ],
    );
  }
  
  pw.Widget buildCertificationItem(Certification certification) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Expanded(
              child: pw.Text(
                certification.name,
                style: config.textStyles['jobTitle'],
              ),
            ),
            pw.Text(
              '${certification.issueDate.year}',
              style: config.textStyles['date'],
            ),
          ],
        ),
        pw.Text(
          certification.issuingOrganization,
          style: config.textStyles['company'],
        ),
        if (certification.credentialId != null) ...[
          pw.SizedBox(height: 4),
          pw.Text(
            'ID: ${certification.credentialId}',
            style: config.textStyles['details'],
          ),
        ],
        pw.SizedBox(height: 20),
      ],
    );
  }
}

// Chronological Template - Alias for Classic template (traditional chronological format)
class ChronologicalTemplate extends BaseTemplate {
  @override
  String get templateId => 'chronological';
  
  @override
  String get templateName => 'Chronological';
  
  @override
  String get description => 'Traditional format with work experience listed in reverse chronological order';
  
  @override
  String get category => 'professional';
  
  @override
  TemplateConfig get config => TemplateConfig(
    pageFormat: PdfPageFormat.a4,
    margin: 25.0,
    lineSpacing: 1.3,
    textStyles: {
      'header': pw.TextStyle(
        fontSize: 28,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.black,
      ),
      'subheader': pw.TextStyle(
        fontSize: 16,
        color: PdfColors.grey700,
      ),
      'sectionHeader': pw.TextStyle(
        fontSize: 18,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.black,
      ),
      'jobTitle': pw.TextStyle(
        fontSize: 16,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.black,
      ),
      'company': pw.TextStyle(
        fontSize: 14,
        color: PdfColors.grey700,
      ),
      'degree': pw.TextStyle(
        fontSize: 16,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.black,
      ),
      'school': pw.TextStyle(
        fontSize: 14,
        color: PdfColors.grey700,
      ),
      'body': pw.TextStyle(
        fontSize: 12,
        color: PdfColors.black,
      ),
      'date': pw.TextStyle(
        fontSize: 12,
        color: PdfColors.grey600,
        fontWeight: pw.FontWeight.bold,
      ),
      'category': pw.TextStyle(
        fontSize: 14,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.black,
      ),
      'skill': pw.TextStyle(
        fontSize: 11,
        color: PdfColors.black,
      ),
      'details': pw.TextStyle(
        fontSize: 11,
        color: PdfColors.grey600,
      ),
    },
    decorations: {},
    supportedSections: ['personal', 'experience', 'education', 'skills', 'projects', 'certifications'],
    supportsPhoto: true,
    supportsCustomColors: false,
  );
  
  @override
  pw.Widget buildResumeContent(ResumeData resumeData) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        buildHeader(resumeData),
        pw.SizedBox(height: 24),
        buildExperienceSection(resumeData),
        pw.SizedBox(height: 24),
        buildEducationSection(resumeData),
        pw.SizedBox(height: 24),
        buildSkillsSection(resumeData),
        if (resumeData.projects.isNotEmpty) ...[
          pw.SizedBox(height: 24),
          buildProjectsSection(resumeData),
        ],
        if (resumeData.certifications.isNotEmpty) ...[
          pw.SizedBox(height: 24),
          buildCertificationsSection(resumeData),
        ],
      ],
    );
  }
  
  pw.Widget buildProjectsSection(ResumeData resumeData) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          'Projects',
          style: config.textStyles['sectionHeader'],
        ),
        pw.SizedBox(height: 16),
        ...resumeData.projects.map((project) => buildProjectItem(project)),
      ],
    );
  }
  
  pw.Widget buildProjectItem(Project project) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Expanded(
              child: pw.Text(
                project.name,
                style: config.textStyles['jobTitle'],
              ),
            ),
            pw.Text(
              project.duration,
              style: config.textStyles['date'],
            ),
          ],
        ),
        pw.Text(
          project.technologies,
          style: config.textStyles['company'],
        ),
        pw.SizedBox(height: 8),
        pw.Text(
          project.description,
          style: config.textStyles['body'],
        ),
        pw.SizedBox(height: 20),
      ],
    );
  }
  
  pw.Widget buildCertificationsSection(ResumeData resumeData) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          'Certifications',
          style: config.textStyles['sectionHeader'],
        ),
        pw.SizedBox(height: 16),
        ...resumeData.certifications.map((cert) => buildCertificationItem(cert)),
      ],
    );
  }
  
  pw.Widget buildCertificationItem(Certification certification) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Expanded(
              child: pw.Text(
                certification.name,
                style: config.textStyles['jobTitle'],
              ),
            ),
            pw.Text(
              '${certification.issueDate.year}',
              style: config.textStyles['date'],
            ),
          ],
        ),
        pw.Text(
          certification.issuingOrganization,
          style: config.textStyles['company'],
        ),
        if (certification.credentialId != null) ...[
          pw.SizedBox(height: 4),
          pw.Text(
            'ID: ${certification.credentialId}',
            style: config.textStyles['details'],
          ),
        ],
        pw.SizedBox(height: 20),
      ],
    );
  }
} 