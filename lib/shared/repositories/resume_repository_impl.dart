import 'dart:async';
import 'package:uuid/uuid.dart';
import '../../core/database/database.dart' as db;
import '../../core/database/daos/daos_exports.dart';
import '../models/models_exports.dart' as models;
import '../exceptions/app_exceptions.dart';
import '../utils/model_converters.dart';
import 'resume_repository.dart';

/// Implementation of ResumeRepository using Drift database
class ResumeRepositoryImpl implements ResumeRepository {
  final db.ResumeDatabase _database;
  final Uuid _uuid = const Uuid();
  
  // DAOs - made public for testing
  late final ResumeDao resumeDao;
  late final PersonalInfoDao personalInfoDao;
  late final ExperienceDao experienceDao;
  late final EducationDao educationDao;
  late final SkillDao skillDao;
  late final ProjectDao projectDao;
  late final CertificationDao certificationDao;
  late final LanguageDao languageDao;
  late final HobbyDao hobbyDao;
  late final ReferenceDao referenceDao;
  late final CourseDao courseDao;
  late final WebsiteSocialDao websiteSocialDao;
  late final CustomSectionDao customSectionDao;

  ResumeRepositoryImpl(this._database) {
    resumeDao = ResumeDao(_database);
    personalInfoDao = PersonalInfoDao(_database);
    experienceDao = ExperienceDao(_database);
    educationDao = EducationDao(_database);
    skillDao = SkillDao(_database);
    projectDao = ProjectDao(_database);
    certificationDao = CertificationDao(_database);
    languageDao = LanguageDao(_database);
    hobbyDao = HobbyDao(_database);
    referenceDao = ReferenceDao(_database);
    courseDao = CourseDao(_database);
    websiteSocialDao = WebsiteSocialDao(_database);
    customSectionDao = CustomSectionDao(_database);
  }

  @override
  Future<List<models.Resume>> getAllResumes() async {
    try {
      final resumeDataList = await resumeDao.getAllResumes();
      return resumeDataList.map(ModelConverters.resumeFromData).toList();
    } catch (e) {
      throw DatabaseException(
        'Failed to retrieve resumes',
        originalError: e,
      );
    }
  }

  @override
  Future<models.CompleteResume?> getCompleteResume(String id) async {
    try {
      // Get the resume first
      final resumeData = await resumeDao.getResumeById(id);
      if (resumeData == null) {
        return null;
      }

      final resume = ModelConverters.resumeFromData(resumeData);

      // Get all sections in parallel for better performance
      final results = await Future.wait([
        personalInfoDao.getPersonalInfoByResumeId(id),
        experienceDao.getExperiencesByResumeId(id),
        educationDao.getEducationByResumeId(id),
        skillDao.getSkillsByResumeId(id),
        projectDao.getProjectsByResumeId(id),
        certificationDao.getCertificationsByResumeId(id),
        languageDao.getLanguagesByResumeId(id),
        hobbyDao.getHobbiesByResumeId(id),
        referenceDao.getReferencesByResumeId(id),
        courseDao.getCoursesByResumeId(id),
        websiteSocialDao.getWebsiteSocialsByResumeId(id),
        customSectionDao.getCustomSectionsByResumeId(id),
      ]);

      // Convert data to models
      final personalInfo = results[0] != null 
          ? ModelConverters.personalInfoFromData(results[0] as db.PersonalInfoData)
          : null;
      
      final experiences = (results[1] as List<db.ExperienceData>)
          .map(ModelConverters.experienceFromData).toList();
      
      final education = (results[2] as List<db.EducationData>)
          .map(ModelConverters.educationFromData).toList();
      
      final skills = (results[3] as List<db.SkillData>)
          .map(ModelConverters.skillFromData).toList();
      
      final projects = (results[4] as List<db.ProjectData>)
          .map(ModelConverters.projectFromData).toList();
      
      final certifications = (results[5] as List<db.CertificationData>)
          .map(ModelConverters.certificationFromData).toList();
      
      final languages = (results[6] as List<db.LanguageData>)
          .map(ModelConverters.languageFromData).toList();
      
      final hobbies = (results[7] as List<db.HobbyData>)
          .map(ModelConverters.hobbyFromData).toList();
      
      final references = (results[8] as List<db.ReferenceData>)
          .map(ModelConverters.referenceFromData).toList();
      
      final courses = (results[9] as List<db.CourseData>)
          .map(ModelConverters.courseFromData).toList();
      
      final websitesSocials = (results[10] as List<db.WebsiteSocialData>)
          .map(ModelConverters.websiteSocialFromData).toList();
      
      final customSections = (results[11] as List<db.CustomSectionData>)
          .map(ModelConverters.customSectionFromData).toList();

      return models.CompleteResume(
        resume: resume,
        personalInfo: personalInfo,
        experiences: experiences,
        education: education,
        skills: skills,
        projects: projects,
        certifications: certifications,
        languages: languages,
        hobbies: hobbies,
        references: references,
        courses: courses,
        websitesSocials: websitesSocials,
        customSections: customSections,
      );
    } catch (e) {
      throw DatabaseException(
        'Failed to retrieve complete resume with ID: $id',
        originalError: e,
      );
    }
  }

  @override
  Future<String> saveResume(models.CompleteResume completeResume) async {
    try {
      return await _database.transaction(() async {
        // Check if resume exists
        final existingResume = await resumeDao.getResumeById(completeResume.resume.id);
        
        if (existingResume == null) {
          // Create new resume
          await _createCompleteResume(completeResume);
        } else {
          // Update existing resume
          await _updateCompleteResume(completeResume);
        }
        
        return completeResume.resume.id;
      });
    } catch (e) {
      throw DatabaseException(
        'Failed to save resume',
        originalError: e,
      );
    }
  }

  @override
  Future<String> createResume(models.Resume resume) async {
    try {
      final resumeCompanion = ModelConverters.resumeToCompanion(resume);
      await resumeDao.insertResume(resumeCompanion);
      return resume.id;
    } catch (e) {
      throw DatabaseException(
        'Failed to create resume',
        originalError: e,
      );
    }
  }

  @override
  Future<void> updateResume(models.Resume resume) async {
    try {
      final resumeCompanion = ModelConverters.resumeToCompanion(resume);
      final updated = await resumeDao.updateResume(resumeCompanion);
      if (!updated) {
        throw NotFoundException('Resume with ID ${resume.id} not found');
      }
    } catch (e) {
      if (e is NotFoundException) rethrow;
      throw DatabaseException(
        'Failed to update resume',
        originalError: e,
      );
    }
  }

  @override
  Future<void> deleteResume(String id) async {
    try {
      await _database.transaction(() async {
        // Delete all related data (cascade delete should handle this, but being explicit)
        await Future.wait([
          personalInfoDao.deletePersonalInfoByResumeId(id),
          experienceDao.deleteExperiencesByResumeId(id),
          educationDao.deleteEducationByResumeId(id),
          skillDao.deleteSkillsByResumeId(id),
          projectDao.deleteProjectsByResumeId(id),
          certificationDao.deleteCertificationsByResumeId(id),
          languageDao.deleteLanguagesByResumeId(id),
          hobbyDao.deleteHobbiesByResumeId(id),
          referenceDao.deleteReferencesByResumeId(id),
          courseDao.deleteCoursesByResumeId(id),
          websiteSocialDao.deleteWebsiteSocialsByResumeId(id),
          customSectionDao.deleteCustomSectionsByResumeId(id),
        ]);
        
        // Finally delete the resume
        final deletedCount = await resumeDao.deleteResume(id);
        if (deletedCount == 0) {
          throw NotFoundException('Resume with ID $id not found');
        }
      });
    } catch (e) {
      if (e is NotFoundException) rethrow;
      throw DatabaseException(
        'Failed to delete resume',
        originalError: e,
      );
    }
  }

  @override
  Future<models.CompleteResume> duplicateResume(String id) async {
    try {
      return await _database.transaction(() async {
        // Get the original complete resume
        final originalResume = await getCompleteResume(id);
        if (originalResume == null) {
          throw NotFoundException('Resume with ID $id not found');
        }

        // Generate new IDs for the duplicated resume
        final newResumeId = _uuid.v4();
        final now = DateTime.now();

        // Create new resume with updated metadata
        final newResume = originalResume.resume.copyWith(
          id: newResumeId,
          title: '${originalResume.resume.title} (Copy)',
          createdAt: now,
          updatedAt: now,
          isActive: false, // Duplicated resume should not be active
        );

        // Create new personal info with new IDs
        models.PersonalInfo? newPersonalInfo;
        if (originalResume.personalInfo != null) {
          newPersonalInfo = originalResume.personalInfo!.copyWith(
            id: _uuid.v4(),
            resumeId: newResumeId,
          );
        }

        // Create new sections with new IDs
        final newExperiences = originalResume.experiences.map((exp) => 
          exp.copyWith(id: _uuid.v4(), resumeId: newResumeId)).toList();
        
        final newEducation = originalResume.education.map((edu) => 
          edu.copyWith(id: _uuid.v4(), resumeId: newResumeId)).toList();
        
        final newSkills = originalResume.skills.map((skill) => 
          skill.copyWith(id: _uuid.v4(), resumeId: newResumeId)).toList();
        
        final newProjects = originalResume.projects.map((project) => 
          project.copyWith(id: _uuid.v4(), resumeId: newResumeId)).toList();
        
        final newCertifications = originalResume.certifications.map((cert) => 
          cert.copyWith(id: _uuid.v4(), resumeId: newResumeId)).toList();
        
        final newLanguages = originalResume.languages.map((lang) => 
          lang.copyWith(id: _uuid.v4(), resumeId: newResumeId)).toList();
        
        final newHobbies = originalResume.hobbies.map((hobby) => 
          hobby.copyWith(id: _uuid.v4(), resumeId: newResumeId)).toList();
        
        final newReferences = originalResume.references.map((ref) => 
          ref.copyWith(id: _uuid.v4(), resumeId: newResumeId)).toList();
        
        final newCourses = originalResume.courses.map((course) => 
          course.copyWith(id: _uuid.v4(), resumeId: newResumeId)).toList();
        
        final newWebsitesSocials = originalResume.websitesSocials.map((ws) => 
          ws.copyWith(id: _uuid.v4(), resumeId: newResumeId)).toList();
        
        final newCustomSections = originalResume.customSections.map((cs) => 
          cs.copyWith(id: _uuid.v4(), resumeId: newResumeId)).toList();

        // Create the new complete resume
        final newCompleteResume = models.CompleteResume(
          resume: newResume,
          personalInfo: newPersonalInfo,
          experiences: newExperiences,
          education: newEducation,
          skills: newSkills,
          projects: newProjects,
          certifications: newCertifications,
          languages: newLanguages,
          hobbies: newHobbies,
          references: newReferences,
          courses: newCourses,
          websitesSocials: newWebsitesSocials,
          customSections: newCustomSections,
        );

        // Save the duplicated resume
        await _createCompleteResume(newCompleteResume);
        
        return newCompleteResume;
      });
    } catch (e) {
      if (e is NotFoundException) rethrow;
      throw DatabaseException(
        'Failed to duplicate resume',
        originalError: e,
      );
    }
  }

  @override
  Future<models.Resume?> getResumeById(String id) async {
    try {
      final resumeData = await resumeDao.getResumeById(id);
      return resumeData != null ? ModelConverters.resumeFromData(resumeData) : null;
    } catch (e) {
      throw DatabaseException(
        'Failed to retrieve resume with ID: $id',
        originalError: e,
      );
    }
  }

  @override
  Future<void> setActiveResume(String id) async {
    try {
      await resumeDao.setActiveResume(id);
    } catch (e) {
      throw DatabaseException(
        'Failed to set active resume',
        originalError: e,
      );
    }
  }

  @override
  Future<models.Resume?> getActiveResume() async {
    try {
      final resumeData = await resumeDao.getActiveResume();
      return resumeData != null ? ModelConverters.resumeFromData(resumeData) : null;
    } catch (e) {
      throw DatabaseException(
        'Failed to retrieve active resume',
        originalError: e,
      );
    }
  }

  @override
  Future<List<models.Resume>> searchResumes(String query) async {
    try {
      // For now, implement a simple search by title
      // This could be enhanced with full-text search later
      final allResumes = await getAllResumes();
      final lowercaseQuery = query.toLowerCase();
      
      return allResumes.where((resume) =>
        resume.title.toLowerCase().contains(lowercaseQuery)
      ).toList();
    } catch (e) {
      throw DatabaseException(
        'Failed to search resumes',
        originalError: e,
      );
    }
  }

  @override
  Future<List<Map<String, dynamic>>> getResumesWithCompletion() async {
    try {
      final resumes = await getAllResumes();
      final List<Map<String, dynamic>> resumesWithCompletion = [];
      
      for (final resume in resumes) {
        final completeResume = await getCompleteResume(resume.id);
        if (completeResume != null) {
          resumesWithCompletion.add({
            'resume': resume,
            'completionPercentage': completeResume.completionPercentage,
            'isComplete': completeResume.isComplete,
          });
        }
      }
      
      return resumesWithCompletion;
    } catch (e) {
      throw DatabaseException(
        'Failed to retrieve resumes with completion data',
        originalError: e,
      );
    }
  }

  /// Private helper method to create a complete resume with all sections
  Future<void> _createCompleteResume(models.CompleteResume completeResume) async {
    // Insert resume
    await resumeDao.insertResume(ModelConverters.resumeToCompanion(completeResume.resume));
    
    // Insert personal info if present
    if (completeResume.personalInfo != null) {
      await personalInfoDao.insertPersonalInfo(
        ModelConverters.personalInfoToCompanion(completeResume.personalInfo!)
      );
    }
    
    // Insert all sections
    await Future.wait([
      ...completeResume.experiences.map((exp) => 
        experienceDao.insertExperience(ModelConverters.experienceToCompanion(exp))),
      ...completeResume.education.map((edu) => 
        educationDao.insertEducation(ModelConverters.educationToCompanion(edu))),
      ...completeResume.skills.map((skill) => 
        skillDao.insertSkill(ModelConverters.skillToCompanion(skill))),
      ...completeResume.projects.map((project) => 
        projectDao.insertProject(ModelConverters.projectToCompanion(project))),
      ...completeResume.certifications.map((cert) => 
        certificationDao.insertCertification(ModelConverters.certificationToCompanion(cert))),
      ...completeResume.languages.map((lang) => 
        languageDao.insertLanguage(ModelConverters.languageToCompanion(lang))),
      ...completeResume.hobbies.map((hobby) => 
        hobbyDao.insertHobby(ModelConverters.hobbyToCompanion(hobby))),
      ...completeResume.references.map((ref) => 
        referenceDao.insertReference(ModelConverters.referenceToCompanion(ref))),
      ...completeResume.courses.map((course) => 
        courseDao.insertCourse(ModelConverters.courseToCompanion(course))),
      ...completeResume.websitesSocials.map((ws) => 
        websiteSocialDao.insertWebsiteSocial(ModelConverters.websiteSocialToCompanion(ws))),
      ...completeResume.customSections.map((cs) => 
        customSectionDao.insertCustomSection(ModelConverters.customSectionToCompanion(cs))),
    ]);
  }

  /// Private helper method to update a complete resume with all sections
  Future<void> _updateCompleteResume(models.CompleteResume completeResume) async {
    // Update resume
    await resumeDao.updateResume(ModelConverters.resumeToCompanion(completeResume.resume));
    
    // For sections, we'll use a simple approach: delete all existing and insert new ones
    // This could be optimized later to only update changed items
    final resumeId = completeResume.resume.id;
    
    // Delete existing sections
    await Future.wait([
      personalInfoDao.deletePersonalInfoByResumeId(resumeId),
      experienceDao.deleteExperiencesByResumeId(resumeId),
      educationDao.deleteEducationByResumeId(resumeId),
      skillDao.deleteSkillsByResumeId(resumeId),
      projectDao.deleteProjectsByResumeId(resumeId),
      certificationDao.deleteCertificationsByResumeId(resumeId),
      languageDao.deleteLanguagesByResumeId(resumeId),
      hobbyDao.deleteHobbiesByResumeId(resumeId),
      referenceDao.deleteReferencesByResumeId(resumeId),
      courseDao.deleteCoursesByResumeId(resumeId),
      websiteSocialDao.deleteWebsiteSocialsByResumeId(resumeId),
      customSectionDao.deleteCustomSectionsByResumeId(resumeId),
    ]);
    
    // Insert updated sections
    if (completeResume.personalInfo != null) {
      await personalInfoDao.insertPersonalInfo(
        ModelConverters.personalInfoToCompanion(completeResume.personalInfo!)
      );
    }
    
    await Future.wait([
      ...completeResume.experiences.map((exp) => 
        experienceDao.insertExperience(ModelConverters.experienceToCompanion(exp))),
      ...completeResume.education.map((edu) => 
        educationDao.insertEducation(ModelConverters.educationToCompanion(edu))),
      ...completeResume.skills.map((skill) => 
        skillDao.insertSkill(ModelConverters.skillToCompanion(skill))),
      ...completeResume.projects.map((project) => 
        projectDao.insertProject(ModelConverters.projectToCompanion(project))),
      ...completeResume.certifications.map((cert) => 
        certificationDao.insertCertification(ModelConverters.certificationToCompanion(cert))),
      ...completeResume.languages.map((lang) => 
        languageDao.insertLanguage(ModelConverters.languageToCompanion(lang))),
      ...completeResume.hobbies.map((hobby) => 
        hobbyDao.insertHobby(ModelConverters.hobbyToCompanion(hobby))),
      ...completeResume.references.map((ref) => 
        referenceDao.insertReference(ModelConverters.referenceToCompanion(ref))),
      ...completeResume.courses.map((course) => 
        courseDao.insertCourse(ModelConverters.courseToCompanion(course))),
      ...completeResume.websitesSocials.map((ws) => 
        websiteSocialDao.insertWebsiteSocial(ModelConverters.websiteSocialToCompanion(ws))),
      ...completeResume.customSections.map((cs) => 
        customSectionDao.insertCustomSection(ModelConverters.customSectionToCompanion(cs))),
    ]);
  }
}