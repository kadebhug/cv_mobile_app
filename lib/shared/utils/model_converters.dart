import 'package:drift/drift.dart';
import '../../core/database/database.dart' as db;
import '../models/models_exports.dart' as models;

/// Utility class for converting between Drift data classes and domain models
class ModelConverters {
  
  // Resume conversions
  static models.Resume resumeFromData(db.ResumeData data) {
    return models.Resume(
      id: data.id,
      title: data.title,
      template: data.template,
      createdAt: data.createdAt,
      updatedAt: data.updatedAt,
      isActive: data.isActive,
    );
  }
  
  static db.ResumeCompanion resumeToCompanion(models.Resume resume) {
    return db.ResumeCompanion(
      id: Value(resume.id),
      title: Value(resume.title),
      template: Value(resume.template),
      createdAt: Value(resume.createdAt),
      updatedAt: Value(resume.updatedAt),
      isActive: Value(resume.isActive),
    );
  }
  
  // PersonalInfo conversions
  static models.PersonalInfo personalInfoFromData(db.PersonalInfoData data) {
    return models.PersonalInfo(
      id: data.id,
      resumeId: data.resumeId,
      firstName: data.firstName,
      lastName: data.lastName,
      email: data.email,
      phone: data.phone,
      address: data.address,
      city: data.city,
      state: data.state,
      zipCode: data.zipCode,
      country: data.country,
      summary: data.summary,
      photoPath: data.photoPath,
      linkedinUrl: data.linkedinUrl,
      websiteUrl: data.websiteUrl,
    );
  }
  
  static db.PersonalInfoCompanion personalInfoToCompanion(models.PersonalInfo personalInfo) {
    return db.PersonalInfoCompanion(
      id: Value(personalInfo.id),
      resumeId: Value(personalInfo.resumeId),
      firstName: Value(personalInfo.firstName),
      lastName: Value(personalInfo.lastName),
      email: Value(personalInfo.email),
      phone: Value(personalInfo.phone),
      address: Value(personalInfo.address),
      city: Value(personalInfo.city),
      state: Value(personalInfo.state),
      zipCode: Value(personalInfo.zipCode),
      country: Value(personalInfo.country),
      summary: Value(personalInfo.summary),
      photoPath: Value(personalInfo.photoPath),
      linkedinUrl: Value(personalInfo.linkedinUrl),
      websiteUrl: Value(personalInfo.websiteUrl),
    );
  }
  
  // Experience conversions
  static models.Experience experienceFromData(db.ExperienceData data) {
    return models.Experience(
      id: data.id,
      resumeId: data.resumeId,
      companyName: data.companyName,
      jobTitle: data.jobTitle,
      location: data.location,
      startDate: data.startDate,
      endDate: data.endDate,
      isCurrent: data.isCurrent,
      description: data.description,
      orderIndex: data.orderIndex,
    );
  }
  
  static db.ExperienceCompanion experienceToCompanion(models.Experience experience) {
    return db.ExperienceCompanion(
      id: Value(experience.id),
      resumeId: Value(experience.resumeId),
      companyName: Value(experience.companyName),
      jobTitle: Value(experience.jobTitle),
      location: Value(experience.location),
      startDate: Value(experience.startDate),
      endDate: Value(experience.endDate),
      isCurrent: Value(experience.isCurrent),
      description: Value(experience.description),
      orderIndex: Value(experience.orderIndex),
    );
  }
  
  // Education conversions
  static models.Education educationFromData(db.EducationData data) {
    return models.Education(
      id: data.id,
      resumeId: data.resumeId,
      schoolName: data.schoolName,
      degree: data.degree,
      fieldOfStudy: data.fieldOfStudy,
      location: data.location,
      startDate: data.startDate,
      endDate: data.endDate,
      isCurrent: data.isCurrent,
      gpa: data.gpa,
      honors: data.honors,
      orderIndex: data.orderIndex,
    );
  }
  
  static db.EducationCompanion educationToCompanion(models.Education education) {
    return db.EducationCompanion(
      id: Value(education.id),
      resumeId: Value(education.resumeId),
      schoolName: Value(education.schoolName),
      degree: Value(education.degree),
      fieldOfStudy: Value(education.fieldOfStudy),
      location: Value(education.location),
      startDate: Value(education.startDate),
      endDate: Value(education.endDate),
      isCurrent: Value(education.isCurrent),
      gpa: Value(education.gpa),
      honors: Value(education.honors),
      orderIndex: Value(education.orderIndex),
    );
  }
  
  // Skill conversions
  static models.Skill skillFromData(db.SkillData data) {
    return models.Skill(
      id: data.id,
      resumeId: data.resumeId,
      name: data.name,
      category: data.category,
      proficiencyLevel: data.proficiencyLevel,
      orderIndex: data.orderIndex,
    );
  }
  
  static db.SkillCompanion skillToCompanion(models.Skill skill) {
    return db.SkillCompanion(
      id: Value(skill.id),
      resumeId: Value(skill.resumeId),
      name: Value(skill.name),
      category: Value(skill.category),
      proficiencyLevel: Value(skill.proficiencyLevel),
      orderIndex: Value(skill.orderIndex),
    );
  }
  
  // Project conversions
  static models.Project projectFromData(db.ProjectData data) {
    return models.Project(
      id: data.id,
      resumeId: data.resumeId,
      name: data.name,
      description: data.description,
      technologies: data.technologies,
      url: data.url,
      startDate: data.startDate,
      endDate: data.endDate,
      isCurrent: data.isCurrent,
      orderIndex: data.orderIndex,
    );
  }
  
  static db.ProjectCompanion projectToCompanion(models.Project project) {
    return db.ProjectCompanion(
      id: Value(project.id),
      resumeId: Value(project.resumeId),
      name: Value(project.name),
      description: Value(project.description),
      technologies: Value(project.technologies),
      url: Value(project.url),
      startDate: Value(project.startDate),
      endDate: Value(project.endDate),
      isCurrent: Value(project.isCurrent),
      orderIndex: Value(project.orderIndex),
    );
  }
  
  // Certification conversions
  static models.Certification certificationFromData(db.CertificationData data) {
    return models.Certification(
      id: data.id,
      resumeId: data.resumeId,
      name: data.name,
      issuingOrganization: data.issuingOrganization,
      issueDate: data.issueDate,
      expiryDate: data.expiryDate,
      credentialId: data.credentialId,
      url: data.url,
      orderIndex: data.orderIndex,
    );
  }
  
  static db.CertificationCompanion certificationToCompanion(models.Certification certification) {
    return db.CertificationCompanion(
      id: Value(certification.id),
      resumeId: Value(certification.resumeId),
      name: Value(certification.name),
      issuingOrganization: Value(certification.issuingOrganization),
      issueDate: Value(certification.issueDate),
      expiryDate: Value(certification.expiryDate),
      credentialId: Value(certification.credentialId),
      url: Value(certification.url),
      orderIndex: Value(certification.orderIndex),
    );
  }
  
  // Language conversions
  static models.Language languageFromData(db.LanguageData data) {
    return models.Language(
      id: data.id,
      resumeId: data.resumeId,
      name: data.name,
      proficiency: data.proficiency,
      orderIndex: data.orderIndex,
    );
  }
  
  static db.LanguageCompanion languageToCompanion(models.Language language) {
    return db.LanguageCompanion(
      id: Value(language.id),
      resumeId: Value(language.resumeId),
      name: Value(language.name),
      proficiency: Value(language.proficiency),
      orderIndex: Value(language.orderIndex),
    );
  }
  
  // Hobby conversions
  static models.Hobby hobbyFromData(db.HobbyData data) {
    return models.Hobby(
      id: data.id,
      resumeId: data.resumeId,
      name: data.name,
      description: data.description,
      category: data.category,
      orderIndex: data.orderIndex,
    );
  }
  
  static db.HobbyCompanion hobbyToCompanion(models.Hobby hobby) {
    return db.HobbyCompanion(
      id: Value(hobby.id),
      resumeId: Value(hobby.resumeId),
      name: Value(hobby.name),
      description: Value(hobby.description),
      category: Value(hobby.category),
      orderIndex: Value(hobby.orderIndex),
    );
  }
  
  // Reference conversions
  static models.Reference referenceFromData(db.ReferenceData data) {
    return models.Reference(
      id: data.id,
      resumeId: data.resumeId,
      name: data.name,
      position: data.position,
      company: data.company,
      email: data.email,
      phone: data.phone,
      orderIndex: data.orderIndex,
    );
  }
  
  static db.ReferenceCompanion referenceToCompanion(models.Reference reference) {
    return db.ReferenceCompanion(
      id: Value(reference.id),
      resumeId: Value(reference.resumeId),
      name: Value(reference.name),
      position: Value(reference.position),
      company: Value(reference.company),
      email: Value(reference.email),
      phone: Value(reference.phone),
      orderIndex: Value(reference.orderIndex),
    );
  }
  
  // Course conversions
  static models.Course courseFromData(db.CourseData data) {
    return models.Course(
      id: data.id,
      resumeId: data.resumeId,
      name: data.name,
      institution: data.institution,
      completionDate: data.completionDate,
      description: data.description,
      certificateUrl: data.certificateUrl,
      orderIndex: data.orderIndex,
    );
  }
  
  static db.CourseCompanion courseToCompanion(models.Course course) {
    return db.CourseCompanion(
      id: Value(course.id),
      resumeId: Value(course.resumeId),
      name: Value(course.name),
      institution: Value(course.institution),
      completionDate: Value(course.completionDate),
      description: Value(course.description),
      certificateUrl: Value(course.certificateUrl),
      orderIndex: Value(course.orderIndex),
    );
  }
  
  // WebsiteSocial conversions
  static models.WebsiteSocial websiteSocialFromData(db.WebsiteSocialData data) {
    return models.WebsiteSocial(
      id: data.id,
      resumeId: data.resumeId,
      label: data.label,
      url: data.url,
      orderIndex: data.orderIndex,
    );
  }
  
  static db.WebsiteSocialCompanion websiteSocialToCompanion(models.WebsiteSocial websiteSocial) {
    return db.WebsiteSocialCompanion(
      id: Value(websiteSocial.id),
      resumeId: Value(websiteSocial.resumeId),
      label: Value(websiteSocial.label),
      url: Value(websiteSocial.url),
      orderIndex: Value(websiteSocial.orderIndex),
    );
  }
  
  // CustomSection conversions
  static models.CustomSection customSectionFromData(db.CustomSectionData data) {
    return models.CustomSection(
      id: data.id,
      resumeId: data.resumeId,
      title: data.title,
      content: data.content,
      orderIndex: data.orderIndex,
    );
  }
  
  static db.CustomSectionCompanion customSectionToCompanion(models.CustomSection customSection) {
    return db.CustomSectionCompanion(
      id: Value(customSection.id),
      resumeId: Value(customSection.resumeId),
      title: Value(customSection.title),
      content: Value(customSection.content),
      orderIndex: Value(customSection.orderIndex),
    );
  }
}