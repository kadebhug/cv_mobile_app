import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import '../../core/database/database.dart' as db;
import '../models/resume_models.dart';

// Resume DAO
class ResumeDao {
  final db.ResumeDatabase _database;

  ResumeDao(this._database);

  // Create a new resume
  Future<int> createResume(db.ResumesCompanion resume) async {
    return await _database.into(_database.resumes).insert(resume);
  }

  // Get all resumes
  Stream<List<db.Resume>> getAllResumes() {
    return (_database.select(_database.resumes)
          ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
        .watch();
  }

  // Get resume by ID
  Future<db.Resume?> getResumeById(String id) async {
    final query = _database.select(_database.resumes)..where((t) => t.id.equals(id));
    return await query.getSingleOrNull();
  }

  // Update resume
  Future<bool> updateResume(db.ResumesCompanion resume) async {
    return await _database.update(_database.resumes).replace(resume);
  }

  // Delete resume
  Future<int> deleteResume(String id) async {
    return await (_database.delete(_database.resumes)..where((t) => t.id.equals(id))).go();
  }

  // Set resume as active
  Future<void> setActiveResume(String id) async {
    // First, deactivate all resumes
    await (_database.update(_database.resumes)..where((t) => t.isActive.equals(true)))
        .write(const db.ResumesCompanion(isActive: Value(false)));
    
    // Then activate the selected resume
    await (_database.update(_database.resumes)..where((t) => t.id.equals(id)))
        .write(const db.ResumesCompanion(isActive: Value(true)));
  }

  // Get active resume
  Future<db.Resume?> getActiveResume() async {
    final query = _database.select(_database.resumes)..where((t) => t.isActive.equals(true));
    return await query.getSingleOrNull();
  }
}

// Personal Information DAO
class PersonalInfoDao {
  final db.ResumeDatabase _database;

  PersonalInfoDao(this._database);

  // Create or update personal info
  Future<int> upsertPersonalInfo(db.PersonalInfoCompanion personalInfo) async {
    final existing = await getPersonalInfoByResumeId(personalInfo.resumeId.value);
    
    if (existing != null) {
      await (_database.update(_database.personalInfo)
            ..where((t) => t.resumeId.equals(personalInfo.resumeId.value)))
          .write(personalInfo);
      return 1;
    } else {
      return await _database.into(_database.personalInfo).insert(personalInfo);
    }
  }

  // Get personal info by resume ID
  Future<db.PersonalInfoData?> getPersonalInfoByResumeId(String resumeId) async {
    final query = _database.select(_database.personalInfo)
      ..where((t) => t.resumeId.equals(resumeId));
    return await query.getSingleOrNull();
  }

  // Delete personal info
  Future<int> deletePersonalInfo(String id) async {
    return await (_database.delete(_database.personalInfo)..where((t) => t.id.equals(id))).go();
  }
}

// Experience DAO
class ExperienceDao {
  final db.ResumeDatabase _database;

  ExperienceDao(this._database);

  // Create experience
  Future<int> createExperience(db.ExperienceCompanion experience) async {
    return await _database.into(_database.experience).insert(experience);
  }

  // Get experiences by resume ID
  Stream<List<db.ExperienceData>> getExperiencesByResumeId(String resumeId) {
    return (_database.select(_database.experience)
          ..where((t) => t.resumeId.equals(resumeId))
          ..orderBy([(t) => OrderingTerm.desc(t.orderIndex)]))
        .watch();
  }

  // Update experience
  Future<bool> updateExperience(db.ExperienceCompanion experience) async {
    return await _database.update(_database.experience).replace(experience);
  }

  // Delete experience
  Future<int> deleteExperience(String id) async {
    return await (_database.delete(_database.experience)..where((t) => t.id.equals(id))).go();
  }

  // Reorder experiences
  Future<void> reorderExperiences(List<String> experienceIds) async {
    for (int i = 0; i < experienceIds.length; i++) {
      await (_database.update(_database.experience)
            ..where((t) => t.id.equals(experienceIds[i])))
          .write(db.ExperienceCompanion(orderIndex: Value(i)));
    }
  }
}

// Education DAO
class EducationDao {
  final db.ResumeDatabase _database;

  EducationDao(this._database);

  // Create education
  Future<int> createEducation(db.EducationCompanion education) async {
    return await _database.into(_database.education).insert(education);
  }

  // Get education by resume ID
  Stream<List<db.EducationData>> getEducationByResumeId(String resumeId) {
    return (_database.select(_database.education)
          ..where((t) => t.resumeId.equals(resumeId))
          ..orderBy([(t) => OrderingTerm.desc(t.orderIndex)]))
        .watch();
  }

  // Update education
  Future<bool> updateEducation(db.EducationCompanion education) async {
    return await _database.update(_database.education).replace(education);
  }

  // Delete education
  Future<int> deleteEducation(String id) async {
    return await (_database.delete(_database.education)..where((t) => t.id.equals(id))).go();
  }

  // Reorder education
  Future<void> reorderEducation(List<String> educationIds) async {
    for (int i = 0; i < educationIds.length; i++) {
      await (_database.update(_database.education)
            ..where((t) => t.id.equals(educationIds[i])))
          .write(db.EducationCompanion(orderIndex: Value(i)));
    }
  }
}

// Skills DAO
class SkillsDao {
  final db.ResumeDatabase _database;

  SkillsDao(this._database);

  // Create skill
  Future<int> createSkill(db.SkillsCompanion skill) async {
    return await _database.into(_database.skills).insert(skill);
  }

  // Get skills by resume ID
  Stream<List<db.Skill>> getSkillsByResumeId(String resumeId) {
    return (_database.select(_database.skills)
          ..where((t) => t.resumeId.equals(resumeId))
          ..orderBy([(t) => OrderingTerm.asc(t.orderIndex)]))
        .watch();
  }

  // Get skills by category
  Stream<List<db.Skill>> getSkillsByCategory(String resumeId, String category) {
    return (_database.select(_database.skills)
          ..where((t) => t.resumeId.equals(resumeId) & t.category.equals(category))
          ..orderBy([(t) => OrderingTerm.asc(t.orderIndex)]))
        .watch();
  }

  // Update skill
  Future<bool> updateSkill(db.SkillsCompanion skill) async {
    return await _database.update(_database.skills).replace(skill);
  }

  // Delete skill
  Future<int> deleteSkill(String id) async {
    return await (_database.delete(_database.skills)..where((t) => t.id.equals(id))).go();
  }

  // Reorder skills
  Future<void> reorderSkills(List<String> skillIds) async {
    for (int i = 0; i < skillIds.length; i++) {
      await (_database.update(_database.skills)
            ..where((t) => t.id.equals(skillIds[i])))
          .write(db.SkillsCompanion(orderIndex: Value(i)));
    }
  }

  // Get skill categories
  Future<List<String>> getSkillCategories(String resumeId) async {
    final query = _database.select(_database.skills)
      ..where((t) => t.resumeId.equals(resumeId));
    
    final results = await query.get();
    return results.map((row) => row.category).toSet().toList();
  }
}

// Projects DAO
class ProjectsDao {
  final db.ResumeDatabase _database;

  ProjectsDao(this._database);

  // Create project
  Future<int> createProject(db.ProjectsCompanion project) async {
    return await _database.into(_database.projects).insert(project);
  }

  // Get projects by resume ID
  Stream<List<db.Project>> getProjectsByResumeId(String resumeId) {
    return (_database.select(_database.projects)
          ..where((t) => t.resumeId.equals(resumeId))
          ..orderBy([(t) => OrderingTerm.desc(t.orderIndex)]))
        .watch();
  }

  // Update project
  Future<bool> updateProject(db.ProjectsCompanion project) async {
    return await _database.update(_database.projects).replace(project);
  }

  // Delete project
  Future<int> deleteProject(String id) async {
    return await (_database.delete(_database.projects)..where((t) => t.id.equals(id))).go();
  }

  // Reorder projects
  Future<void> reorderProjects(List<String> projectIds) async {
    for (int i = 0; i < projectIds.length; i++) {
      await (_database.update(_database.projects)
            ..where((t) => t.id.equals(projectIds[i])))
          .write(db.ProjectsCompanion(orderIndex: Value(i)));
    }
  }
}

// Certifications DAO
class CertificationsDao {
  final db.ResumeDatabase _database;

  CertificationsDao(this._database);

  // Create certification
  Future<int> createCertification(db.CertificationsCompanion certification) async {
    return await _database.into(_database.certifications).insert(certification);
  }

  // Get certifications by resume ID
  Stream<List<db.Certification>> getCertificationsByResumeId(String resumeId) {
    return (_database.select(_database.certifications)
          ..where((t) => t.resumeId.equals(resumeId))
          ..orderBy([(t) => OrderingTerm.desc(t.orderIndex)]))
        .watch();
  }

  // Update certification
  Future<bool> updateCertification(db.CertificationsCompanion certification) async {
    return await _database.update(_database.certifications).replace(certification);
  }

  // Delete certification
  Future<int> deleteCertification(String id) async {
    return await (_database.delete(_database.certifications)..where((t) => t.id.equals(id))).go();
  }

  // Reorder certifications
  Future<void> reorderCertifications(List<String> certificationIds) async {
    for (int i = 0; i < certificationIds.length; i++) {
      await (_database.update(_database.certifications)
            ..where((t) => t.id.equals(certificationIds[i])))
          .write(db.CertificationsCompanion(orderIndex: Value(i)));
    }
  }

  // Get expired certifications
  Stream<List<Certification>> getExpiredCertifications(String resumeId) {
    final now = DateTime.now();
    return (_database.select(_database.certifications)
          ..where((t) => t.resumeId.equals(resumeId) & t.expiryDate.isSmallerThanValue(now))
          ..orderBy([(t) => OrderingTerm.asc(t.expiryDate)]))
        .watch()
        .map((dataList) => dataList.map((item) => Certification(
          id: item.id,
          resumeId: item.resumeId,
          name: item.name,
          issuingOrganization: item.issuingOrganization,
          issueDate: item.issueDate,
          expiryDate: item.expiryDate,
          credentialId: item.credentialId,
          url: item.url,
          orderIndex: item.orderIndex,
        )).toList());
  }
}

// Languages DAO
class LanguagesDao {
  final db.ResumeDatabase _database;

  LanguagesDao(this._database);

  // Create language
  Future<int> createLanguage(db.LanguagesCompanion language) async {
    return await _database.into(_database.languages).insert(language);
  }

  // Get languages by resume ID
  Stream<List<db.Language>> getLanguagesByResumeId(String resumeId) {
    return (_database.select(_database.languages)
          ..where((t) => t.resumeId.equals(resumeId))
          ..orderBy([(t) => OrderingTerm.asc(t.orderIndex)]))
        .watch();
  }

  // Update language
  Future<bool> updateLanguage(db.LanguagesCompanion language) async {
    return await _database.update(_database.languages).replace(language);
  }

  // Delete language
  Future<int> deleteLanguage(String id) async {
    return await (_database.delete(_database.languages)..where((t) => t.id.equals(id))).go();
  }

  // Reorder languages
  Future<void> reorderLanguages(List<String> languageIds) async {
    for (int i = 0; i < languageIds.length; i++) {
      await (_database.update(_database.languages)
            ..where((t) => t.id.equals(languageIds[i])))
          .write(db.LanguagesCompanion(orderIndex: Value(i)));
    }
  }
}

// Hobbies DAO
class HobbiesDao {
  final db.ResumeDatabase _database;

  HobbiesDao(this._database);

  // Create hobby
  Future<int> createHobby(db.HobbiesCompanion hobby) async {
    return await _database.into(_database.hobbies).insert(hobby);
  }

  // Get hobbies by resume ID
  Stream<List<db.Hobby>> getHobbiesByResumeId(String resumeId) {
    return (_database.select(_database.hobbies)
          ..where((t) => t.resumeId.equals(resumeId))
          ..orderBy([(t) => OrderingTerm.asc(t.orderIndex)]))
        .watch();
  }

  // Update hobby
  Future<bool> updateHobby(db.HobbiesCompanion hobby) async {
    return await _database.update(_database.hobbies).replace(hobby);
  }

  // Delete hobby
  Future<int> deleteHobby(String id) async {
    return await (_database.delete(_database.hobbies)..where((t) => t.id.equals(id))).go();
  }

  // Reorder hobbies
  Future<void> reorderHobbies(List<String> hobbyIds) async {
    for (int i = 0; i < hobbyIds.length; i++) {
      await (_database.update(_database.hobbies)
            ..where((t) => t.id.equals(hobbyIds[i])))
          .write(db.HobbiesCompanion(orderIndex: Value(i)));
    }
  }
}

// Custom Sections DAO
class CustomSectionsDao {
  final db.ResumeDatabase _database;

  CustomSectionsDao(this._database);

  // Create custom section
  Future<int> createCustomSection(db.CustomSectionsCompanion customSection) async {
    return await _database.into(_database.customSections).insert(customSection);
  }

  // Get custom sections by resume ID
  Stream<List<db.CustomSection>> getCustomSectionsByResumeId(String resumeId) {
    return (_database.select(_database.customSections)
          ..where((t) => t.resumeId.equals(resumeId))
          ..orderBy([(t) => OrderingTerm.asc(t.orderIndex)]))
        .watch();
  }

  // Update custom section
  Future<bool> updateCustomSection(db.CustomSectionsCompanion customSection) async {
    return await _database.update(_database.customSections).replace(customSection);
  }

  // Delete custom section
  Future<int> deleteCustomSection(String id) async {
    return await (_database.delete(_database.customSections)..where((t) => t.id.equals(id))).go();
  }

  // Reorder custom sections
  Future<void> reorderCustomSections(List<String> customSectionIds) async {
    for (int i = 0; i < customSectionIds.length; i++) {
      await (_database.update(_database.customSections)
            ..where((t) => t.id.equals(customSectionIds[i])))
          .write(db.CustomSectionsCompanion(orderIndex: Value(i)));
    }
  }
}

// Main Resume Service that combines all DAOs
class ResumeService {
  final db.ResumeDatabase _database;
  late final ResumeDao _resumeDao;
  late final PersonalInfoDao _personalInfoDao;
  late final ExperienceDao _experienceDao;
  late final EducationDao _educationDao;
  late final SkillsDao _skillsDao;
  late final ProjectsDao _projectsDao;
  late final CertificationsDao _certificationsDao;
  late final LanguagesDao _languagesDao;
  late final HobbiesDao _hobbiesDao;
  late final CustomSectionsDao _customSectionsDao;

  ResumeService(this._database) {
    _resumeDao = ResumeDao(_database);
    _personalInfoDao = PersonalInfoDao(_database);
    _experienceDao = ExperienceDao(_database);
    _educationDao = EducationDao(_database);
    _skillsDao = SkillsDao(_database);
    _projectsDao = ProjectsDao(_database);
    _certificationsDao = CertificationsDao(_database);
    _languagesDao = LanguagesDao(_database);
    _hobbiesDao = HobbiesDao(_database);
    _customSectionsDao = CustomSectionsDao(_database);
  }

  // Delete entire resume with all sections
  Future<void> deleteCompleteResume(String resumeId) async {
    await _database.transaction(() async {
      // Delete all related data first
      await _personalInfoDao.deletePersonalInfo(resumeId);
      await _experienceDao.deleteExperience(resumeId);
      await _educationDao.deleteEducation(resumeId);
      await _skillsDao.deleteSkill(resumeId);
      await _projectsDao.deleteProject(resumeId);
      await _certificationsDao.deleteCertification(resumeId);
      await _languagesDao.deleteLanguage(resumeId);
      await _hobbiesDao.deleteHobby(resumeId);
      await _customSectionsDao.deleteCustomSection(resumeId);
      
      // Finally delete the resume
      await _resumeDao.deleteResume(resumeId);
    });
  }

  // Get DAOs for direct access
  ResumeDao get resumeDao => _resumeDao;
  PersonalInfoDao get personalInfoDao => _personalInfoDao;
  ExperienceDao get experienceDao => _experienceDao;
  EducationDao get educationDao => _educationDao;
  SkillsDao get skillsDao => _skillsDao;
  ProjectsDao get projectsDao => _projectsDao;
  CertificationsDao get certificationsDao => _certificationsDao;
  LanguagesDao get languagesDao => _languagesDao;
  HobbiesDao get hobbiesDao => _hobbiesDao;
  CustomSectionsDao get customSectionsDao => _customSectionsDao;
  
  // Get database for transactions
  db.ResumeDatabase get database => _database;
}

// Unified ResumeDao that provides all the methods needed for the edit page
// TODO: Fix type mapping between database and model types
/*
class UnifiedResumeDao {
  final ResumeDatabase _database;
  late final ResumeService _resumeService;

  UnifiedResumeDao(this._database) {
    _resumeService = ResumeService(_database);
  }

  // Resume methods
  Future<Resume?> getResume(String id) async {
    return await _resumeService.resumeDao.getResumeById(id);
  }

  Future<void> saveResume(Resume resume) async {
    if (resume.id.isEmpty) {
      // Create new resume
      await _resumeService.resumeDao.createResume(
        ResumesCompanion.insert(
          id: const Uuid().v4(),
          title: resume.title,
          template: resume.template,
          createdAt: resume.createdAt,
          updatedAt: resume.updatedAt,
          isActive: Value(resume.isActive),
        ),
      );
    } else {
      // Update existing resume
      await _resumeService.resumeDao.updateResume(
        ResumesCompanion(
          id: Value(resume.id),
          title: Value(resume.title),
          template: Value(resume.template),
          createdAt: Value(resume.createdAt),
          updatedAt: Value(resume.updatedAt),
          isActive: Value(resume.isActive),
        ),
      );
    }
  }

  // Personal Info methods
  Future<PersonalInfo?> getPersonalInfo(String resumeId) async {
    final data = await _resumeService.personalInfoDao.getPersonalInfoByResumeId(resumeId);
    if (data == null) return null;
    
    return PersonalInfo(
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

  Future<void> savePersonalInfo(PersonalInfo personalInfo) async {
    await _resumeService.personalInfoDao.upsertPersonalInfo(
      PersonalInfoCompanion.insert(
        id: personalInfo.id.isEmpty ? const Uuid().v4() : personalInfo.id,
        resumeId: personalInfo.resumeId,
        firstName: personalInfo.firstName,
        lastName: personalInfo.lastName,
        email: personalInfo.email,
        phone: personalInfo.phone,
        address: personalInfo.address,
        city: personalInfo.city,
        state: personalInfo.state,
        zipCode: personalInfo.zipCode,
        country: personalInfo.country,
        summary: personalInfo.summary,
        photoPath: Value(personalInfo.photoPath),
        linkedinUrl: Value(personalInfo.linkedinUrl),
        websiteUrl: Value(personalInfo.websiteUrl),
      ),
    );
  }

  // Experience methods
  Future<List<Experience>> getExperiences(String resumeId) async {
    final stream = _resumeService.experienceDao.getExperiencesByResumeId(resumeId);
    final data = await stream.first;
    
    return data.map((item) => Experience(
      id: item.id,
      resumeId: item.resumeId,
      companyName: item.companyName,
      jobTitle: item.jobTitle,
      location: item.location,
      startDate: item.startDate,
      endDate: item.endDate,
      isCurrent: item.isCurrent,
      description: item.description,
      orderIndex: item.orderIndex,
    )).toList();
  }

  Future<void> saveExperience(Experience experience) async {
    if (experience.id.isEmpty) {
      // Create new experience
      await _resumeService.experienceDao.createExperience(
        ExperienceCompanion.insert(
          id: const Uuid().v4(),
          resumeId: experience.resumeId,
          companyName: experience.companyName,
          jobTitle: experience.jobTitle,
          location: experience.location,
          startDate: experience.startDate,
          endDate: Value(experience.endDate),
          isCurrent: experience.isCurrent,
          description: experience.description,
          orderIndex: experience.orderIndex,
        ),
      );
    } else {
      // Update existing experience
      await _resumeService.experienceDao.updateExperience(
        ExperienceCompanion(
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
        ),
      );
    }
  }

  // Education methods
  Future<List<Education>> getEducation(String resumeId) async {
    final stream = _resumeService.educationDao.getEducationByResumeId(resumeId);
    final data = await stream.first;
    
    return data.map((item) => Education(
      id: item.id,
      resumeId: item.resumeId,
      schoolName: item.schoolName,
      degree: item.degree,
      fieldOfStudy: item.fieldOfStudy,
      location: item.location,
      startDate: item.startDate,
      endDate: item.endDate,
      isCurrent: item.isCurrent,
      gpa: item.gpa,
      honors: item.honors,
      orderIndex: item.orderIndex,
    )).toList();
  }

  Future<void> saveEducation(Education education) async {
    if (education.id.isEmpty) {
      // Create new education
      await _resumeService.educationDao.createEducation(
        EducationCompanion.insert(
          id: const Uuid().v4(),
          resumeId: education.resumeId,
          schoolName: education.schoolName,
          degree: education.degree,
          fieldOfStudy: education.fieldOfStudy,
          location: education.location,
          startDate: education.startDate,
          endDate: Value(education.endDate),
          isCurrent: education.isCurrent,
          gpa: Value(education.gpa),
          honors: Value(education.honors),
          orderIndex: education.orderIndex,
        ),
      );
    } else {
      // Update existing education
      await _resumeService.educationDao.updateEducation(
        EducationCompanion(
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
        ),
      );
    }
  }

  // Skills methods
  Future<List<Skill>> getSkills(String resumeId) async {
    final stream = _resumeService.skillsDao.getSkillsByResumeId(resumeId);
    final data = await stream.first;
    
    return data.map((item) => Skill(
      id: item.id,
      resumeId: item.resumeId,
      name: item.name,
      category: item.category,
      proficiencyLevel: item.proficiencyLevel,
      orderIndex: item.orderIndex,
    )).toList();
  }

  Future<void> saveSkill(Skill skill) async {
    if (skill.id.isEmpty) {
      // Create new skill
      await _resumeService.skillsDao.createSkill(
        SkillsCompanion.insert(
          id: const Uuid().v4(),
          resumeId: skill.resumeId,
          name: skill.name,
          category: skill.category,
          proficiencyLevel: skill.proficiencyLevel,
          orderIndex: skill.orderIndex,
        ),
      );
    } else {
      // Update existing skill
      await _resumeService.skillsDao.updateSkill(
        SkillsCompanion(
          id: Value(skill.id),
          resumeId: Value(skill.resumeId),
          name: Value(skill.name),
          category: Value(skill.category),
          proficiencyLevel: Value(skill.proficiencyLevel),
          orderIndex: Value(skill.orderIndex),
        ),
      );
    }
  }

  // Projects methods
  Future<List<Project>> getProjects(String resumeId) async {
    final stream = _resumeService.projectsDao.getProjectsByResumeId(resumeId);
    final data = await stream.first;
    
    return data.map((item) => Project(
      id: item.id,
      resumeId: item.resumeId,
      name: item.name,
      description: item.description,
      technologies: item.technologies,
      url: item.url,
      startDate: item.startDate,
      endDate: item.endDate,
      isCurrent: item.isCurrent,
      orderIndex: item.orderIndex,
    )).toList();
  }

  Future<void> saveProject(Project project) async {
    if (project.id.isEmpty) {
      // Create new project
      await _resumeService.projectsDao.createProject(
        ProjectsCompanion.insert(
          id: const Uuid().v4(),
          resumeId: project.resumeId,
          name: project.name,
          description: project.description,
          technologies: project.technologies,
          url: Value(project.url),
          startDate: project.startDate,
          endDate: Value(project.endDate),
          isCurrent: project.isCurrent,
          orderIndex: project.orderIndex,
        ),
      );
    } else {
      // Update existing project
      await _resumeService.projectsDao.updateProject(
        ProjectsCompanion(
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
        ),
      );
    }
  }

  // Certifications methods
  Future<List<Certification>> getCertifications(String resumeId) async {
    final stream = _resumeService.certificationsDao.getCertificationsByResumeId(resumeId);
    final data = await stream.first;
    
    return data.map((item) => Certification(
      id: item.id,
      resumeId: item.resumeId,
      name: item.name,
      issuingOrganization: item.issuingOrganization,
      issueDate: item.issueDate,
      expiryDate: item.expiryDate,
      credentialId: item.credentialId,
      url: item.url,
      orderIndex: item.orderIndex,
    )).toList();
  }

  Future<void> saveCertification(Certification certification) async {
    if (certification.id.isEmpty) {
      // Create new certification
      await _resumeService.certificationsDao.createCertification(
        CertificationsCompanion.insert(
          id: const Uuid().v4(),
          resumeId: certification.resumeId,
          name: certification.name,
          issuingOrganization: certification.issuingOrganization,
          issueDate: certification.issueDate,
          expiryDate: Value(certification.expiryDate),
          credentialId: Value(certification.credentialId),
          url: Value(certification.url),
          orderIndex: certification.orderIndex,
        ),
      );
    } else {
      // Update existing certification
      await _resumeService.certificationsDao.updateCertification(
        CertificationsCompanion(
          id: Value(certification.id),
          resumeId: Value(certification.resumeId),
          name: Value(certification.name),
          issuingOrganization: Value(certification.issuingOrganization),
          issueDate: Value(certification.issueDate),
          expiryDate: Value(certification.expiryDate),
          credentialId: Value(certification.credentialId),
          url: Value(certification.url),
          orderIndex: Value(certification.orderIndex),
        ),
      );
    }
  }

  // Languages methods
  Future<List<Language>> getLanguages(String resumeId) async {
    final stream = _resumeService.languagesDao.getLanguagesByResumeId(resumeId);
    final data = await stream.first;
    
    return data.map((item) => Language(
      id: item.id,
      resumeId: item.resumeId,
      name: item.name,
      proficiency: item.proficiency,
      orderIndex: item.orderIndex,
    )).toList();
  }

  Future<void> saveLanguage(Language language) async {
    if (language.id.isEmpty) {
      // Create new language
      await _resumeService.languagesDao.createLanguage(
        LanguagesCompanion.insert(
          id: const Uuid().v4(),
          resumeId: language.resumeId,
          name: language.name,
          proficiency: language.proficiency,
          orderIndex: language.orderIndex,
        ),
      );
    } else {
      // Update existing language
      await _resumeService.languagesDao.updateLanguage(
        LanguagesCompanion(
          id: Value(language.id),
          resumeId: Value(language.resumeId),
          name: Value(language.name),
          proficiency: Value(language.proficiency),
          orderIndex: Value(language.orderIndex),
        ),
      );
    }
  }

  // Hobbies methods
  Future<List<Hobby>> getHobbies(String resumeId) async {
    final stream = _resumeService.hobbiesDao.getHobbiesByResumeId(resumeId);
    final data = await stream.first;
    
    return data.map((item) => Hobby(
      id: item.id,
      resumeId: item.resumeId,
      name: item.name,
      description: item.description,
      category: item.category,
      orderIndex: item.orderIndex,
    )).toList();
  }

  Future<void> saveHobby(Hobby hobby) async {
    if (hobby.id.isEmpty) {
      // Create new hobby
      await _resumeService.hobbiesDao.createHobby(
        HobbiesCompanion.insert(
          id: const Uuid().v4(),
          resumeId: hobby.resumeId,
          name: hobby.name,
          description: hobby.description,
          category: hobby.category,
          orderIndex: hobby.orderIndex,
        ),
      );
    } else {
      // Update existing hobby
      await _resumeService.hobbiesDao.updateHobby(
        HobbiesCompanion(
          id: Value(hobby.id),
          resumeId: Value(hobby.resumeId),
          name: Value(hobby.name),
          description: Value(hobby.description),
          category: Value(hobby.category),
          orderIndex: Value(hobby.orderIndex),
        ),
      );
    }
  }

  // Custom Sections methods
  Future<List<CustomSection>> getCustomSections(String resumeId) async {
    final stream = _resumeService.customSectionsDao.getCustomSectionsByResumeId(resumeId);
    final data = await stream.first;
    
    return data.map((item) => CustomSection(
      id: item.id,
      resumeId: item.resumeId,
      title: item.title,
      content: item.content,
      orderIndex: item.orderIndex,
    )).toList();
  }

  Future<void> saveCustomSection(CustomSection section) async {
    if (section.id.isEmpty) {
      // Create new custom section
      await _resumeService.customSectionsDao.createCustomSection(
        CustomSectionsCompanion.insert(
          id: const Uuid().v4(),
          resumeId: section.resumeId,
          title: section.title,
          content: section.content,
          orderIndex: section.orderIndex,
        ),
      );
    } else {
      // Update existing custom section
      await _resumeService.customSectionsDao.updateCustomSection(
        CustomSectionsCompanion(
          id: Value(section.id),
          resumeId: Value(section.resumeId),
          title: Value(section.title),
          content: Value(section.content),
          orderIndex: Value(section.orderIndex),
        ),
      );
    }
  }
}
*/ 