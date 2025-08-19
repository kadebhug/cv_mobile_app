import 'package:equatable/equatable.dart';
import 'resume.dart';
import 'personal_info.dart';
import 'experience.dart';
import 'education.dart';
import 'skill.dart';
import 'project.dart';
import 'certification.dart';
import 'language.dart';
import 'hobby.dart';
import 'reference.dart';
import 'course.dart';
import 'website_social.dart';
import 'custom_section.dart';

class CompleteResume extends Equatable {
  final Resume resume;
  final PersonalInfo? personalInfo;
  final List<Experience> experiences;
  final List<Education> education;
  final List<Skill> skills;
  final List<Project> projects;
  final List<Certification> certifications;
  final List<Language> languages;
  final List<Hobby> hobbies;
  final List<Reference> references;
  final List<Course> courses;
  final List<WebsiteSocial> websitesSocials;
  final List<CustomSection> customSections;

  const CompleteResume({
    required this.resume,
    this.personalInfo,
    this.experiences = const [],
    this.education = const [],
    this.skills = const [],
    this.projects = const [],
    this.certifications = const [],
    this.languages = const [],
    this.hobbies = const [],
    this.references = const [],
    this.courses = const [],
    this.websitesSocials = const [],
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

  CompleteResume copyWith({
    Resume? resume,
    PersonalInfo? personalInfo,
    List<Experience>? experiences,
    List<Education>? education,
    List<Skill>? skills,
    List<Project>? projects,
    List<Certification>? certifications,
    List<Language>? languages,
    List<Hobby>? hobbies,
    List<Reference>? references,
    List<Course>? courses,
    List<WebsiteSocial>? websitesSocials,
    List<CustomSection>? customSections,
  }) {
    return CompleteResume(
      resume: resume ?? this.resume,
      personalInfo: personalInfo ?? this.personalInfo,
      experiences: experiences ?? this.experiences,
      education: education ?? this.education,
      skills: skills ?? this.skills,
      projects: projects ?? this.projects,
      certifications: certifications ?? this.certifications,
      languages: languages ?? this.languages,
      hobbies: hobbies ?? this.hobbies,
      references: references ?? this.references,
      courses: courses ?? this.courses,
      websitesSocials: websitesSocials ?? this.websitesSocials,
      customSections: customSections ?? this.customSections,
    );
  }

  @override
  List<Object?> get props => [
        resume,
        personalInfo,
        experiences,
        education,
        skills,
        projects,
        certifications,
        languages,
        hobbies,
        references,
        courses,
        websitesSocials,
        customSections,
      ];

  @override
  String toString() {
    return 'CompleteResume(resume: $resume, personalInfo: $personalInfo, experiences: $experiences, education: $education, skills: $skills, projects: $projects, certifications: $certifications, languages: $languages, hobbies: $hobbies, references: $references, courses: $courses, websitesSocials: $websitesSocials, customSections: $customSections)';
  }
} 