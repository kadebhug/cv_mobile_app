import 'package:drift/drift.dart';

// Resume Model
class Resume {
  final String id;
  final String title;
  final String template;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isActive;

  Resume({
    required this.id,
    required this.title,
    required this.template,
    required this.createdAt,
    required this.updatedAt,
    this.isActive = false,
  });

  factory Resume.fromMap(Map<String, dynamic> map) {
    return Resume(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      template: map['template'] ?? '',
      createdAt: DateTime.parse(map['createdAt']),
      updatedAt: DateTime.parse(map['updatedAt']),
      isActive: map['isActive'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'template': template,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'isActive': isActive,
    };
  }

  Resume copyWith({
    String? id,
    String? title,
    String? template,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isActive,
  }) {
    return Resume(
      id: id ?? this.id,
      title: title ?? this.title,
      template: template ?? this.template,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isActive: isActive ?? this.isActive,
    );
  }
}

// Personal Information Model
class PersonalInfo {
  final String id;
  final String resumeId;
  final String firstName;
  final String lastName;
  final String? jobTitle;
  final String email;
  final String phone;
  final String address;
  final String city;
  final String state;
  final String zipCode;
  final String country;
  final String summary;
  final String? photoPath;
  final String? linkedinUrl;
  final String? websiteUrl;

  PersonalInfo({
    required this.id,
    required this.resumeId,
    required this.firstName,
    required this.lastName,
    this.jobTitle,
    required this.email,
    required this.phone,
    required this.address,
    required this.city,
    required this.state,
    required this.zipCode,
    required this.country,
    required this.summary,
    this.photoPath,
    this.linkedinUrl,
    this.websiteUrl,
  });

  factory PersonalInfo.fromMap(Map<String, dynamic> map) {
    return PersonalInfo(
      id: map['id'] ?? '',
      resumeId: map['resumeId'] ?? '',
      firstName: map['firstName'] ?? '',
      lastName: map['lastName'] ?? '',
      jobTitle: map['jobTitle'],
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      address: map['address'] ?? '',
      city: map['city'] ?? '',
      state: map['state'] ?? '',
      zipCode: map['zipCode'] ?? '',
      country: map['country'] ?? '',
      summary: map['summary'] ?? '',
      photoPath: map['photoPath'],
      linkedinUrl: map['linkedinUrl'],
      websiteUrl: map['websiteUrl'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'resumeId': resumeId,
      'firstName': firstName,
      'lastName': lastName,
      'jobTitle': jobTitle,
      'email': email,
      'phone': phone,
      'address': address,
      'city': city,
      'state': state,
      'zipCode': zipCode,
      'country': country,
      'summary': summary,
      'photoPath': photoPath,
      'linkedinUrl': linkedinUrl,
      'websiteUrl': websiteUrl,
    };
  }

  String get fullName => '$firstName $lastName';

  PersonalInfo copyWith({
    String? id,
    String? resumeId,
    String? firstName,
    String? lastName,
    String? jobTitle,
    String? email,
    String? phone,
    String? address,
    String? city,
    String? state,
    String? zipCode,
    String? country,
    String? summary,
    String? photoPath,
    String? linkedinUrl,
    String? websiteUrl,
  }) {
    return PersonalInfo(
      id: id ?? this.id,
      resumeId: resumeId ?? this.resumeId,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      jobTitle: jobTitle ?? this.jobTitle,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      city: city ?? this.city,
      state: state ?? this.state,
      zipCode: zipCode ?? this.zipCode,
      country: country ?? this.country,
      summary: summary ?? this.summary,
      photoPath: photoPath ?? this.photoPath,
      linkedinUrl: linkedinUrl ?? this.linkedinUrl,
      websiteUrl: websiteUrl ?? this.websiteUrl,
    );
  }
}

// Experience Model
class Experience {
  final String id;
  final String resumeId;
  final String companyName;
  final String jobTitle;
  final String location;
  final DateTime startDate;
  final DateTime? endDate;
  final bool isCurrent;
  final String description;
  final int orderIndex;

  Experience({
    required this.id,
    required this.resumeId,
    required this.companyName,
    required this.jobTitle,
    required this.location,
    required this.startDate,
    this.endDate,
    this.isCurrent = false,
    required this.description,
    required this.orderIndex,
  });

  factory Experience.fromMap(Map<String, dynamic> map) {
    return Experience(
      id: map['id'] ?? '',
      resumeId: map['resumeId'] ?? '',
      companyName: map['companyName'] ?? '',
      jobTitle: map['jobTitle'] ?? '',
      location: map['location'] ?? '',
      startDate: DateTime.parse(map['startDate']),
      endDate: map['endDate'] != null ? DateTime.parse(map['endDate']) : null,
      isCurrent: map['isCurrent'] ?? false,
      description: map['description'] ?? '',
      orderIndex: map['orderIndex'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'resumeId': resumeId,
      'companyName': companyName,
      'jobTitle': jobTitle,
      'location': location,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
      'isCurrent': isCurrent,
      'description': description,
      'orderIndex': orderIndex,
    };
  }

  String get duration {
    if (isCurrent) {
      return '${startDate.year} - Present';
    } else if (endDate != null) {
      return '${startDate.year} - ${endDate!.year}';
    }
    return '${startDate.year}';
  }

  Experience copyWith({
    String? id,
    String? resumeId,
    String? companyName,
    String? jobTitle,
    String? location,
    DateTime? startDate,
    DateTime? endDate,
    bool? isCurrent,
    String? description,
    int? orderIndex,
  }) {
    return Experience(
      id: id ?? this.id,
      resumeId: resumeId ?? this.resumeId,
      companyName: companyName ?? this.companyName,
      jobTitle: jobTitle ?? this.jobTitle,
      location: location ?? this.location,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      isCurrent: isCurrent ?? this.isCurrent,
      description: description ?? this.description,
      orderIndex: orderIndex ?? this.orderIndex,
    );
  }
}

// Education Model
class Education {
  final String id;
  final String resumeId;
  final String schoolName;
  final String degree;
  final String fieldOfStudy;
  final String location;
  final DateTime startDate;
  final DateTime? endDate;
  final bool isCurrent;
  final double? gpa;
  final String? honors;
  final int orderIndex;

  Education({
    required this.id,
    required this.resumeId,
    required this.schoolName,
    required this.degree,
    required this.fieldOfStudy,
    required this.location,
    required this.startDate,
    this.endDate,
    this.isCurrent = false,
    this.gpa,
    this.honors,
    required this.orderIndex,
  });

  factory Education.fromMap(Map<String, dynamic> map) {
    return Education(
      id: map['id'] ?? '',
      resumeId: map['resumeId'] ?? '',
      schoolName: map['schoolName'] ?? '',
      degree: map['degree'] ?? '',
      fieldOfStudy: map['fieldOfStudy'] ?? '',
      location: map['location'] ?? '',
      startDate: DateTime.parse(map['startDate']),
      endDate: map['endDate'] != null ? DateTime.parse(map['endDate']) : null,
      isCurrent: map['isCurrent'] ?? false,
      gpa: map['gpa']?.toDouble(),
      honors: map['honors'],
      orderIndex: map['orderIndex'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'resumeId': resumeId,
      'schoolName': schoolName,
      'degree': degree,
      'fieldOfStudy': fieldOfStudy,
      'location': location,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
      'isCurrent': isCurrent,
      'gpa': gpa,
      'honors': honors,
      'orderIndex': orderIndex,
    };
  }

  String get duration {
    if (isCurrent) {
      return '${startDate.year} - Present';
    } else if (endDate != null) {
      return '${startDate.year} - ${endDate!.year}';
    }
    return '${startDate.year}';
  }

  String get degreeWithField => '$degree in $fieldOfStudy';

  Education copyWith({
    String? id,
    String? resumeId,
    String? schoolName,
    String? degree,
    String? fieldOfStudy,
    String? location,
    DateTime? startDate,
    DateTime? endDate,
    bool? isCurrent,
    double? gpa,
    String? honors,
    int? orderIndex,
  }) {
    return Education(
      id: id ?? this.id,
      resumeId: resumeId ?? this.resumeId,
      schoolName: schoolName ?? this.schoolName,
      degree: degree ?? this.degree,
      fieldOfStudy: fieldOfStudy ?? this.fieldOfStudy,
      location: location ?? this.location,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      isCurrent: isCurrent ?? this.isCurrent,
      gpa: gpa ?? this.gpa,
      honors: honors ?? this.honors,
      orderIndex: orderIndex ?? this.orderIndex,
    );
  }
}

// Skill Model
class Skill {
  final String id;
  final String resumeId;
  final String name;
  final String category;
  final int proficiencyLevel; // 1-5 scale
  final int orderIndex;

  Skill({
    required this.id,
    required this.resumeId,
    required this.name,
    required this.category,
    this.proficiencyLevel = 3,
    required this.orderIndex,
  });

  factory Skill.fromMap(Map<String, dynamic> map) {
    return Skill(
      id: map['id'] ?? '',
      resumeId: map['resumeId'] ?? '',
      name: map['name'] ?? '',
      category: map['category'] ?? '',
      proficiencyLevel: map['proficiencyLevel'] ?? 3,
      orderIndex: map['orderIndex'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'resumeId': resumeId,
      'name': name,
      'category': category,
      'proficiencyLevel': proficiencyLevel,
      'orderIndex': orderIndex,
    };
  }

  String get proficiencyText {
    switch (proficiencyLevel) {
      case 1:
        return 'Beginner';
      case 2:
        return 'Elementary';
      case 3:
        return 'Intermediate';
      case 4:
        return 'Advanced';
      case 5:
        return 'Expert';
      default:
        return 'Intermediate';
    }
  }

  Skill copyWith({
    String? id,
    String? resumeId,
    String? name,
    String? category,
    int? proficiencyLevel,
    int? orderIndex,
  }) {
    return Skill(
      id: id ?? this.id,
      resumeId: resumeId ?? this.resumeId,
      name: name ?? this.name,
      category: category ?? this.category,
      proficiencyLevel: proficiencyLevel ?? this.proficiencyLevel,
      orderIndex: orderIndex ?? this.orderIndex,
    );
  }
}

// Project Model
class Project {
  final String id;
  final String resumeId;
  final String name;
  final String description;
  final String technologies;
  final String? url;
  final DateTime startDate;
  final DateTime? endDate;
  final bool isCurrent;
  final int orderIndex;

  Project({
    required this.id,
    required this.resumeId,
    required this.name,
    required this.description,
    required this.technologies,
    this.url,
    required this.startDate,
    this.endDate,
    this.isCurrent = false,
    required this.orderIndex,
  });

  factory Project.fromMap(Map<String, dynamic> map) {
    return Project(
      id: map['id'] ?? '',
      resumeId: map['resumeId'] ?? '',
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      technologies: map['technologies'] ?? '',
      url: map['url'],
      startDate: DateTime.parse(map['startDate']),
      endDate: map['endDate'] != null ? DateTime.parse(map['endDate']) : null,
      isCurrent: map['isCurrent'] ?? false,
      orderIndex: map['orderIndex'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'resumeId': resumeId,
      'name': name,
      'description': description,
      'technologies': technologies,
      'url': url,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
      'isCurrent': isCurrent,
      'orderIndex': orderIndex,
    };
  }

  String get duration {
    if (isCurrent) {
      return '${startDate.year} - Present';
    } else if (endDate != null) {
      return '${startDate.year} - ${endDate!.year}';
    }
    return '${startDate.year}';
  }

  List<String> get technologyList => technologies.split(',').map((e) => e.trim()).toList();

  Project copyWith({
    String? id,
    String? resumeId,
    String? name,
    String? description,
    String? technologies,
    String? url,
    DateTime? startDate,
    DateTime? endDate,
    bool? isCurrent,
    int? orderIndex,
  }) {
    return Project(
      id: id ?? this.id,
      resumeId: resumeId ?? this.resumeId,
      name: name ?? this.name,
      description: description ?? this.description,
      technologies: technologies ?? this.technologies,
      url: url ?? this.url,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      isCurrent: isCurrent ?? this.isCurrent,
      orderIndex: orderIndex ?? this.orderIndex,
    );
  }
}

// Certification Model
class Certification {
  final String id;
  final String resumeId;
  final String name;
  final String issuingOrganization;
  final DateTime issueDate;
  final DateTime? expiryDate;
  final String? credentialId;
  final String? url;
  final int orderIndex;

  Certification({
    required this.id,
    required this.resumeId,
    required this.name,
    required this.issuingOrganization,
    required this.issueDate,
    this.expiryDate,
    this.credentialId,
    this.url,
    required this.orderIndex,
  });

  factory Certification.fromMap(Map<String, dynamic> map) {
    return Certification(
      id: map['id'] ?? '',
      resumeId: map['resumeId'] ?? '',
      name: map['name'] ?? '',
      issuingOrganization: map['issuingOrganization'] ?? '',
      issueDate: DateTime.parse(map['issueDate']),
      expiryDate: map['expiryDate'] != null ? DateTime.parse(map['expiryDate']) : null,
      credentialId: map['credentialId'],
      url: map['url'],
      orderIndex: map['orderIndex'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'resumeId': resumeId,
      'name': name,
      'issuingOrganization': issuingOrganization,
      'issueDate': issueDate.toIso8601String(),
      'expiryDate': expiryDate?.toIso8601String(),
      'credentialId': credentialId,
      'url': url,
      'orderIndex': orderIndex,
    };
  }

  bool get isExpired => expiryDate != null && expiryDate!.isBefore(DateTime.now());

  Certification copyWith({
    String? id,
    String? resumeId,
    String? name,
    String? issuingOrganization,
    DateTime? issueDate,
    DateTime? expiryDate,
    String? credentialId,
    String? url,
    int? orderIndex,
  }) {
    return Certification(
      id: id ?? this.id,
      resumeId: resumeId ?? this.resumeId,
      name: name ?? this.name,
      issuingOrganization: issuingOrganization ?? this.issuingOrganization,
      issueDate: issueDate ?? this.issueDate,
      expiryDate: expiryDate ?? this.expiryDate,
      credentialId: credentialId ?? this.credentialId,
      url: url ?? this.url,
      orderIndex: orderIndex ?? this.orderIndex,
    );
  }
}

// Language Model
class Language {
  final String id;
  final String resumeId;
  final String name;
  final String proficiency; // Basic, Intermediate, Advanced, Native
  final int orderIndex;

  Language({
    required this.id,
    required this.resumeId,
    required this.name,
    required this.proficiency,
    required this.orderIndex,
  });

  factory Language.fromMap(Map<String, dynamic> map) {
    return Language(
      id: map['id'] ?? '',
      resumeId: map['resumeId'] ?? '',
      name: map['name'] ?? '',
      proficiency: map['proficiency'] ?? 'Intermediate',
      orderIndex: map['orderIndex'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'resumeId': resumeId,
      'name': name,
      'proficiency': proficiency,
      'orderIndex': orderIndex,
    };
  }

  Language copyWith({
    String? id,
    String? resumeId,
    String? name,
    String? proficiency,
    int? orderIndex,
  }) {
    return Language(
      id: id ?? this.id,
      resumeId: resumeId ?? this.resumeId,
      name: name ?? this.name,
      proficiency: proficiency ?? this.proficiency,
      orderIndex: orderIndex ?? this.orderIndex,
    );
  }
}

// Hobby Model
class Hobby {
  final String id;
  final String resumeId;
  final String name;
  final String description;
  final String category; // Sports, Arts, Technology, Travel, etc.
  final int orderIndex;

  Hobby({
    required this.id,
    required this.resumeId,
    required this.name,
    required this.description,
    required this.category,
    required this.orderIndex,
  });

  factory Hobby.fromMap(Map<String, dynamic> map) {
    return Hobby(
      id: map['id'] ?? '',
      resumeId: map['resumeId'] ?? '',
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      category: map['category'] ?? 'Other',
      orderIndex: map['orderIndex'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'resumeId': resumeId,
      'name': name,
      'description': description,
      'category': category,
      'orderIndex': orderIndex,
    };
  }

  Hobby copyWith({
    String? id,
    String? resumeId,
    String? name,
    String? description,
    String? category,
    int? orderIndex,
  }) {
    return Hobby(
      id: id ?? this.id,
      resumeId: resumeId ?? this.resumeId,
      name: name ?? this.name,
      description: description ?? this.description,
      category: category ?? this.category,
      orderIndex: orderIndex ?? this.orderIndex,
    );
  }
}

// Custom Section Model
class CustomSection {
  final String id;
  final String resumeId;
  final String title;
  final String content;
  final int orderIndex;

  CustomSection({
    required this.id,
    required this.resumeId,
    required this.title,
    required this.content,
    required this.orderIndex,
  });

  factory CustomSection.fromMap(Map<String, dynamic> map) {
    return CustomSection(
      id: map['id'] ?? '',
      resumeId: map['resumeId'] ?? '',
      title: map['title'] ?? '',
      content: map['content'] ?? '',
      orderIndex: map['orderIndex'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'resumeId': resumeId,
      'title': title,
      'content': content,
      'orderIndex': orderIndex,
    };
  }

  CustomSection copyWith({
    String? id,
    String? resumeId,
    String? title,
    String? content,
    int? orderIndex,
  }) {
    return CustomSection(
      id: id ?? this.id,
      resumeId: resumeId ?? this.resumeId,
      title: title ?? this.title,
      content: content ?? this.content,
      orderIndex: orderIndex ?? this.orderIndex,
    );
  }
}

// Complete Resume Model (combines all sections)
class CompleteResume {
  final Resume resume;
  final PersonalInfo? personalInfo;
  final List<Experience> experiences;
  final List<Education> education;
  final List<Skill> skills;
  final List<Project> projects;
  final List<Certification> certifications;
  final List<Language> languages;
  final List<CustomSection> customSections;

  CompleteResume({
    required this.resume,
    this.personalInfo,
    this.experiences = const [],
    this.education = const [],
    this.skills = const [],
    this.projects = const [],
    this.certifications = const [],
    this.languages = const [],
    this.customSections = const [],
  });

  bool get isComplete {
    return personalInfo != null &&
        experiences.isNotEmpty &&
        education.isNotEmpty &&
        skills.isNotEmpty;
  }

  int get completionPercentage {
    int totalSections = 5; // resume, personal info, experience, education, skills
    int completedSections = 1; // resume is always present

    if (personalInfo != null) completedSections++;
    if (experiences.isNotEmpty) completedSections++;
    if (education.isNotEmpty) completedSections++;
    if (skills.isNotEmpty) completedSections++;

    return ((completedSections / totalSections) * 100).round();
  }
}

// ResumeData class for template engine
class ResumeData {
  final PersonalInfo? personalInfo;
  final List<Experience> experiences;
  final List<Education> education;
  final List<Skill> skills;
  final List<Project> projects;
  final List<Certification> certifications;
  final List<Language> languages;
  final List<Hobby> hobbies;
  final List<CustomSection> customSections;

  ResumeData({
    this.personalInfo,
    this.experiences = const [],
    this.education = const [],
    this.skills = const [],
    this.projects = const [],
    this.certifications = const [],
    this.languages = const [],
    this.hobbies = const [],
    this.customSections = const [],
  });

  factory ResumeData.fromCompleteResume(CompleteResume completeResume) {
    return ResumeData(
      personalInfo: completeResume.personalInfo,
      experiences: completeResume.experiences,
      education: completeResume.education,
      skills: completeResume.skills,
      projects: completeResume.projects,
      certifications: completeResume.certifications,
      languages: completeResume.languages,
      customSections: completeResume.customSections,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'personalInfo': personalInfo?.toMap(),
      'experiences': experiences.map((e) => e.toMap()).toList(),
      'education': education.map((e) => e.toMap()).toList(),
      'skills': skills.map((e) => e.toMap()).toList(),
      'projects': projects.map((e) => e.toMap()).toList(),
      'certifications': certifications.map((e) => e.toMap()).toList(),
      'languages': languages.map((e) => e.toMap()).toList(),
      'hobbies': hobbies.map((e) => e.toMap()).toList(),
      'customSections': customSections.map((e) => e.toMap()).toList(),
    };
  }
} 