import 'package:drift/drift.dart';
import '../database.dart';

/// Data Access Object for Education operations
class EducationDao {
  final ResumeDatabase _database;
  
  EducationDao(this._database);

  /// Get education by resume ID (ordered by orderIndex)
  Future<List<EducationData>> getEducationByResumeId(String resumeId) => 
      (_database.select(_database.education)
        ..where((e) => e.resumeId.equals(resumeId))
        ..orderBy([(e) => OrderingTerm.asc(e.orderIndex)]))
      .get();
  
  /// Insert education
  Future<int> insertEducation(EducationCompanion educationCompanion) => 
      _database.into(_database.education).insert(educationCompanion);
  
  /// Update education
  Future<bool> updateEducation(EducationCompanion educationCompanion) => 
      _database.update(_database.education).replace(educationCompanion);
  
  /// Delete education by ID
  Future<int> deleteEducation(String id) => 
      (_database.delete(_database.education)..where((e) => e.id.equals(id))).go();
  
  /// Get current education (where isCurrent is true)
  Future<List<EducationData>> getCurrentEducation(String resumeId) =>
      (_database.select(_database.education)
        ..where((e) => e.resumeId.equals(resumeId) & e.isCurrent.equals(true))
        ..orderBy([(e) => OrderingTerm.asc(e.orderIndex)]))
      .get();
  
  /// Delete education by resume ID
  Future<int> deleteEducationByResumeId(String resumeId) => 
      (_database.delete(_database.education)..where((e) => e.resumeId.equals(resumeId))).go();
}


