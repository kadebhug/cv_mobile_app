// professional_sidebar_template.dart
import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import '../../../../shared/models/resume_models.dart';
import '../../../../shared/services/template_engine.dart';

// Extended data models to match the template requirements
class TemplateLanguage {
  final String name;
  final String proficiency; // Native, Advanced, Intermediate, Basic
  final int level; // 1-4 for visual bars

  TemplateLanguage({
    required this.name,
    required this.proficiency,
    required this.level,
  });
}

class ExtendedResumeData {
  final PersonalInfo? personalInfo;
  final List<Experience> experiences;
  final List<Education> education;
  final List<Skill> skills;
  final List<TemplateLanguage> languages;
  final List<Certification> certifications;
  final Uint8List? profileImage; // Optional profile photo

  ExtendedResumeData({
    this.personalInfo,
    this.experiences = const [],
    this.education = const [],
    this.skills = const [],
    this.languages = const [],
    this.certifications = const [],
    this.profileImage,
  });
}

// Professional Sidebar Template (matching the uploaded image)
class ProfessionalSidebarTemplate extends BaseTemplate {
  @override
  String get templateId => 'professional_sidebar';
  
  @override
  String get templateName => 'Professional Sidebar';
  
  @override
  String get description => 'Modern sidebar layout with dark accent';
  
  @override
  String get category => 'professional';
  
  @override
  TemplateConfig get config => TemplateConfig(
    pageFormat: PdfPageFormat.a4,
    margin: 0.0, // No margin for sidebar layout
    lineSpacing: 1.3,
    textStyles: {
      'header': pw.TextStyle(
        fontSize: 32,
        fontWeight: pw.FontWeight.bold,
        color: const PdfColor(0.22, 0.35, 0.35),
        letterSpacing: 2,
      ),
      'subheader': pw.TextStyle(
        fontSize: 16,
        color: const PdfColor(0.22, 0.35, 0.35),
        fontWeight: pw.FontWeight.bold,
      ),
      'sectionHeader': pw.TextStyle(
        fontSize: 16,
        fontWeight: pw.FontWeight.bold,
        color: const PdfColor(0.22, 0.35, 0.35),
        letterSpacing: 1,
      ),
      'jobTitle': pw.TextStyle(
        fontSize: 13,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.grey800,
      ),
      'company': pw.TextStyle(
        fontSize: 12,
        color: const PdfColor(0.22, 0.35, 0.35),
        fontWeight: pw.FontWeight.bold,
      ),
      'degree': pw.TextStyle(
        fontSize: 13,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.grey800,
      ),
      'school': pw.TextStyle(
        fontSize: 11,
        color: PdfColors.grey600,
      ),
      'body': pw.TextStyle(
        fontSize: 11,
        color: PdfColors.grey800,
        height: 1.3,
      ),
      'date': pw.TextStyle(
        fontSize: 11,
        color: PdfColors.grey600,
      ),
      'category': pw.TextStyle(
        fontSize: 14,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.white,
        letterSpacing: 1,
      ),
      'skill': pw.TextStyle(
        fontSize: 11,
        color: PdfColors.white,
        height: 1.3,
      ),
      'details': pw.TextStyle(
        fontSize: 11,
        color: PdfColors.grey600,
      ),
    },
    decorations: {},
    supportedSections: ['personal', 'experience', 'education', 'skills', 'languages', 'certifications'],
    supportsPhoto: true,
    supportsCustomColors: false,
  );

  @override
  pw.Widget buildResumeContent(ResumeData resumeData) {
    // Convert to extended data if needed
    final extendedData = _convertToExtendedData(resumeData);
    return buildSidebarLayout(extendedData);
  }

  pw.Widget buildSidebarLayout(ExtendedResumeData resumeData) {
    return pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        // Left Sidebar (Dark)
        pw.Container(
          width: 200,
          height: double.infinity,
          color: const PdfColor(0.22, 0.35, 0.35), // Dark teal color
          child: pw.Padding(
            padding: const pw.EdgeInsets.all(20),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                _buildProfileSection(resumeData.personalInfo, resumeData.profileImage),
                pw.SizedBox(height: 30),
                _buildContactSection(resumeData.personalInfo),
                pw.SizedBox(height: 30),
                _buildSkillsSection(resumeData.skills),
                pw.SizedBox(height: 30),
                _buildLanguagesSection(resumeData.languages),
              ],
            ),
          ),
        ),
        // Right Content Area (White)
        pw.Expanded(
          child: pw.Container(
            color: PdfColors.white,
            child: pw.Padding(
              padding: const pw.EdgeInsets.all(30),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  _buildNameHeader(resumeData.personalInfo),
                  pw.SizedBox(height: 25),
                  _buildProfessionalSummary(resumeData.personalInfo),
                  pw.SizedBox(height: 25),
                  _buildWorkHistory(resumeData.experiences),
                  pw.SizedBox(height: 25),
                  _buildEducationSection(resumeData.education),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  pw.Widget _buildProfileSection(PersonalInfo? info, Uint8List? profileImage) {
    return pw.Column(
      children: [
        // Profile Image
        if (profileImage != null)
          pw.Container(
            width: 120,
            height: 120,
            decoration: pw.BoxDecoration(
              borderRadius: pw.BorderRadius.circular(8),
              image: pw.DecorationImage(
                image: pw.MemoryImage(profileImage),
                fit: pw.BoxFit.cover,
              ),
            ),
          )
        else
          pw.Container(
            width: 120,
            height: 120,
            decoration: pw.BoxDecoration(
              borderRadius: pw.BorderRadius.circular(8),
              color: PdfColors.grey300,
            ),
            child: pw.Center(
              child: pw.Icon(
                pw.IconData(0xe7fd), // person icon
                size: 40,
                color: PdfColors.grey600,
              ),
            ),
          ),
      ],
    );
  }

  pw.Widget _buildContactSection(PersonalInfo? info) {
    if (info == null) return pw.SizedBox.shrink();
    
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        _buildSidebarSectionTitle('CONTACT'),
        pw.SizedBox(height: 15),
        _buildContactItem('✉', info.email),
        if (info.phone.isNotEmpty) _buildContactItem('📱', info.phone),
        if (info.address.isNotEmpty) _buildContactItem('📍', info.address),
        if (info.linkedinUrl != null) _buildContactItem('💼', info.linkedinUrl!),
        if (info.websiteUrl != null) _buildContactItem('🌐', info.websiteUrl!),
      ],
    );
  }

  pw.Widget _buildContactItem(String icon, String text) {
    return pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 12),
      child: pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(
            width: 20,
            child: pw.Text(
              icon,
              style: pw.TextStyle(
                fontSize: 12,
                color: PdfColors.white,
              ),
            ),
          ),
          pw.SizedBox(width: 8),
          pw.Expanded(
            child: pw.Text(
              text,
              style: pw.TextStyle(
                fontSize: 11,
                color: PdfColors.white,
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }

  pw.Widget _buildSkillsSection(List<Skill> skills) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        _buildSidebarSectionTitle('SKILLS'),
        pw.SizedBox(height: 15),
        ...skills.map((skill) => pw.Container(
              margin: const pw.EdgeInsets.only(bottom: 8),
              child: pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Container(
                    width: 6,
                    height: 6,
                    margin: const pw.EdgeInsets.only(top: 4, right: 8),
                    decoration: pw.BoxDecoration(
                      shape: pw.BoxShape.circle,
                      color: PdfColors.white,
                    ),
                  ),
                  pw.Expanded(
                    child: pw.Text(
                      skill.name,
                      style: pw.TextStyle(
                        fontSize: 11,
                        color: PdfColors.white,
                        height: 1.3,
                      ),
                    ),
                  ),
                ],
              ),
            )),
      ],
    );
  }

  pw.Widget _buildLanguagesSection(List<TemplateLanguage> languages) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        _buildSidebarSectionTitle('LANGUAGES'),
        pw.SizedBox(height: 15),
        ...languages.map((language) => pw.Container(
              margin: const pw.EdgeInsets.only(bottom: 15),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    language.name,
                    style: pw.TextStyle(
                      fontSize: 12,
                      color: PdfColors.white,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  pw.SizedBox(height: 4),
                  pw.Text(
                    language.proficiency,
                    style: pw.TextStyle(
                      fontSize: 10,
                      color: PdfColors.grey300,
                    ),
                  ),
                  pw.SizedBox(height: 6),
                  // Proficiency bars
                  pw.Row(
                    children: List.generate(4, (index) => pw.Container(
                          width: 25,
                          height: 4,
                          margin: const pw.EdgeInsets.only(right: 4),
                          decoration: pw.BoxDecoration(
                            borderRadius: pw.BorderRadius.circular(2),
                            color: index < language.level
                                ? PdfColors.white
                                : PdfColors.grey400,
                          ),
                        )),
                  ),
                ],
              ),
            )),
      ],
    );
  }

  pw.Widget _buildSidebarSectionTitle(String title) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          title,
          style: pw.TextStyle(
            fontSize: 14,
            fontWeight: pw.FontWeight.bold,
            color: PdfColors.white,
            letterSpacing: 1,
          ),
        ),
        pw.Container(
          width: 30,
          height: 2,
          color: PdfColors.white,
          margin: const pw.EdgeInsets.only(top: 5),
        ),
      ],
    );
  }

  pw.Widget _buildNameHeader(PersonalInfo? info) {
    if (info == null) return pw.SizedBox.shrink();
    
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          info.fullName.toUpperCase(),
          style: pw.TextStyle(
            fontSize: 32,
            fontWeight: pw.FontWeight.bold,
            color: const PdfColor(0.22, 0.35, 0.35),
            letterSpacing: 2,
          ),
        ),
        pw.Container(
          width: 100,
          height: 3,
          color: const PdfColor(0.22, 0.35, 0.35),
          margin: const pw.EdgeInsets.only(top: 8),
        ),
      ],
    );
  }

  pw.Widget _buildProfessionalSummary(PersonalInfo? info) {
    if (info == null || info.summary.isEmpty) return pw.SizedBox.shrink();
    
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        _buildMainSectionTitle('PROFESSIONAL SUMMARY'),
        pw.SizedBox(height: 12),
        pw.Text(
          info.summary,
          style: pw.TextStyle(
            fontSize: 11,
            height: 1.4,
            color: PdfColors.grey800,
          ),
          textAlign: pw.TextAlign.justify,
        ),
      ],
    );
  }

  pw.Widget _buildWorkHistory(List<Experience> experiences) {
    if (experiences.isEmpty) return pw.SizedBox.shrink();
    
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        _buildMainSectionTitle('WORK HISTORY'),
        pw.SizedBox(height: 15),
        ...experiences.map((exp) => _buildExperienceItem(exp)),
      ],
    );
  }

  pw.Widget _buildExperienceItem(Experience exp) {
    return pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 20),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          // Job Title and Date
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Expanded(
                child: pw.Text(
                  exp.jobTitle,
                  style: pw.TextStyle(
                    fontSize: 13,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.grey800,
                  ),
                ),
              ),
              pw.Text(
                exp.duration,
                style: pw.TextStyle(
                  fontSize: 11,
                  color: PdfColors.grey600,
                ),
              ),
            ],
          ),
          pw.SizedBox(height: 2),
          // Company and Location
          pw.Text(
            '${exp.companyName} - ${exp.location}',
            style: pw.TextStyle(
              fontSize: 12,
              color: const PdfColor(0.22, 0.35, 0.35),
              fontWeight: pw.FontWeight.bold,
            ),
          ),
          pw.SizedBox(height: 8),
          // Description (split into bullet points)
          ...exp.description.split('\n').where((line) => line.trim().isNotEmpty).map((bullet) => pw.Container(
                margin: const pw.EdgeInsets.only(bottom: 4),
                child: pw.Row(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Container(
                      width: 4,
                      height: 4,
                      margin: const pw.EdgeInsets.only(top: 6, right: 8),
                      decoration: pw.BoxDecoration(
                        shape: pw.BoxShape.circle,
                        color: const PdfColor(0.22, 0.35, 0.35),
                      ),
                    ),
                    pw.Expanded(
                      child: pw.Text(
                        bullet.trim(),
                        style: pw.TextStyle(
                          fontSize: 11,
                          height: 1.3,
                          color: PdfColors.grey800,
                        ),
                      ),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }

  pw.Widget _buildEducationSection(List<Education> educations) {
    if (educations.isEmpty) return pw.SizedBox.shrink();
    
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        _buildMainSectionTitle('EDUCATION'),
        pw.SizedBox(height: 15),
        ...educations.map((edu) => pw.Container(
              margin: const pw.EdgeInsets.only(bottom: 15),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    edu.degreeWithField,
                    style: pw.TextStyle(
                      fontSize: 13,
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColors.grey800,
                    ),
                  ),
                  pw.Text(
                    '${edu.schoolName} - ${edu.location} - ${edu.duration}',
                    style: pw.TextStyle(
                      fontSize: 11,
                      color: PdfColors.grey600,
                    ),
                  ),
                  if (edu.gpa != null)
                    pw.Text(
                      'GPA: ${edu.gpa}',
                      style: pw.TextStyle(
                        fontSize: 11,
                        color: PdfColors.grey600,
                      ),
                    ),
                ],
              ),
            )),
      ],
    );
  }

  pw.Widget _buildMainSectionTitle(String title) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          title,
          style: pw.TextStyle(
            fontSize: 16,
            fontWeight: pw.FontWeight.bold,
            color: const PdfColor(0.22, 0.35, 0.35),
            letterSpacing: 1,
          ),
        ),
        pw.Container(
          width: 50,
          height: 2,
          color: const PdfColor(0.22, 0.35, 0.35),
          margin: const pw.EdgeInsets.only(top: 5),
        ),
      ],
    );
  }

  // Helper method to convert basic ResumeData to ExtendedResumeData
  ExtendedResumeData _convertToExtendedData(ResumeData resumeData) {
    // Default languages if none provided
    final defaultLanguages = [
      TemplateLanguage(name: 'English', proficiency: 'Native', level: 4),
      TemplateLanguage(name: 'Arabic', proficiency: 'Native', level: 4),
    ];

    // Convert existing languages to template format
    final templateLanguages = resumeData.languages.isNotEmpty 
        ? resumeData.languages.map((lang) => TemplateLanguage(
            name: lang.name,
            proficiency: lang.proficiency,
            level: _getProficiencyLevel(lang.proficiency),
          )).toList()
        : defaultLanguages;

    return ExtendedResumeData(
      personalInfo: resumeData.personalInfo,
      experiences: resumeData.experiences,
      education: resumeData.education,
      skills: resumeData.skills,
      languages: templateLanguages,
      certifications: resumeData.certifications,
    );
  }

  int _getProficiencyLevel(String proficiency) {
    switch (proficiency.toLowerCase()) {
      case 'native':
        return 4;
      case 'advanced':
        return 3;
      case 'intermediate':
        return 2;
      case 'basic':
        return 1;
      default:
        return 2;
    }
  }
}

// Sample data matching the template structure
ExtendedResumeData getSampleSidebarResumeData() {
  return ExtendedResumeData(
    personalInfo: PersonalInfo(
      id: '1',
      resumeId: '1',
      firstName: 'Ahmed',
      lastName: 'Gulal',
      jobTitle: 'Business Analyst',
      email: 'ahmed.gulal@email.com',
      phone: '+971 50 123 4567',
      address: 'Abu Dhabi, UAE',
      city: 'Abu Dhabi',
      state: 'Abu Dhabi',
      zipCode: '00000',
      country: 'UAE',
      summary: 'Astute Business Analyst with 8-year background, successful at leading cross-functional teams to deliver targeted, effective technical solutions for enhanced company capabilities. Using SQL and Tableau expertise to achieve consistent growth within established targets. Able to work on 5+ software development projects at once under tight deadlines and without supervision.',
      linkedinUrl: 'linkedin.com/in/ahmedgulal',
      websiteUrl: 'ahmedgulal.com',
    ),
    experiences: [
      Experience(
        id: '1',
        resumeId: '1',
        companyName: 'McKinsey & Company',
        jobTitle: 'Business Analyst',
        location: 'Abu Dhabi',
        startDate: DateTime(2019, 2),
        endDate: null,
        isCurrent: true,
        description: 'Designed analytical solutions for business optimization projects, producing 20% market share gains.\nLed project demand evaluation, identifying risk mitigation opportunities for stakeholder cost savings.\nLiaised with team providers to verify business and technology alignment, recommending solutions that consistently met project specifications.',
        orderIndex: 0,
      ),
      Experience(
        id: '2',
        resumeId: '1',
        companyName: 'Accar, Dubai',
        jobTitle: 'Junior Business Analyst',
        location: 'Dubai',
        startDate: DateTime(2017, 3),
        endDate: DateTime(2019, 1),
        isCurrent: false,
        description: 'Analysed business, user, and technical requirements for proposed system solutions, resulting in 15% efficiency gains.\nPerformed data modelling and proposed suggestions for strategic and operational improvement changes.\nDeveloped and delivered user training, earning 98% positive user feedback.',
        orderIndex: 1,
      ),
      Experience(
        id: '3',
        resumeId: '1',
        companyName: 'Accar, Abu Dhabi',
        jobTitle: 'Business Analyst Intern',
        location: 'Abu Dhabi',
        startDate: DateTime(2016, 7),
        endDate: DateTime(2017, 2),
        isCurrent: false,
        description: 'Collaborated with Software Developers to automate business processes, reducing human error by 30%.\nCoordinated user acceptance testing including testing strategy, resource scheduling, and performance tracking.\nMapped process flows to facilitate accurate determination of technical requirements.',
        orderIndex: 2,
      ),
    ],
    education: [
      Education(
        id: '1',
        resumeId: '1',
        schoolName: 'Raha International School',
        degree: 'International Baccalaureate',
        fieldOfStudy: 'General Studies',
        location: 'Abu Dhabi, UAE',
        startDate: DateTime(2008, 9),
        endDate: DateTime(2010, 6),
        isCurrent: false,
        orderIndex: 0,
      ),
      Education(
        id: '2',
        resumeId: '1',
        schoolName: 'University of London',
        degree: 'Master of Arts',
        fieldOfStudy: 'Computer Science',
        location: 'United Kingdom',
        startDate: DateTime(2011, 9),
        endDate: DateTime(2013, 6),
        isCurrent: false,
        orderIndex: 1,
      ),
    ],
    skills: [
      Skill(id: '1', resumeId: '1', name: 'Software development', category: 'Technical', proficiencyLevel: 5, orderIndex: 0),
      Skill(id: '2', resumeId: '1', name: 'Agile methodologies', category: 'Methodology', proficiencyLevel: 5, orderIndex: 1),
      Skill(id: '3', resumeId: '1', name: 'Process mapping', category: 'Analysis', proficiencyLevel: 4, orderIndex: 2),
      Skill(id: '4', resumeId: '1', name: 'Oracle SQL Developer', category: 'Database', proficiencyLevel: 4, orderIndex: 3),
      Skill(id: '5', resumeId: '1', name: 'User experience testing', category: 'Testing', proficiencyLevel: 4, orderIndex: 4),
      Skill(id: '6', resumeId: '1', name: 'Risk analysis and management', category: 'Management', proficiencyLevel: 4, orderIndex: 5),
      Skill(id: '7', resumeId: '1', name: 'Gap analysis', category: 'Analysis', proficiencyLevel: 4, orderIndex: 6),
      Skill(id: '8', resumeId: '1', name: 'Solution analysis', category: 'Analysis', proficiencyLevel: 5, orderIndex: 7),
    ],
    languages: [
      TemplateLanguage(name: 'English', proficiency: 'Native', level: 4),
      TemplateLanguage(name: 'Arabic', proficiency: 'Advanced', level: 3),
    ],
    certifications: [
      Certification(
        id: '1',
        resumeId: '1',
        name: 'Certified Business Analysis Professional (CBAP)',
        issuingOrganization: 'IIBA',
        issueDate: DateTime(2018, 6),
        orderIndex: 0,
      ),
      Certification(
        id: '2',
        resumeId: '1',
        name: 'Agile Analysis Certification',
        issuingOrganization: 'Agile Alliance',
        issueDate: DateTime(2019, 3),
        orderIndex: 1,
      ),
      Certification(
        id: '3',
        resumeId: '1',
        name: 'SQL Server Certification',
        issuingOrganization: 'Microsoft',
        issueDate: DateTime(2017, 12),
        orderIndex: 2,
      ),
    ],
  );
}