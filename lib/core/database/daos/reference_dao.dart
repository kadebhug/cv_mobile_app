import 'package:drift/drift.dart';
import '../database.dart';

/// Data Access Object for Reference operations
class ReferenceDao {
  final ResumeDatabase _database;
  
  ReferenceDao(this._database);

  /// Get references by resume ID (ordered by orderIndex)
  Future<List<ReferenceData>> getReferencesByResumeId(String resumeId) => 
      (_database.select(_database.reference)
        ..where((r) => r.resumeId.equals(resumeId))
        ..orderBy([(r) => OrderingTerm.asc(r.orderIndex)]))
      .get();
  
  /// Insert reference
  Future<int> insertReference(ReferenceCompanion referenceCompanion) => 
      _database.into(_database.reference).insert(referenceCompanion);
  
  /// Update reference
  Future<bool> updateReference(ReferenceCompanion referenceCompanion) => 
      _database.update(_database.reference).replace(referenceCompanion);
  
  /// Delete reference by ID
  Future<int> deleteReference(String id) => 
      (_database.delete(_database.reference)..where((r) => r.id.equals(id))).go();
  
  /// Delete references by resume ID
  Future<int> deleteReferencesByResumeId(String resumeId) => 
      (_database.delete(_database.reference)..where((r) => r.resumeId.equals(resumeId))).go();
}


