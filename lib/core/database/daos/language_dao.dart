import 'package:drift/drift.dart';
import '../database.dart';

/// Data Access Object for Language operations
class LanguageDao {
  final ResumeDatabase _database;
  
  LanguageDao(this._database);

  /// Get languages by resume ID (ordered by orderIndex)
  Future<List<LanguageData>> getLanguagesByResumeId(String resumeId) => 
      (_database.select(_database.language)
        ..where((l) => l.resumeId.equals(resumeId))
        ..orderBy([(l) => OrderingTerm.asc(l.orderIndex)]))
      .get();
  
  /// Insert language
  Future<int> insertLanguage(LanguageCompanion languageCompanion) => 
      _database.into(_database.language).insert(languageCompanion);
  
  /// Update language
  Future<bool> updateLanguage(LanguageCompanion languageCompanion) => 
      _database.update(_database.language).replace(languageCompanion);
  
  /// Delete language by ID
  Future<int> deleteLanguage(String id) => 
      (_database.delete(_database.language)..where((l) => l.id.equals(id))).go();
  
  /// Get languages by proficiency level
  Future<List<LanguageData>> getLanguagesByProficiency(String resumeId, String proficiency) =>
      (_database.select(_database.language)
        ..where((l) => l.resumeId.equals(resumeId) & l.proficiency.equals(proficiency))
        ..orderBy([(l) => OrderingTerm.asc(l.orderIndex)]))
      .get();
  
  /// Delete languages by resume ID
  Future<int> deleteLanguagesByResumeId(String resumeId) => 
      (_database.delete(_database.language)..where((l) => l.resumeId.equals(resumeId))).go();
}


