// timeline_sidebar_template.dart
import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import '../../../../shared/models/resume_models.dart';
import '../../../../shared/services/template_engine.dart';

// Additional data models for references
class Reference {
  final String name;
  final String position;
  final String company;
  final String phone;
  final String email;

  Reference({
    required this.name,
    required this.position,
    required this.company,
    required this.phone,
    required this.email,
  });
}

// Extended data model with references
class TimelineResumeData {
  final PersonalInfo? personalInfo;
  final List<Experience> experiences;
  final List<Education> educations;
  final List<Skill> skills;
  final List<Language> languages;
  final List<Reference> references;
  final Uint8List? profileImage;

  TimelineResumeData({
    this.personalInfo,
    this.experiences = const [],
    this.educations = const [],
    this.skills = const [],
    this.languages = const [],
    this.references = const [],
    this.profileImage,
  });
}

// Timeline Sidebar Template (matching Mariana Anderson design)
class TimelineSidebarTemplate extends BaseTemplate {
  @override
  String get templateId => 'timeline_sidebar';
  
  @override
  String get templateName => 'Timeline Sidebar';
  
  @override
  String get description => 'Modern timeline layout with sidebar';
  
  @override
  String get category => 'creative';
  
  @override
  TemplateConfig get config => TemplateConfig(
    pageFormat: PdfPageFormat.a4,
    margin: 0.0, // No margin for sidebar layout
    lineSpacing: 1.3,
    textStyles: {
      'header': pw.TextStyle(
        fontSize: 32,
        fontWeight: pw.FontWeight.normal,
        color: PdfColors.grey800,
        letterSpacing: 1,
      ),
      'subheader': pw.TextStyle(
        fontSize: 16,
        color: PdfColors.grey600,
        fontWeight: pw.FontWeight.normal,
        letterSpacing: 0.5,
      ),
      'sectionHeader': pw.TextStyle(
        fontSize: 18,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.grey800,
      ),
      'jobTitle': pw.TextStyle(
        fontSize: 13,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.grey800,
      ),
      'company': pw.TextStyle(
        fontSize: 11,
        color: PdfColors.grey600,
      ),
      'degree': pw.TextStyle(
        fontSize: 11,
        color: PdfColors.grey300,
        height: 1.3,
      ),
      'school': pw.TextStyle(
        fontSize: 10,
        color: PdfColors.grey400,
      ),
      'body': pw.TextStyle(
        fontSize: 11,
        height: 1.4,
        color: PdfColors.grey700,
      ),
      'date': pw.TextStyle(
        fontSize: 12,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.grey800,
      ),
      'category': pw.TextStyle(
        fontSize: 16,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.white,
      ),
      'skill': pw.TextStyle(
        fontSize: 11,
        color: PdfColors.grey300,
        height: 1.3,
      ),
      'details': pw.TextStyle(
        fontSize: 10,
        color: PdfColors.grey700,
      ),
    },
    decorations: {},
    supportedSections: ['personal', 'experience', 'education', 'skills', 'languages', 'references'],
    supportsPhoto: true,
    supportsCustomColors: false,
  );

  @override
  pw.Widget buildResumeContent(ResumeData resumeData) {
    // Convert to timeline data if needed
    final timelineData = _convertToTimelineData(resumeData);
    return buildTimelineLayout(timelineData);
  }

  pw.Widget buildTimelineLayout(TimelineResumeData resumeData) {
    return pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        // Left Sidebar (Dark)
        pw.Container(
          width: 200,
          height: double.infinity,
          color: const PdfColor(0.25, 0.25, 0.25), // Dark gray
          child: pw.Padding(
            padding: const pw.EdgeInsets.all(24),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                _buildCircularProfile(resumeData.profileImage),
                pw.SizedBox(height: 30),
                _buildContactSection(resumeData.personalInfo),
                pw.SizedBox(height: 30),
                _buildEducationSidebar(resumeData.educations),
                pw.SizedBox(height: 30),
                _buildExpertiseSection(resumeData.skills),
                pw.SizedBox(height: 30),
                _buildLanguageSection(resumeData.languages),
              ],
            ),
          ),
        ),
        // Right Content Area (White)
        pw.Expanded(
          child: pw.Container(
            color: PdfColors.white,
            child: pw.Padding(
              padding: const pw.EdgeInsets.all(32),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  _buildMainHeader(resumeData.personalInfo),
                  pw.SizedBox(height: 25),
                  _buildTimelineExperience(resumeData.experiences),
                  pw.SizedBox(height: 30),
                  _buildReferencesSection(resumeData.references),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  pw.Widget _buildCircularProfile(Uint8List? profileImage) {
    return pw.Center(
      child: pw.Container(
        width: 120,
        height: 120,
        decoration: pw.BoxDecoration(
          shape: pw.BoxShape.circle,
          color: PdfColors.white,
        ),
        child: pw.Container(
          margin: const pw.EdgeInsets.all(4),
          decoration: pw.BoxDecoration(
            shape: pw.BoxShape.circle,
            image: profileImage != null
                ? pw.DecorationImage(
                    image: pw.MemoryImage(profileImage),
                    fit: pw.BoxFit.cover,
                  )
                : null,
            color: profileImage == null ? PdfColors.grey300 : null,
          ),
          child: profileImage == null
              ? pw.Center(
                  child: pw.Icon(
                    pw.IconData(0xe7fd), // person icon
                    size: 40,
                    color: PdfColors.grey600,
                  ),
                )
              : null,
        ),
      ),
    );
  }

  pw.Widget _buildContactSection(PersonalInfo? info) {
    if (info == null) return pw.SizedBox.shrink();
    
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        _buildSidebarTitle('Contact'),
        pw.SizedBox(height: 15),
        _buildSidebarContactItem('Phone', info.phone),
        pw.SizedBox(height: 12),
        _buildSidebarContactItem('Email', info.email),
        pw.SizedBox(height: 12),
        _buildSidebarContactItem('Address', info.address),
      ],
    );
  }

  pw.Widget _buildSidebarContactItem(String label, String value) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          label,
          style: pw.TextStyle(
            fontSize: 12,
            fontWeight: pw.FontWeight.bold,
            color: PdfColors.white,
          ),
        ),
        pw.SizedBox(height: 4),
        pw.Text(
          value,
          style: pw.TextStyle(
            fontSize: 10,
            color: PdfColors.grey300,
            height: 1.3,
          ),
        ),
      ],
    );
  }

  pw.Widget _buildEducationSidebar(List<Education> educations) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        _buildSidebarTitle('Education'),
        pw.SizedBox(height: 15),
        ...educations.map((edu) => pw.Container(
              margin: const pw.EdgeInsets.only(bottom: 16),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    edu.duration,
                    style: pw.TextStyle(
                      fontSize: 12,
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColors.white,
                    ),
                  ),
                  pw.SizedBox(height: 4),
                  pw.Text(
                    edu.degreeWithField,
                    style: pw.TextStyle(
                      fontSize: 11,
                      color: PdfColors.grey300,
                      height: 1.3,
                    ),
                  ),
                  pw.Text(
                    edu.schoolName,
                    style: pw.TextStyle(
                      fontSize: 10,
                      color: PdfColors.grey400,
                    ),
                  ),
                ],
              ),
            )),
      ],
    );
  }

  pw.Widget _buildExpertiseSection(List<Skill> skills) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        _buildSidebarTitle('Expertise'),
        pw.SizedBox(height: 15),
        ...skills.map((skill) => pw.Container(
              margin: const pw.EdgeInsets.only(bottom: 8),
              child: pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Container(
                    width: 4,
                    height: 4,
                    margin: const pw.EdgeInsets.only(top: 6, right: 10),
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
                        color: PdfColors.grey300,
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

  pw.Widget _buildLanguageSection(List<Language> languages) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        _buildSidebarTitle('Language'),
        pw.SizedBox(height: 15),
        ...languages.map((language) => pw.Container(
              margin: const pw.EdgeInsets.only(bottom: 12),
              child: pw.Text(
                language.name,
                style: pw.TextStyle(
                  fontSize: 12,
                  color: PdfColors.grey300,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            )),
      ],
    );
  }

  pw.Widget _buildSidebarTitle(String title) {
    return pw.Text(
      title,
      style: pw.TextStyle(
        fontSize: 16,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.white,
      ),
    );
  }

  pw.Widget _buildMainHeader(PersonalInfo? info) {
    if (info == null) return pw.SizedBox.shrink();
    
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          info.fullName,
          style: pw.TextStyle(
            fontSize: 32,
            fontWeight: pw.FontWeight.normal,
            color: PdfColors.grey800,
            letterSpacing: 1,
          ),
        ),
        pw.Text(
          _extractJobTitle(info), // Extract job title from summary or use a default
          style: pw.TextStyle(
            fontSize: 16,
            color: PdfColors.grey600,
            fontWeight: pw.FontWeight.normal,
            letterSpacing: 0.5,
          ),
        ),
        pw.SizedBox(height: 20),
        pw.Text(
          info.summary,
          style: pw.TextStyle(
            fontSize: 11,
            height: 1.4,
            color: PdfColors.grey700,
          ),
          textAlign: pw.TextAlign.justify,
        ),
      ],
    );
  }

  pw.Widget _buildTimelineExperience(List<Experience> experiences) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        _buildMainSectionTitle('Experience'),
        pw.SizedBox(height: 20),
        ...experiences.asMap().entries.map((entry) {
          final index = entry.key;
          final exp = entry.value;
          final isLast = index == experiences.length - 1;
          return _buildTimelineItem(exp, isLast);
        }),
      ],
    );
  }

  pw.Widget _buildTimelineItem(Experience exp, bool isLast) {
    return pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        // Timeline marker
        pw.Column(
          children: [
            pw.Container(
              width: 12,
              height: 12,
              decoration: pw.BoxDecoration(
                shape: pw.BoxShape.circle,
                color: PdfColors.grey400,
              ),
            ),
            if (!isLast)
              pw.Container(
                width: 2,
                height: 80,
                color: PdfColors.grey300,
                margin: const pw.EdgeInsets.only(top: 8),
              ),
          ],
        ),
        pw.SizedBox(width: 20),
        // Content
        pw.Expanded(
          child: pw.Container(
            margin: const pw.EdgeInsets.only(bottom: 25),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  exp.duration,
                  style: pw.TextStyle(
                    fontSize: 12,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.grey800,
                  ),
                ),
                pw.Text(
                  '${exp.companyName} | ${exp.location}',
                  style: pw.TextStyle(
                    fontSize: 11,
                    color: PdfColors.grey600,
                  ),
                ),
                pw.SizedBox(height: 8),
                pw.Text(
                  exp.jobTitle,
                  style: pw.TextStyle(
                    fontSize: 13,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.grey800,
                  ),
                ),
                pw.SizedBox(height: 6),
                pw.Text(
                  exp.description, // Use description as paragraph
                  style: pw.TextStyle(
                    fontSize: 10,
                    height: 1.4,
                    color: PdfColors.grey700,
                  ),
                  textAlign: pw.TextAlign.justify,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  pw.Widget _buildReferencesSection(List<Reference> references) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        _buildMainSectionTitle('Reference'),
        pw.SizedBox(height: 20),
        pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: references.take(2).map((ref) => pw.Expanded(
                child: pw.Container(
                  margin: const pw.EdgeInsets.only(right: 20),
                  child: _buildReferenceItem(ref),
                ),
              )).toList(),
        ),
      ],
    );
  }

  pw.Widget _buildReferenceItem(Reference ref) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          ref.name,
          style: pw.TextStyle(
            fontSize: 14,
            fontWeight: pw.FontWeight.bold,
            color: PdfColors.grey800,
          ),
        ),
        pw.Text(
          '${ref.position}, ${ref.company}',
          style: pw.TextStyle(
            fontSize: 10,
            color: PdfColors.grey600,
          ),
        ),
        pw.SizedBox(height: 8),
        pw.RichText(
          text: pw.TextSpan(
            children: [
              pw.TextSpan(
                text: 'Phone: ',
                style: pw.TextStyle(
                  fontSize: 10,
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.grey700,
                ),
              ),
              pw.TextSpan(
                text: ref.phone,
                style: pw.TextStyle(
                  fontSize: 10,
                  color: PdfColors.grey700,
                ),
              ),
            ],
          ),
        ),
        pw.SizedBox(height: 4),
        pw.RichText(
          text: pw.TextSpan(
            children: [
              pw.TextSpan(
                text: 'Email: ',
                style: pw.TextStyle(
                  fontSize: 10,
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.grey700,
                ),
              ),
              pw.TextSpan(
                text: ref.email,
                style: pw.TextStyle(
                  fontSize: 10,
                  color: PdfColors.grey700,
                ),
              ),
            ],
          ),
        ),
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
            fontSize: 18,
            fontWeight: pw.FontWeight.bold,
            color: PdfColors.grey800,
          ),
        ),
        pw.Container(
          width: 50,
          height: 2,
          color: PdfColors.grey800,
          margin: const pw.EdgeInsets.only(top: 8),
        ),
      ],
    );
  }

  String _extractJobTitle(PersonalInfo info) {
    // You could extract this from the summary or have it as a separate field
    // For now, return a default based on experience or summary
    return info.jobTitle ?? 'Marketing Manager'; // This could be dynamic based on your data
  }

  // Helper method to convert basic ResumeData to TimelineResumeData
  TimelineResumeData _convertToTimelineData(ResumeData resumeData) {
    // Default references if none provided
    final defaultReferences = [
      Reference(
        name: 'Name Surname',
        position: 'Job position',
        company: 'Company Name',
        phone: '123-456-7890',
        email: 'hello@reallygreatsite.com',
      ),
      Reference(
        name: 'Name Surname',
        position: 'Job position',
        company: 'Company Name',
        phone: '123-456-7890',
        email: 'hello@reallygreatsite.com',
      ),
    ];

    return TimelineResumeData(
      personalInfo: resumeData.personalInfo,
      experiences: resumeData.experiences,
      educations: resumeData.education,
      skills: resumeData.skills,
      languages: resumeData.languages,
      references: defaultReferences,
    );
  }
}

// Sample data matching the Mariana Anderson template
TimelineResumeData getSampleTimelineResumeData() {
  return TimelineResumeData(
    personalInfo: PersonalInfo(
      id: '1',
      resumeId: '1',
      firstName: 'Mariana',
      lastName: 'Anderson',
      jobTitle: 'Marketing Manager',
      email: 'hello@reallygreatsite.com',
      phone: '123-456-7890',
      address: '123 Anywhere St, Any City',
      city: 'Any City',
      state: 'Any State',
      zipCode: '12345',
      country: 'Any Country',
      summary: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nullam pharetra in lorem at laoreet. Donec hendrerit libero eget est tempor, quis tempus arcu elementum. In elementum elit at dui tristique feugiat. Mauris convallis, mi at mattis malesuada, neque nulla volutpat dolor, hendrerit faucibus orci eget augue.',
              linkedinUrl: 'linkedin.com/in/marianaanderson',
        websiteUrl: 'marianaanderson.com',
    ),
    experiences: [
      Experience(
        id: '1',
        resumeId: '1',
        companyName: 'Company Name',
        jobTitle: 'Marketing Manager',
        location: '123 Anywhere St., Any City',
        startDate: DateTime(2019),
        endDate: DateTime(2022),
        isCurrent: false,
        description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nullam pharetra in lorem at laoreet. Donec hendrerit libero eget est tempor, quis tempus arcu elementum. In elementum elit at dui tristique feugiat. Mauris convallis, mi at mattis malesuada, neque nulla volutpat dolor, hendrerit faucibus orci eget augue. Proin luctus urna sit mauris sagittis dignissim. Sed in libero sed libero dictum dapibus. Vivamus fermentum mi eget lorem aliquet, vel tempus metus dignissim. Donec risus arcu, tristique et sollicitudin blandit, iaculis ut nisl. Integer rutrum ultrices fringilla.',
        orderIndex: 0,
      ),
      Experience(
        id: '2',
        resumeId: '1',
        companyName: 'Company Name',
        jobTitle: 'Marketing Specialist',
        location: '123 Anywhere St., Any City',
        startDate: DateTime(2017),
        endDate: DateTime(2019),
        isCurrent: false,
        description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nullam pharetra in lorem at laoreet. Donec hendrerit libero eget est tempor, quis tempus arcu elementum. In elementum elit at dui tristique feugiat. Mauris convallis, mi at mattis malesuada, neque nulla volutpat dolor, hendrerit faucibus orci eget augue. Proin luctus urna sit mauris sagittis dignissim. Sed in libero sed libero dictum dapibus. Vivamus fermentum mi eget lorem aliquet, vel tempus metus dignissim. Donec risus arcu, tristique et sollicitudin blandit, iaculis ut nisl. Integer rutrum ultrices fringilla.',
        orderIndex: 1,
      ),
      Experience(
        id: '3',
        resumeId: '1',
        companyName: 'Company Name',
        jobTitle: 'Marketing Assistant',
        location: '123 Anywhere St., Any City',
        startDate: DateTime(2015),
        endDate: DateTime(2017),
        isCurrent: false,
        description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nullam pharetra in lorem at laoreet. Donec hendrerit libero eget est tempor, quis tempus arcu elementum. In elementum elit at dui tristique feugiat. Mauris convallis, mi at mattis malesuada, neque nulla volutpat dolor, hendrerit faucibus orci eget augue. Proin luctus urna sit mauris sagittis dignissim. Sed in libero sed libero dictum dapibus. Vivamus fermentum mi eget lorem aliquet, vel tempus metus dignissim. Donec risus arcu, tristique et sollicitudin blandit, iaculis ut nisl. Integer rutrum ultrices fringilla.',
        orderIndex: 2,
      ),
    ],
    educations: [
      Education(
        id: '1',
        resumeId: '1',
        schoolName: 'University/College',
        degree: 'Enter Your Degree',
        fieldOfStudy: 'General Studies',
        location: 'Location',
        startDate: DateTime(2008),
        endDate: DateTime(2008),
        isCurrent: false,
        orderIndex: 0,
      ),
      Education(
        id: '2',
        resumeId: '1',
        schoolName: 'University/College',
        degree: 'Enter Your Degree',
        fieldOfStudy: 'General Studies',
        location: 'Location',
        startDate: DateTime(2008),
        endDate: DateTime(2008),
        isCurrent: false,
        orderIndex: 1,
      ),
    ],
    skills: [
      Skill(id: '1', resumeId: '1', name: 'UI/UX', category: 'Design', proficiencyLevel: 5, orderIndex: 0),
      Skill(id: '2', resumeId: '1', name: 'Visual Design', category: 'Design', proficiencyLevel: 5, orderIndex: 1),
      Skill(id: '3', resumeId: '1', name: 'Wireframes', category: 'Design', proficiencyLevel: 4, orderIndex: 2),
      Skill(id: '4', resumeId: '1', name: 'Storyboards', category: 'Design', proficiencyLevel: 4, orderIndex: 3),
      Skill(id: '5', resumeId: '1', name: 'User Flows', category: 'UX', proficiencyLevel: 4, orderIndex: 4),
      Skill(id: '6', resumeId: '1', name: 'Process Flows', category: 'UX', proficiencyLevel: 3, orderIndex: 5),
    ],
    languages: [
      Language(id: '1', resumeId: '1', name: 'English', proficiency: 'Native', orderIndex: 0),
      Language(id: '2', resumeId: '1', name: 'Spanish', proficiency: 'Intermediate', orderIndex: 1),
    ],
    references: [
      Reference(
        name: 'Name Surname',
        position: 'Job position',
        company: 'Company Name',
        phone: '123-456-7890',
        email: 'hello@reallygreatsite.com',
      ),
      Reference(
        name: 'Name Surname',
        position: 'Job position',
        company: 'Company Name',
        phone: '123-456-7890',
        email: 'hello@reallygreatsite.com',
      ),
    ],
  );
}