import 'package:equatable/equatable.dart';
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
import 'complete_resume.dart';

class ResumeData extends Equatable {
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

  const ResumeData({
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

  factory ResumeData.fromCompleteResume(CompleteResume completeResume) {
    return ResumeData(
      personalInfo: completeResume.personalInfo,
      experiences: completeResume.experiences,
      education: completeResume.education,
      skills: completeResume.skills,
      projects: completeResume.projects,
      certifications: completeResume.certifications,
      languages: completeResume.languages,
      hobbies: completeResume.hobbies,
      references: completeResume.references,
      courses: completeResume.courses,
      websitesSocials: completeResume.websitesSocials,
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
      'references': references.map((e) => e.toMap()).toList(),
      'courses': courses.map((e) => e.toMap()).toList(),
      'websitesSocials': websitesSocials.map((e) => e.toMap()).toList(),
      'customSections': customSections.map((e) => e.toMap()).toList(),
    };
  }

  ResumeData copyWith({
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
    return ResumeData(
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
    return 'ResumeData(personalInfo: $personalInfo, experiences: $experiences, education: $education, skills: $skills, projects: $projects, certifications: $certifications, languages: $languages, hobbies: $hobbies, references: $references, courses: $courses, websitesSocials: $websitesSocials, customSections: $customSections)';
  }
} 