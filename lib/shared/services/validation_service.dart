import '../models/models_exports.dart';

/// Validation result containing errors for specific fields
class ValidationResult {
  final Map<String, List<String>> fieldErrors;
  final List<String> generalErrors;

  const ValidationResult({
    this.fieldErrors = const {},
    this.generalErrors = const [],
  });

  bool get isValid => fieldErrors.isEmpty && generalErrors.isEmpty;
  bool get hasErrors => !isValid;

  /// Get all errors as a flat list
  List<String> get allErrors {
    final errors = <String>[];
    errors.addAll(generalErrors);
    fieldErrors.values.forEach((fieldErrors) => errors.addAll(fieldErrors));
    return errors;
  }

  /// Get errors for a specific field
  List<String> getFieldErrors(String field) {
    return fieldErrors[field] ?? [];
  }

  /// Check if a specific field has errors
  bool hasFieldError(String field) {
    return fieldErrors.containsKey(field) && fieldErrors[field]!.isNotEmpty;
  }

  ValidationResult copyWith({
    Map<String, List<String>>? fieldErrors,
    List<String>? generalErrors,
  }) {
    return ValidationResult(
      fieldErrors: fieldErrors ?? this.fieldErrors,
      generalErrors: generalErrors ?? this.generalErrors,
    );
  }

  @override
  String toString() {
    return 'ValidationResult(fieldErrors: $fieldErrors, generalErrors: $generalErrors)';
  }
}

/// Service for validating resume data with comprehensive rules
class ValidationService {
  // Email validation regex pattern
  static final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  // Phone number validation regex (supports various formats)
  static final RegExp _phoneRegex = RegExp(
    r'^[\+]?[1-9][\d]{9,15}$',
  );

  // URL validation regex
  static final RegExp _urlRegex = RegExp(
    r'^https?:\/\/(www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b([-a-zA-Z0-9()@:%_\+.~#?&//=]*)$',
  );

  // LinkedIn URL validation regex
  static final RegExp _linkedinRegex = RegExp(
    r'^https?:\/\/(www\.)?linkedin\.com\/in\/[a-zA-Z0-9\-]+\/?$',
  );

  /// Validate email format
  static bool isEmailValid(String email) {
    if (email.trim().isEmpty) return false;
    return _emailRegex.hasMatch(email.trim());
  }

  /// Validate phone number format
  static bool isPhoneValid(String phone) {
    if (phone.trim().isEmpty) return false;
    final cleanPhone = phone.replaceAll(RegExp(r'[\s\-\(\)\.]+'), '');
    return cleanPhone.length >= 10 && _phoneRegex.hasMatch(cleanPhone);
  }

  /// Validate URL format
  static bool isUrlValid(String url) {
    if (url.trim().isEmpty) return true; // Optional field
    return _urlRegex.hasMatch(url.trim());
  }

  /// Validate LinkedIn URL format
  static bool isLinkedInUrlValid(String url) {
    if (url.trim().isEmpty) return true; // Optional field
    return _linkedinRegex.hasMatch(url.trim());
  }

  /// Validate date range (end date should be after start date)
  static bool isDateRangeValid(DateTime startDate, DateTime? endDate) {
    if (endDate == null) return true; // Current position
    return endDate.isAfter(startDate);
  }

  /// Validate GPA (should be between 0.0 and 4.0)
  static bool isGpaValid(double? gpa) {
    if (gpa == null) return true; // Optional field
    return gpa >= 0.0 && gpa <= 4.0;
  }

  /// Validate text length
  static bool isTextLengthValid(String text, {int minLength = 0, int maxLength = 1000}) {
    final length = text.trim().length;
    return length >= minLength && length <= maxLength;
  }

  /// Validate required field
  static bool isRequiredFieldValid(String? value) {
    return value != null && value.trim().isNotEmpty;
  }

  /// Validate PersonalInfo
  ValidationResult validatePersonalInfo(PersonalInfo personalInfo) {
    final fieldErrors = <String, List<String>>{};

    // Required fields validation
    if (!isRequiredFieldValid(personalInfo.firstName)) {
      fieldErrors['firstName'] = ['First name is required'];
    } else if (!isTextLengthValid(personalInfo.firstName, minLength: 1, maxLength: 50)) {
      fieldErrors['firstName'] = ['First name must be between 1 and 50 characters'];
    }

    if (!isRequiredFieldValid(personalInfo.lastName)) {
      fieldErrors['lastName'] = ['Last name is required'];
    } else if (!isTextLengthValid(personalInfo.lastName, minLength: 1, maxLength: 50)) {
      fieldErrors['lastName'] = ['Last name must be between 1 and 50 characters'];
    }

    // Email validation
    if (!isRequiredFieldValid(personalInfo.email)) {
      fieldErrors['email'] = ['Email is required'];
    } else if (!isEmailValid(personalInfo.email)) {
      fieldErrors['email'] = ['Please enter a valid email address'];
    }

    // Phone validation
    if (!isRequiredFieldValid(personalInfo.phone)) {
      fieldErrors['phone'] = ['Phone number is required'];
    } else if (!isPhoneValid(personalInfo.phone)) {
      fieldErrors['phone'] = ['Please enter a valid phone number'];
    }

    // Address validation
    if (!isRequiredFieldValid(personalInfo.address)) {
      fieldErrors['address'] = ['Address is required'];
    } else if (!isTextLengthValid(personalInfo.address, minLength: 1, maxLength: 100)) {
      fieldErrors['address'] = ['Address must be between 1 and 100 characters'];
    }

    if (!isRequiredFieldValid(personalInfo.city)) {
      fieldErrors['city'] = ['City is required'];
    } else if (!isTextLengthValid(personalInfo.city, minLength: 1, maxLength: 50)) {
      fieldErrors['city'] = ['City must be between 1 and 50 characters'];
    }

    if (!isRequiredFieldValid(personalInfo.state)) {
      fieldErrors['state'] = ['State is required'];
    } else if (!isTextLengthValid(personalInfo.state, minLength: 1, maxLength: 50)) {
      fieldErrors['state'] = ['State must be between 1 and 50 characters'];
    }

    if (!isRequiredFieldValid(personalInfo.zipCode)) {
      fieldErrors['zipCode'] = ['ZIP code is required'];
    } else if (!isTextLengthValid(personalInfo.zipCode, minLength: 3, maxLength: 10)) {
      fieldErrors['zipCode'] = ['ZIP code must be between 3 and 10 characters'];
    }

    if (!isRequiredFieldValid(personalInfo.country)) {
      fieldErrors['country'] = ['Country is required'];
    } else if (!isTextLengthValid(personalInfo.country, minLength: 1, maxLength: 50)) {
      fieldErrors['country'] = ['Country must be between 1 and 50 characters'];
    }

    // Summary validation
    if (!isRequiredFieldValid(personalInfo.summary)) {
      fieldErrors['summary'] = ['Professional summary is required'];
    } else if (!isTextLengthValid(personalInfo.summary, minLength: 50, maxLength: 500)) {
      fieldErrors['summary'] = ['Professional summary must be between 50 and 500 characters'];
    }

    // Optional fields validation
    if (personalInfo.jobTitle != null && personalInfo.jobTitle!.isNotEmpty) {
      if (!isTextLengthValid(personalInfo.jobTitle!, minLength: 1, maxLength: 100)) {
        fieldErrors['jobTitle'] = ['Job title must be between 1 and 100 characters'];
      }
    }

    if (personalInfo.linkedinUrl != null && personalInfo.linkedinUrl!.isNotEmpty) {
      if (!isLinkedInUrlValid(personalInfo.linkedinUrl!)) {
        fieldErrors['linkedinUrl'] = ['Please enter a valid LinkedIn URL'];
      }
    }

    if (personalInfo.websiteUrl != null && personalInfo.websiteUrl!.isNotEmpty) {
      if (!isUrlValid(personalInfo.websiteUrl!)) {
        fieldErrors['websiteUrl'] = ['Please enter a valid website URL'];
      }
    }

    return ValidationResult(fieldErrors: fieldErrors);
  }

  /// Validate Experience
  ValidationResult validateExperience(Experience experience) {
    final fieldErrors = <String, List<String>>{};

    // Required fields validation
    if (!isRequiredFieldValid(experience.companyName)) {
      fieldErrors['companyName'] = ['Company name is required'];
    } else if (!isTextLengthValid(experience.companyName, minLength: 1, maxLength: 100)) {
      fieldErrors['companyName'] = ['Company name must be between 1 and 100 characters'];
    }

    if (!isRequiredFieldValid(experience.jobTitle)) {
      fieldErrors['jobTitle'] = ['Job title is required'];
    } else if (!isTextLengthValid(experience.jobTitle, minLength: 1, maxLength: 100)) {
      fieldErrors['jobTitle'] = ['Job title must be between 1 and 100 characters'];
    }

    if (!isRequiredFieldValid(experience.location)) {
      fieldErrors['location'] = ['Location is required'];
    } else if (!isTextLengthValid(experience.location, minLength: 1, maxLength: 100)) {
      fieldErrors['location'] = ['Location must be between 1 and 100 characters'];
    }

    if (!isRequiredFieldValid(experience.description)) {
      fieldErrors['description'] = ['Job description is required'];
    } else if (!isTextLengthValid(experience.description, minLength: 20, maxLength: 2000)) {
      fieldErrors['description'] = ['Job description must be between 20 and 2000 characters'];
    }

    // Date validation
    if (!experience.isCurrent && experience.endDate == null) {
      fieldErrors['endDate'] = ['End date is required for past positions'];
    } else if (experience.endDate != null && !isDateRangeValid(experience.startDate, experience.endDate)) {
      fieldErrors['endDate'] = ['End date must be after start date'];
    }

    // Start date should not be in the future
    if (experience.startDate.isAfter(DateTime.now())) {
      fieldErrors['startDate'] = ['Start date cannot be in the future'];
    }

    return ValidationResult(fieldErrors: fieldErrors);
  }

  /// Validate Education
  ValidationResult validateEducation(Education education) {
    final fieldErrors = <String, List<String>>{};

    // Required fields validation
    if (!isRequiredFieldValid(education.schoolName)) {
      fieldErrors['schoolName'] = ['School name is required'];
    } else if (!isTextLengthValid(education.schoolName, minLength: 1, maxLength: 100)) {
      fieldErrors['schoolName'] = ['School name must be between 1 and 100 characters'];
    }

    if (!isRequiredFieldValid(education.degree)) {
      fieldErrors['degree'] = ['Degree is required'];
    } else if (!isTextLengthValid(education.degree, minLength: 1, maxLength: 100)) {
      fieldErrors['degree'] = ['Degree must be between 1 and 100 characters'];
    }

    if (!isRequiredFieldValid(education.fieldOfStudy)) {
      fieldErrors['fieldOfStudy'] = ['Field of study is required'];
    } else if (!isTextLengthValid(education.fieldOfStudy, minLength: 1, maxLength: 100)) {
      fieldErrors['fieldOfStudy'] = ['Field of study must be between 1 and 100 characters'];
    }

    if (!isRequiredFieldValid(education.location)) {
      fieldErrors['location'] = ['Location is required'];
    } else if (!isTextLengthValid(education.location, minLength: 1, maxLength: 100)) {
      fieldErrors['location'] = ['Location must be between 1 and 100 characters'];
    }

    // Date validation
    if (!education.isCurrent && education.endDate == null) {
      fieldErrors['endDate'] = ['End date is required for completed education'];
    } else if (education.endDate != null && !isDateRangeValid(education.startDate, education.endDate)) {
      fieldErrors['endDate'] = ['End date must be after start date'];
    }

    // Start date should not be in the future
    if (education.startDate.isAfter(DateTime.now())) {
      fieldErrors['startDate'] = ['Start date cannot be in the future'];
    }

    // GPA validation
    if (education.gpa != null && !isGpaValid(education.gpa)) {
      fieldErrors['gpa'] = ['GPA must be between 0.0 and 4.0'];
    }

    // Honors validation
    if (education.honors != null && education.honors!.isNotEmpty) {
      if (!isTextLengthValid(education.honors!, minLength: 1, maxLength: 200)) {
        fieldErrors['honors'] = ['Honors must be between 1 and 200 characters'];
      }
    }

    return ValidationResult(fieldErrors: fieldErrors);
  }

  /// Validate Skill
  ValidationResult validateSkill(Skill skill) {
    final fieldErrors = <String, List<String>>{};

    // Required fields validation
    if (!isRequiredFieldValid(skill.name)) {
      fieldErrors['name'] = ['Skill name is required'];
    } else if (!isTextLengthValid(skill.name, minLength: 1, maxLength: 50)) {
      fieldErrors['name'] = ['Skill name must be between 1 and 50 characters'];
    }

    // Category validation (required)
    if (!isRequiredFieldValid(skill.category)) {
      fieldErrors['category'] = ['Skill category is required'];
    } else if (!isTextLengthValid(skill.category, minLength: 1, maxLength: 50)) {
      fieldErrors['category'] = ['Skill category must be between 1 and 50 characters'];
    }

    // Proficiency level validation
    if (skill.proficiencyLevel < 1 || skill.proficiencyLevel > 5) {
      fieldErrors['proficiencyLevel'] = ['Proficiency level must be between 1 and 5'];
    }

    return ValidationResult(fieldErrors: fieldErrors);
  }

  /// Validate Project
  ValidationResult validateProject(Project project) {
    final fieldErrors = <String, List<String>>{};

    // Required fields validation
    if (!isRequiredFieldValid(project.name)) {
      fieldErrors['name'] = ['Project name is required'];
    } else if (!isTextLengthValid(project.name, minLength: 1, maxLength: 100)) {
      fieldErrors['name'] = ['Project name must be between 1 and 100 characters'];
    }

    if (!isRequiredFieldValid(project.description)) {
      fieldErrors['description'] = ['Project description is required'];
    } else if (!isTextLengthValid(project.description, minLength: 20, maxLength: 1000)) {
      fieldErrors['description'] = ['Project description must be between 20 and 1000 characters'];
    }

    if (!isRequiredFieldValid(project.technologies)) {
      fieldErrors['technologies'] = ['Technologies used are required'];
    } else if (!isTextLengthValid(project.technologies, minLength: 1, maxLength: 200)) {
      fieldErrors['technologies'] = ['Technologies must be between 1 and 200 characters'];
    }

    // Optional URL validation
    if (project.url != null && project.url!.isNotEmpty) {
      if (!isUrlValid(project.url!)) {
        fieldErrors['url'] = ['Please enter a valid project URL'];
      }
    }

    // Date validation
    if (!project.isCurrent && project.endDate == null) {
      fieldErrors['endDate'] = ['End date is required for completed projects'];
    } else if (project.endDate != null && !isDateRangeValid(project.startDate, project.endDate)) {
      fieldErrors['endDate'] = ['End date must be after start date'];
    }

    // Start date should not be in the future
    if (project.startDate.isAfter(DateTime.now())) {
      fieldErrors['startDate'] = ['Start date cannot be in the future'];
    }

    return ValidationResult(fieldErrors: fieldErrors);
  }

  /// Validate Certification
  ValidationResult validateCertification(Certification certification) {
    final fieldErrors = <String, List<String>>{};

    // Required fields validation
    if (!isRequiredFieldValid(certification.name)) {
      fieldErrors['name'] = ['Certification name is required'];
    } else if (!isTextLengthValid(certification.name, minLength: 1, maxLength: 100)) {
      fieldErrors['name'] = ['Certification name must be between 1 and 100 characters'];
    }

    if (!isRequiredFieldValid(certification.issuingOrganization)) {
      fieldErrors['issuingOrganization'] = ['Issuing organization is required'];
    } else if (!isTextLengthValid(certification.issuingOrganization, minLength: 1, maxLength: 100)) {
      fieldErrors['issuingOrganization'] = ['Issuing organization must be between 1 and 100 characters'];
    }

    // Date validation
    if (certification.expiryDate != null && !isDateRangeValid(certification.issueDate, certification.expiryDate)) {
      fieldErrors['expiryDate'] = ['Expiry date must be after issue date'];
    }

    // Issue date should not be in the future
    if (certification.issueDate.isAfter(DateTime.now())) {
      fieldErrors['issueDate'] = ['Issue date cannot be in the future'];
    }

    // Optional URL validation
    if (certification.url != null && certification.url!.isNotEmpty) {
      if (!isUrlValid(certification.url!)) {
        fieldErrors['url'] = ['Please enter a valid verification URL'];
      }
    }

    // Optional credential ID validation
    if (certification.credentialId != null && certification.credentialId!.isNotEmpty) {
      if (!isTextLengthValid(certification.credentialId!, minLength: 1, maxLength: 100)) {
        fieldErrors['credentialId'] = ['Credential ID must be between 1 and 100 characters'];
      }
    }

    return ValidationResult(fieldErrors: fieldErrors);
  }

  /// Validate Language
  ValidationResult validateLanguage(Language language) {
    final fieldErrors = <String, List<String>>{};

    // Required fields validation
    if (!isRequiredFieldValid(language.name)) {
      fieldErrors['name'] = ['Language name is required'];
    } else if (!isTextLengthValid(language.name, minLength: 1, maxLength: 50)) {
      fieldErrors['name'] = ['Language name must be between 1 and 50 characters'];
    }

    if (!isRequiredFieldValid(language.proficiency)) {
      fieldErrors['proficiency'] = ['Proficiency level is required'];
    } else {
      final validProficiencies = ['Basic', 'Intermediate', 'Advanced', 'Fluent', 'Native'];
      if (!validProficiencies.contains(language.proficiency)) {
        fieldErrors['proficiency'] = ['Please select a valid proficiency level'];
      }
    }

    return ValidationResult(fieldErrors: fieldErrors);
  }

  /// Validate Hobby
  ValidationResult validateHobby(Hobby hobby) {
    final fieldErrors = <String, List<String>>{};

    // Required fields validation
    if (!isRequiredFieldValid(hobby.name)) {
      fieldErrors['name'] = ['Hobby name is required'];
    } else if (!isTextLengthValid(hobby.name, minLength: 1, maxLength: 50)) {
      fieldErrors['name'] = ['Hobby name must be between 1 and 50 characters'];
    }

    // Optional description validation
    if (hobby.description.isNotEmpty && !isTextLengthValid(hobby.description, minLength: 1, maxLength: 200)) {
      fieldErrors['description'] = ['Description must be between 1 and 200 characters'];
    }

    // Optional category validation
    if (hobby.category.isNotEmpty && !isTextLengthValid(hobby.category, minLength: 1, maxLength: 50)) {
      fieldErrors['category'] = ['Category must be between 1 and 50 characters'];
    }

    return ValidationResult(fieldErrors: fieldErrors);
  }

  /// Validate Reference
  ValidationResult validateReference(Reference reference) {
    final fieldErrors = <String, List<String>>{};

    // Required fields validation
    if (!isRequiredFieldValid(reference.name)) {
      fieldErrors['name'] = ['Reference name is required'];
    } else if (!isTextLengthValid(reference.name, minLength: 1, maxLength: 100)) {
      fieldErrors['name'] = ['Reference name must be between 1 and 100 characters'];
    }

    if (!isRequiredFieldValid(reference.position)) {
      fieldErrors['position'] = ['Position is required'];
    } else if (!isTextLengthValid(reference.position, minLength: 1, maxLength: 100)) {
      fieldErrors['position'] = ['Position must be between 1 and 100 characters'];
    }

    if (!isRequiredFieldValid(reference.company)) {
      fieldErrors['company'] = ['Company is required'];
    } else if (!isTextLengthValid(reference.company, minLength: 1, maxLength: 100)) {
      fieldErrors['company'] = ['Company must be between 1 and 100 characters'];
    }

    if (!isRequiredFieldValid(reference.email)) {
      fieldErrors['email'] = ['Email is required'];
    } else if (!isEmailValid(reference.email)) {
      fieldErrors['email'] = ['Please enter a valid email address'];
    }

    if (!isRequiredFieldValid(reference.phone)) {
      fieldErrors['phone'] = ['Phone number is required'];
    } else if (!isPhoneValid(reference.phone)) {
      fieldErrors['phone'] = ['Please enter a valid phone number'];
    }

    return ValidationResult(fieldErrors: fieldErrors);
  }

  /// Validate Course
  ValidationResult validateCourse(Course course) {
    final fieldErrors = <String, List<String>>{};

    // Required fields validation
    if (!isRequiredFieldValid(course.name)) {
      fieldErrors['name'] = ['Course name is required'];
    } else if (!isTextLengthValid(course.name, minLength: 1, maxLength: 100)) {
      fieldErrors['name'] = ['Course name must be between 1 and 100 characters'];
    }

    if (!isRequiredFieldValid(course.institution)) {
      fieldErrors['institution'] = ['Institution is required'];
    } else if (!isTextLengthValid(course.institution, minLength: 1, maxLength: 100)) {
      fieldErrors['institution'] = ['Institution must be between 1 and 100 characters'];
    }

    // Completion date should not be in the future
    if (course.completionDate.isAfter(DateTime.now())) {
      fieldErrors['completionDate'] = ['Completion date cannot be in the future'];
    }

    // Optional description validation
    if (course.description != null && course.description!.isNotEmpty) {
      if (!isTextLengthValid(course.description!, minLength: 1, maxLength: 500)) {
        fieldErrors['description'] = ['Description must be between 1 and 500 characters'];
      }
    }

    // Optional certificate URL validation
    if (course.certificateUrl != null && course.certificateUrl!.isNotEmpty) {
      if (!isUrlValid(course.certificateUrl!)) {
        fieldErrors['certificateUrl'] = ['Please enter a valid certificate URL'];
      }
    }

    return ValidationResult(fieldErrors: fieldErrors);
  }

  /// Validate WebsiteSocial
  ValidationResult validateWebsiteSocial(WebsiteSocial websiteSocial) {
    final fieldErrors = <String, List<String>>{};

    // Required fields validation
    if (!isRequiredFieldValid(websiteSocial.label)) {
      fieldErrors['label'] = ['Label is required'];
    } else if (!isTextLengthValid(websiteSocial.label, minLength: 1, maxLength: 50)) {
      fieldErrors['label'] = ['Label must be between 1 and 50 characters'];
    }

    if (!isRequiredFieldValid(websiteSocial.url)) {
      fieldErrors['url'] = ['URL is required'];
    } else if (!isUrlValid(websiteSocial.url)) {
      fieldErrors['url'] = ['Please enter a valid URL'];
    }

    return ValidationResult(fieldErrors: fieldErrors);
  }

  /// Validate CustomSection
  ValidationResult validateCustomSection(CustomSection customSection) {
    final fieldErrors = <String, List<String>>{};

    // Required fields validation
    if (!isRequiredFieldValid(customSection.title)) {
      fieldErrors['title'] = ['Section title is required'];
    } else if (!isTextLengthValid(customSection.title, minLength: 1, maxLength: 100)) {
      fieldErrors['title'] = ['Section title must be between 1 and 100 characters'];
    }

    if (!isRequiredFieldValid(customSection.content)) {
      fieldErrors['content'] = ['Section content is required'];
    } else if (!isTextLengthValid(customSection.content, minLength: 10, maxLength: 2000)) {
      fieldErrors['content'] = ['Section content must be between 10 and 2000 characters'];
    }

    return ValidationResult(fieldErrors: fieldErrors);
  }

  /// Validate complete resume
  ValidationResult validateCompleteResume(CompleteResume completeResume) {
    final fieldErrors = <String, List<String>>{};
    final generalErrors = <String>[];

    // Validate personal info
    if (completeResume.personalInfo == null) {
      generalErrors.add('Personal information is required');
    } else {
      final personalInfoResult = validatePersonalInfo(completeResume.personalInfo!);
      fieldErrors.addAll(personalInfoResult.fieldErrors);
    }

    // Validate experiences
    if (completeResume.experiences.isEmpty) {
      generalErrors.add('At least one work experience is required');
    } else {
      for (int i = 0; i < completeResume.experiences.length; i++) {
        final experienceResult = validateExperience(completeResume.experiences[i]);
        for (final entry in experienceResult.fieldErrors.entries) {
          final key = 'experience_${i}_${entry.key}';
          fieldErrors[key] = entry.value;
        }
      }
    }

    // Validate education
    if (completeResume.education.isEmpty) {
      generalErrors.add('At least one education entry is required');
    } else {
      for (int i = 0; i < completeResume.education.length; i++) {
        final educationResult = validateEducation(completeResume.education[i]);
        for (final entry in educationResult.fieldErrors.entries) {
          final key = 'education_${i}_${entry.key}';
          fieldErrors[key] = entry.value;
        }
      }
    }

    // Validate skills
    if (completeResume.skills.isEmpty) {
      generalErrors.add('At least three skills are required');
    } else if (completeResume.skills.length < 3) {
      generalErrors.add('At least three skills are required');
    } else {
      for (int i = 0; i < completeResume.skills.length; i++) {
        final skillResult = validateSkill(completeResume.skills[i]);
        for (final entry in skillResult.fieldErrors.entries) {
          final key = 'skill_${i}_${entry.key}';
          fieldErrors[key] = entry.value;
        }
      }
    }

    // Validate projects (optional but if present, must be valid)
    for (int i = 0; i < completeResume.projects.length; i++) {
      final projectResult = validateProject(completeResume.projects[i]);
      for (final entry in projectResult.fieldErrors.entries) {
        final key = 'project_${i}_${entry.key}';
        fieldErrors[key] = entry.value;
      }
    }

    // Validate certifications (optional but if present, must be valid)
    for (int i = 0; i < completeResume.certifications.length; i++) {
      final certificationResult = validateCertification(completeResume.certifications[i]);
      for (final entry in certificationResult.fieldErrors.entries) {
        final key = 'certification_${i}_${entry.key}';
        fieldErrors[key] = entry.value;
      }
    }

    // Validate languages (optional but if present, must be valid)
    for (int i = 0; i < completeResume.languages.length; i++) {
      final languageResult = validateLanguage(completeResume.languages[i]);
      for (final entry in languageResult.fieldErrors.entries) {
        final key = 'language_${i}_${entry.key}';
        fieldErrors[key] = entry.value;
      }
    }

    // Validate hobbies (optional but if present, must be valid)
    for (int i = 0; i < completeResume.hobbies.length; i++) {
      final hobbyResult = validateHobby(completeResume.hobbies[i]);
      for (final entry in hobbyResult.fieldErrors.entries) {
        final key = 'hobby_${i}_${entry.key}';
        fieldErrors[key] = entry.value;
      }
    }

    // Validate references (optional but if present, must be valid)
    for (int i = 0; i < completeResume.references.length; i++) {
      final referenceResult = validateReference(completeResume.references[i]);
      for (final entry in referenceResult.fieldErrors.entries) {
        final key = 'reference_${i}_${entry.key}';
        fieldErrors[key] = entry.value;
      }
    }

    // Validate courses (optional but if present, must be valid)
    for (int i = 0; i < completeResume.courses.length; i++) {
      final courseResult = validateCourse(completeResume.courses[i]);
      for (final entry in courseResult.fieldErrors.entries) {
        final key = 'course_${i}_${entry.key}';
        fieldErrors[key] = entry.value;
      }
    }

    // Validate websites/socials (optional but if present, must be valid)
    for (int i = 0; i < completeResume.websitesSocials.length; i++) {
      final websiteSocialResult = validateWebsiteSocial(completeResume.websitesSocials[i]);
      for (final entry in websiteSocialResult.fieldErrors.entries) {
        final key = 'websiteSocial_${i}_${entry.key}';
        fieldErrors[key] = entry.value;
      }
    }

    // Validate custom sections (optional but if present, must be valid)
    for (int i = 0; i < completeResume.customSections.length; i++) {
      final customSectionResult = validateCustomSection(completeResume.customSections[i]);
      for (final entry in customSectionResult.fieldErrors.entries) {
        final key = 'customSection_${i}_${entry.key}';
        fieldErrors[key] = entry.value;
      }
    }

    return ValidationResult(
      fieldErrors: fieldErrors,
      generalErrors: generalErrors,
    );
  }

  /// Get character count for a field with validation
  Map<String, dynamic> getCharacterCount(String text, {required int maxLength}) {
    final currentLength = text.length;
    final remaining = maxLength - currentLength;
    final isValid = currentLength <= maxLength;

    return {
      'current': currentLength,
      'max': maxLength,
      'remaining': remaining,
      'isValid': isValid,
      'percentage': (currentLength / maxLength * 100).clamp(0, 100).round(),
    };
  }

  /// Validate field length with detailed feedback
  Map<String, dynamic> validateFieldLength(
    String text, {
    int minLength = 0,
    int maxLength = 1000,
    bool required = false,
  }) {
    final trimmedText = text.trim();
    final length = trimmedText.length;
    final errors = <String>[];

    if (required && length == 0) {
      errors.add('This field is required');
    } else if (length > 0 && length < minLength) {
      // Only check minimum length if text is not empty (for optional fields)
      errors.add('Must be at least $minLength characters');
    } else if (length > maxLength) {
      errors.add('Must be no more than $maxLength characters');
    }

    return {
      'isValid': errors.isEmpty,
      'errors': errors,
      'length': length,
      'minLength': minLength,
      'maxLength': maxLength,
      'remaining': maxLength - length,
    };
  }
}