import 'package:drift/drift.dart';
import 'database.dart';
import 'daos/daos_exports.dart';

class DatabaseService {
  static DatabaseService? _instance;
  static ResumeDatabase? _database;

  DatabaseService._();

  static DatabaseService get instance {
    _instance ??= DatabaseService._();
    return _instance!;
  }

  static ResumeDatabase get database {
    _database ??= ResumeDatabase();
    return _database!;
  }

  // DAO getters for easy access
  ResumeDao get resumeDao => ResumeDao(database);
  PersonalInfoDao get personalInfoDao => PersonalInfoDao(database);
  ExperienceDao get experienceDao => ExperienceDao(database);
  EducationDao get educationDao => EducationDao(database);
  SkillDao get skillDao => SkillDao(database);
  ProjectDao get projectDao => ProjectDao(database);
  CertificationDao get certificationDao => CertificationDao(database);
  LanguageDao get languageDao => LanguageDao(database);
  HobbyDao get hobbyDao => HobbyDao(database);
  CustomSectionDao get customSectionDao => CustomSectionDao(database);
  ReferenceDao get referenceDao => ReferenceDao(database);
  CourseDao get courseDao => CourseDao(database);
  WebsiteSocialDao get websiteSocialDao => WebsiteSocialDao(database);

  // Common database operations
  Future<void> close() async {
    await database.close();
    _database = null;
  }

  Future<void> deleteDatabase() async {
    await database.close();
    await database.executor.close();
    _database = null;
  }

  // Transaction support
  Future<T> transaction<T>(Future<T> Function() action) {
    return database.transaction(action);
  }

  // Batch operations
  Future<void> batch(List<Future<void> Function()> operations) async {
    await database.transaction(() async {
      for (final operation in operations) {
        await operation();
      }
    });
  }

  // Database health check
  Future<bool> isHealthy() async {
    try {
      await database.select(database.resume).get();
      return true;
    } catch (e) {
      return false;
    }
  }

  // Get database statistics
  Future<Map<String, int>> getDatabaseStats() async {
    final resumeCount = await resumeDao.getAllResumes().then((resumes) => resumes.length);
    final experienceCount = await database.select(database.experience).get().then((experiences) => experiences.length);
    final educationCount = await database.select(database.education).get().then((educations) => educations.length);
    final skillCount = await database.select(database.skill).get().then((skills) => skills.length);
    final projectCount = await database.select(database.project).get().then((projects) => projects.length);
    final certificationCount = await database.select(database.certification).get().then((certifications) => certifications.length);
    final languageCount = await database.select(database.language).get().then((languages) => languages.length);
    final hobbyCount = await database.select(database.hobby).get().then((hobbies) => hobbies.length);
    final customSectionCount = await database.select(database.customSection).get().then((sections) => sections.length);
    final referenceCount = await database.select(database.reference).get().then((references) => references.length);
    final courseCount = await database.select(database.course).get().then((courses) => courses.length);
    final websiteSocialCount = await database.select(database.websiteSocial).get().then((websites) => websites.length);

    return {
      'resumes': resumeCount,
      'experiences': experienceCount,
      'educations': educationCount,
      'skills': skillCount,
      'projects': projectCount,
      'certifications': certificationCount,
      'languages': languageCount,
      'hobbies': hobbyCount,
      'customSections': customSectionCount,
      'references': referenceCount,
      'courses': courseCount,
      'websiteSocials': websiteSocialCount,
    };
  }
}
