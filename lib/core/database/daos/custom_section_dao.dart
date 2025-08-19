import 'package:drift/drift.dart';
import '../database.dart';

/// Data Access Object for CustomSection operations
class CustomSectionDao {
  final ResumeDatabase _database;
  
  CustomSectionDao(this._database);

  /// Get custom sections by resume ID (ordered by orderIndex)
  Future<List<CustomSectionData>> getCustomSectionsByResumeId(String resumeId) => 
      (_database.select(_database.customSection)
        ..where((c) => c.resumeId.equals(resumeId))
        ..orderBy([(c) => OrderingTerm.asc(c.orderIndex)]))
      .get();
  
  /// Insert custom section
  Future<int> insertCustomSection(CustomSectionCompanion customSectionCompanion) => 
      _database.into(_database.customSection).insert(customSectionCompanion);
  
  /// Update custom section
  Future<bool> updateCustomSection(CustomSectionCompanion customSectionCompanion) => 
      _database.update(_database.customSection).replace(customSectionCompanion);
  
  /// Delete custom section by ID
  Future<int> deleteCustomSection(String id) => 
      (_database.delete(_database.customSection)..where((c) => c.id.equals(id))).go();
  
  /// Delete custom sections by resume ID
  Future<int> deleteCustomSectionsByResumeId(String resumeId) => 
      (_database.delete(_database.customSection)..where((c) => c.resumeId.equals(resumeId))).go();
}


