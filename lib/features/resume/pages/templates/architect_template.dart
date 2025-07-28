// architect_professional_template.dart
import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../../shared/models/resume_models.dart';
import '../../../../shared/services/template_engine.dart';

// Extended PersonalInfo for this template
class ArchitectPersonalInfo {
  final String name;
  final String email;
  final String phone;
  final String address;
  final String summary;
  final String degree; // e.g., "B.Ar"
  final String jobTitle; // e.g., "MID-LEVEL ARCHITECT"
  final String placeOfBirth;
  final String dateOfBirth;
  final String gender;
  final String maritalStatus;
  final String city;
  final String country;
  final String citizenship;
  final String linkedIn;
  final String website;
  final String facebook;
  final String instagram;

  ArchitectPersonalInfo({
    required this.name,
    required this.email,
    required this.phone,
    required this.address,
    required this.summary,
    required this.degree,
    required this.jobTitle,
    required this.placeOfBirth,
    required this.dateOfBirth,
    required this.gender,
    required this.maritalStatus,
    required this.city,
    required this.country,
    required this.citizenship,
    required this.linkedIn,
    required this.website,
    required this.facebook,
    required this.instagram,
  });
}

// Organization Experience model
class OrganizationExperience {
  final String organization;
  final String position;
  final String startDate;
  final String endDate;

  OrganizationExperience({
    required this.organization,
    required this.position,
    required this.startDate,
    required this.endDate,
  });
}

// Hobby model for architect template
class ArchitectHobby {
  final String name;

  ArchitectHobby({required this.name});
}

// Architect Resume Data model
class ArchitectResumeData {
  final ArchitectPersonalInfo personalInfo;
  final List<Experience> workExperiences;
  final List<Education> educations;
  final List<OrganizationExperience> organizationExperiences;
  final List<Skill> skills;
  final List<ArchitectHobby> hobbies;
  final Uint8List? profileImage;

  ArchitectResumeData({
    required this.personalInfo,
    required this.workExperiences,
    required this.educations,
    required this.organizationExperiences,
    required this.skills,
    required this.hobbies,
    this.profileImage,
  });
}

// Architect Professional Template
class ArchitectProfessionalTemplate implements ResumeTemplate {
  @override
  String get templateId => 'architect';

  @override
  String get templateName => 'Architect Professional';

  @override
  String get description => 'Professional architect template with detailed personal information and organization experiences';

  @override
  String get category => 'professional';

  @override
  Future<pw.Document> generatePDF(ResumeData resumeData) async {
    // Convert to architect data if needed
    final architectData = _convertToArchitectData(resumeData);
    return await generateArchitectPDF(architectData);
  }

  @override
  Future<List<int>> generatePreview(ResumeData resumeData) async {
    final document = await generatePDF(resumeData);
    return await document.save();
  }

  @override
  TemplateConfig get config => TemplateConfig(
    pageFormat: PdfPageFormat.a4,
    margin: 0.0,
    lineSpacing: 1.2,
    textStyles: {
      'header': pw.TextStyle(
        fontSize: 28,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.white,
      ),
      'subheader': pw.TextStyle(
        fontSize: 14,
        color: PdfColors.white,
        letterSpacing: 1,
      ),
      'sectionHeader': pw.TextStyle(
        fontSize: 12,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.white,
      ),
      'body': pw.TextStyle(
        fontSize: 11,
        color: PdfColors.grey800,
      ),
      'label': pw.TextStyle(
        fontSize: 10,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.grey800,
      ),
      'value': pw.TextStyle(
        fontSize: 9,
        color: PdfColors.grey700,
      ),
    },
    decorations: {},
    supportedSections: ['personal', 'experience', 'education', 'skills', 'hobbies', 'projects', 'certifications', 'languages'],
    supportsPhoto: true,
    supportsCustomColors: false,
  );

  Future<pw.Document> generateArchitectPDF(ArchitectResumeData resumeData) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: pw.EdgeInsets.zero,
        build: (context) => pw.Column(
          children: [
            // Header Section
            _buildHeader(resumeData.personalInfo, resumeData.profileImage),
            // Main Content
            pw.Expanded(
              child: pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  // Left Column
                  pw.Container(
                    width: 200,
                    color: PdfColors.white,
                    child: pw.Padding(
                      padding: const pw.EdgeInsets.all(20),
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          _buildPersonalDataSection(resumeData.personalInfo),
                          pw.SizedBox(height: 30),
                          _buildHobbiesSection(resumeData.hobbies),
                        ],
                      ),
                    ),
                  ),
                  // Right Column
                  pw.Expanded(
                    child: pw.Container(
                      color: PdfColors.white,
                      child: pw.Padding(
                        padding: const pw.EdgeInsets.all(20),
                        child: pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            _buildAboutMeSection(resumeData.personalInfo.summary),
                            pw.SizedBox(height: 25),
                            _buildEducationalBackground(resumeData.educations),
                            pw.SizedBox(height: 25),
                            _buildOrganizationExperiences(resumeData.organizationExperiences),
                            pw.SizedBox(height: 25),
                            _buildWorkExperiences(resumeData.workExperiences),
                            pw.SizedBox(height: 25),
                            _buildSkillsSection(resumeData.skills),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );

    return pdf;
  }

  pw.Widget _buildHeader(ArchitectPersonalInfo info, Uint8List? profileImage) {
    return pw.Container(
      width: double.infinity,
      color: const PdfColor(0.36, 0.51, 0.52), // Teal color
      child: pw.Padding(
        padding: const pw.EdgeInsets.all(25),
        child: pw.Row(
          children: [
            // Profile Image
            pw.Container(
              width: 100,
              height: 100,
              decoration: pw.BoxDecoration(
                shape: pw.BoxShape.circle,
                color: PdfColors.white,
              ),
              child: pw.Container(
                margin: const pw.EdgeInsets.all(3),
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
            pw.SizedBox(width: 25),
            // Name and Title
            pw.Expanded(
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                mainAxisAlignment: pw.MainAxisAlignment.center,
                children: [
                  pw.Text(
                    '${info.name}, ${info.degree}',
                    style: pw.TextStyle(
                      fontSize: 28,
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColors.white,
                    ),
                  ),
                  pw.SizedBox(height: 5),
                  pw.Text(
                    info.jobTitle,
                    style: pw.TextStyle(
                      fontSize: 14,
                      color: PdfColors.white,
                      letterSpacing: 1,
                    ),
                  ),
                  pw.SizedBox(height: 10),
                  pw.Container(
                    width: 200,
                    height: 2,
                    color: PdfColors.white,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  pw.Widget _buildPersonalDataSection(ArchitectPersonalInfo info) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('PERSONAL DATA', pw.IconData(0xe7fd)), // person icon
        pw.SizedBox(height: 15),
        _buildPersonalDataItem('Name :', info.name),
        _buildPersonalDataItem('Place / Date of Birth :', '${info.placeOfBirth}, ${info.dateOfBirth}'),
        _buildPersonalDataItem('Gender :', info.gender),
        _buildPersonalDataItem('Marital Status :', info.maritalStatus),
        _buildPersonalDataItem('Address :', info.address),
        _buildPersonalDataItem('City :', info.city),
        _buildPersonalDataItem('Country :', info.country),
        _buildPersonalDataItem('Phone Number :', info.phone),
        _buildPersonalDataItem('Email :', info.email),
        _buildPersonalDataItem('Citizenship :', info.citizenship),
        _buildPersonalDataItem('LinkedIn :', info.linkedIn),
        _buildPersonalDataItem('Website :', info.website),
        _buildPersonalDataItem('Facebook :', info.facebook),
        _buildPersonalDataItem('Instagram :', info.instagram),
      ],
    );
  }

  pw.Widget _buildPersonalDataItem(String label, String value) {
    return pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 8),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            label,
            style: pw.TextStyle(
              fontSize: 10,
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.grey800,
            ),
          ),
          pw.Text(
            value,
            style: pw.TextStyle(
              fontSize: 9,
              color: PdfColors.grey700,
            ),
          ),
        ],
      ),
    );
  }

  pw.Widget _buildHobbiesSection(List<ArchitectHobby> hobbies) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('HOBBIES', pw.IconData(0xe3b7)), // sports_esports icon
        pw.SizedBox(height: 15),
        pw.Wrap(
          spacing: 8,
          runSpacing: 8,
          children: hobbies.map((hobby) => pw.Container(
                padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: pw.BoxDecoration(
                  color: const PdfColor(0.36, 0.51, 0.52),
                  borderRadius: pw.BorderRadius.circular(12),
                ),
                child: pw.Text(
                  hobby.name,
                  style: pw.TextStyle(
                    fontSize: 9,
                    color: PdfColors.white,
                  ),
                ),
              )).toList(),
        ),
      ],
    );
  }

  pw.Widget _buildAboutMeSection(String summary) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('ABOUT ME', pw.IconData(0xe7fd)), // person icon
        pw.SizedBox(height: 15),
        pw.Text(
          summary,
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

  pw.Widget _buildEducationalBackground(List<Education> educations) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('EDUCATIONAL BACKGROUND', pw.IconData(0xe80c)), // school icon
        pw.SizedBox(height: 15),
        ...educations.map((edu) => pw.Container(
              margin: const pw.EdgeInsets.only(bottom: 12),
              child: pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Expanded(
                    flex: 2,
                    child: pw.Text(
                      '${edu.schoolName} - ${edu.location}',
                      style: pw.TextStyle(
                        fontSize: 11,
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.grey800,
                      ),
                    ),
                  ),
                  pw.Expanded(
                    flex: 1,
                    child: pw.Text(
                      edu.duration,
                      style: pw.TextStyle(
                        fontSize: 10,
                        color: PdfColors.grey600,
                      ),
                      textAlign: pw.TextAlign.right,
                    ),
                  ),
                ],
              ),
            )),
      ],
    );
  }

  pw.Widget _buildOrganizationExperiences(List<OrganizationExperience> orgExperiences) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('ORGANIZATION EXPERIENCES', pw.IconData(0xe7ef)), // group icon
        pw.SizedBox(height: 15),
        ...orgExperiences.map((org) => pw.Container(
              margin: const pw.EdgeInsets.only(bottom: 12),
              child: pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Expanded(
                    flex: 2,
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          org.organization,
                          style: pw.TextStyle(
                            fontSize: 11,
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.grey800,
                          ),
                        ),
                        pw.Text(
                          org.position,
                          style: pw.TextStyle(
                            fontSize: 10,
                            color: PdfColors.grey600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  pw.Expanded(
                    flex: 1,
                    child: pw.Text(
                      '${org.startDate} - ${org.endDate}',
                      style: pw.TextStyle(
                        fontSize: 10,
                        color: PdfColors.grey600,
                      ),
                      textAlign: pw.TextAlign.right,
                    ),
                  ),
                ],
              ),
            )),
      ],
    );
  }

  pw.Widget _buildWorkExperiences(List<Experience> experiences) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('WORK EXPERIENCES', pw.IconData(0xe8f9)), // work icon
        pw.SizedBox(height: 15),
        ...experiences.map((exp) => pw.Container(
              margin: const pw.EdgeInsets.only(bottom: 15),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Row(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Expanded(
                        flex: 2,
                        child: pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text(
                              exp.jobTitle,
                              style: pw.TextStyle(
                                fontSize: 12,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.grey800,
                              ),
                            ),
                            pw.Text(
                              '${exp.companyName} - ${exp.location}',
                              style: pw.TextStyle(
                                fontSize: 10,
                                color: PdfColors.grey600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      pw.Expanded(
                        flex: 1,
                        child: pw.Text(
                          exp.duration,
                          style: pw.TextStyle(
                            fontSize: 10,
                            color: PdfColors.grey600,
                          ),
                          textAlign: pw.TextAlign.right,
                        ),
                      ),
                    ],
                  ),
                  pw.SizedBox(height: 6),
                  ...exp.description.split('\n').map((bullet) => pw.Container(
                        margin: const pw.EdgeInsets.only(bottom: 3),
                        child: pw.Row(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text(
                              '• ',
                              style: pw.TextStyle(
                                fontSize: 10,
                                color: const PdfColor(0.36, 0.51, 0.52),
                              ),
                            ),
                            pw.Expanded(
                              child: pw.Text(
                                bullet.trim(),
                                style: pw.TextStyle(
                                  fontSize: 10,
                                  color: PdfColors.grey700,
                                  height: 1.3,
                                ),
                              ),
                            ),
                          ],
                        ),
                      )),
                ],
              ),
            )),
      ],
    );
  }

  pw.Widget _buildSkillsSection(List<Skill> skills) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('SKILLS', pw.IconData(0xe869)), // build icon
        pw.SizedBox(height: 15),
        pw.Wrap(
          spacing: 15,
          runSpacing: 15,
          children: skills.map((skill) => pw.Container(
                width: 120,
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      skill.name,
                      style: pw.TextStyle(
                        fontSize: 11,
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.grey800,
                      ),
                    ),
                    pw.SizedBox(height: 4),
                    _buildSkillBar(skill.proficiencyLevel),
                  ],
                ),
              )).toList(),
        ),
      ],
    );
  }

  pw.Widget _buildSkillBar(int level) {
    return pw.Row(
      children: List.generate(5, (index) => pw.Container(
            width: 15,
            height: 4,
            margin: const pw.EdgeInsets.only(right: 2),
            decoration: pw.BoxDecoration(
              color: index < level
                  ? const PdfColor(0.36, 0.51, 0.52)
                  : PdfColors.grey300,
              borderRadius: pw.BorderRadius.circular(2),
            ),
          )),
    );
  }

  pw.Widget _buildSectionHeader(String title, pw.IconData iconData) {
    return pw.Container(
      padding: const pw.EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      decoration: pw.BoxDecoration(
        color: const PdfColor(0.36, 0.51, 0.52),
        borderRadius: pw.BorderRadius.circular(4),
      ),
      child: pw.Row(
        children: [
          pw.Container(
            width: 20,
            height: 20,
            decoration: pw.BoxDecoration(
              shape: pw.BoxShape.circle,
              color: PdfColors.white,
            ),
            child: pw.Center(
              child: pw.Icon(
                iconData,
                size: 12,
                color: const PdfColor(0.36, 0.51, 0.52),
              ),
            ),
          ),
          pw.SizedBox(width: 10),
          pw.Text(
            title,
            style: pw.TextStyle(
              fontSize: 12,
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.white,
            ),
          ),
        ],
      ),
    );
  }

  // Helper method to convert basic ResumeData to ArchitectResumeData
  ArchitectResumeData _convertToArchitectData(ResumeData resumeData) {
    // Create default architect personal info
    final architectPersonalInfo = ArchitectPersonalInfo(
      name: resumeData.personalInfo?.fullName ?? 'Jeremy Corkery',
      email: resumeData.personalInfo?.email ?? 'jeremycorkery@gmail.com',
      phone: resumeData.personalInfo?.phone ?? '1-382-456-0437',
      address: resumeData.personalInfo?.address ?? 'Jl. Jakarta, Jakarta,Indonesia',
      summary: resumeData.personalInfo?.summary ?? 'Mid-level architect with comprehensive experience preparing architectural designs for the full completion of commercial, public, and residential buildings. Skilled in applying creativity to design highly appealing, interesting, yet functional design that meets all building standards.',
      degree: 'B.Ar', // Default degree
      jobTitle: 'MID-LEVEL ARCHITECT', // Default job title
      placeOfBirth: 'Jakarta',
      dateOfBirth: '01-05-2006',
      gender: 'Male',
      maritalStatus: 'Single',
      city: 'Jakarta',
      country: 'Indonesia',
      citizenship: 'Indonesia',
      linkedIn: resumeData.personalInfo?.linkedinUrl ?? 'Jeremy Corkery',
      website: resumeData.personalInfo?.websiteUrl ?? 'www.jeremy.com',
      facebook: 'Jeremy Corkery',
      instagram: '@jeremy_c',
    );

    // Default organization experiences
    final defaultOrgExperiences = [
      OrganizationExperience(
        organization: 'International Union of Architects',
        position: 'MEMBER',
        startDate: 'Jul 2009',
        endDate: 'Now',
      ),
    ];

    // Default hobbies
    final defaultHobbies = [
      ArchitectHobby(name: 'Photography'),
      ArchitectHobby(name: 'Woodworking'),
      ArchitectHobby(name: 'Gardening'),
      ArchitectHobby(name: 'Carpenter'),
    ];

    return ArchitectResumeData(
      personalInfo: architectPersonalInfo,
      workExperiences: resumeData.experiences,
      educations: resumeData.education,
      organizationExperiences: defaultOrgExperiences,
      skills: resumeData.skills,
      hobbies: defaultHobbies,
    );
  }
}

// Sample data matching the Jeremy Corkery template
ArchitectResumeData getSampleArchitectResumeData() {
  return ArchitectResumeData(
    personalInfo: ArchitectPersonalInfo(
      name: 'Jeremy Corkery',
      degree: 'B.Ar',
      jobTitle: 'MID-LEVEL ARCHITECT',
      email: 'jeremycorkery@gmail.com',
      phone: '1-382-456-0437',
      address: 'Jl. Jakarta, Jakarta,Indonesia',
      summary: 'Mid-level architect with comprehensive experience preparing architectural designs for the full completion of commercial, public, and residential buildings. Skilled in applying creativity to design highly appealing, interesting, yet functional design that meets all building standards.',
      placeOfBirth: 'Jakarta',
      dateOfBirth: '01-05-2006',
      gender: 'Male',
      maritalStatus: 'Single',
      city: 'Jakarta',
      country: 'Indonesia',
      citizenship: 'Indonesia',
      linkedIn: 'Jeremy Corkery',
      website: 'www.jeremy.com',
      facebook: 'Jeremy Corkery',
      instagram: '@jeremy_c',
    ),
    workExperiences: [
      Experience(
        id: '1',
        resumeId: '1',
        companyName: 'Goodwin+Austen Ltd',
        jobTitle: 'MID-LEVEL ARCHITECT',
        location: '6109 Heller Via Apt. 776',
        startDate: DateTime(2009, 7),
        endDate: null,
        isCurrent: true,
        description: 'Making bids on potential building projects\nWorking with clients to determine requirements for building projects\nPreparing detailed drawings showing both the appearance and interior structure of a building project\nDirecting staff in the development of project drawings, studies and budgets\nPreparing work contracts for building subcontractors',
        orderIndex: 0,
      ),
    ],
    educations: [
      Education(
        id: '1',
        resumeId: '1',
        schoolName: 'Commercial University Ltd',
        degree: 'Bachelor of Architecture',
        fieldOfStudy: 'Architecture',
        location: 'Jakarta',
        startDate: DateTime(2008, 7),
        endDate: DateTime(2013, 10),
        isCurrent: false,
        gpa: null,
        honors: null,
        orderIndex: 0,
      ),
      Education(
        id: '2',
        resumeId: '1',
        schoolName: 'Foothil Technical School',
        degree: 'Technical Diploma',
        fieldOfStudy: 'Architecture',
        location: 'Jakarta',
        startDate: DateTime(2005, 7),
        endDate: DateTime(2008, 6),
        isCurrent: false,
        gpa: null,
        honors: null,
        orderIndex: 1,
      ),
      Education(
        id: '3',
        resumeId: '1',
        schoolName: 'Bayshore Elementary',
        degree: 'Elementary Education',
        fieldOfStudy: 'General',
        location: 'Denpasar',
        startDate: DateTime(1996, 7),
        endDate: DateTime(2000, 6),
        isCurrent: false,
        gpa: null,
        honors: null,
        orderIndex: 2,
      ),
    ],
    organizationExperiences: [
      OrganizationExperience(
        organization: 'International Union of Architects',
        position: 'MEMBER',
        startDate: 'Jul 2009',
        endDate: 'Now',
      ),
    ],
    skills: [
      Skill(id: '1', resumeId: '1', name: 'Sketchup', category: 'Design Software', proficiencyLevel: 4, orderIndex: 0),
      Skill(id: '2', resumeId: '1', name: 'ArchiCAD', category: 'Design Software', proficiencyLevel: 5, orderIndex: 1),
      Skill(id: '3', resumeId: '1', name: 'AutoCAD', category: 'Design Software', proficiencyLevel: 3, orderIndex: 2),
    ],
    hobbies: [
      ArchitectHobby(name: 'Photography'),
      ArchitectHobby(name: 'Woodworking'),
      ArchitectHobby(name: 'Gardening'),
      ArchitectHobby(name: 'Carpenter'),
    ],
  );
}