import 'package:drift/drift.dart';
import '../database.dart';

/// Data Access Object for Experience operations
class ExperienceDao {
  final ResumeDatabase _database;
  
  ExperienceDao(this._database);

  /// Get experiences by resume ID (ordered by orderIndex)
  Future<List<ExperienceData>> getExperiencesByResumeId(String resumeId) => 
      (_database.select(_database.experience)
        ..where((e) => e.resumeId.equals(resumeId))
        ..orderBy([(e) => OrderingTerm.asc(e.orderIndex)]))
      .get();
  
  /// Insert experience
  Future<int> insertExperience(ExperienceCompanion experienceCompanion) => 
      _database.into(_database.experience).insert(experienceCompanion);
  
  /// Update experience
  Future<bool> updateExperience(ExperienceCompanion experienceCompanion) => 
      _database.update(_database.experience).replace(experienceCompanion);
  
  /// Delete experience by ID
  Future<int> deleteExperience(String id) => 
      (_database.delete(_database.experience)..where((e) => e.id.equals(id))).go();
  
  /// Get current experiences (where isCurrent is true)
  Future<List<ExperienceData>> getCurrentExperiences(String resumeId) =>
      (_database.select(_database.experience)
        ..where((e) => e.resumeId.equals(resumeId) & e.isCurrent.equals(true))
        ..orderBy([(e) => OrderingTerm.asc(e.orderIndex)]))
      .get();
  
  /// Delete experiences by resume ID
  Future<int> deleteExperiencesByResumeId(String resumeId) => 
      (_database.delete(_database.experience)..where((e) => e.resumeId.equals(resumeId))).go();
}
