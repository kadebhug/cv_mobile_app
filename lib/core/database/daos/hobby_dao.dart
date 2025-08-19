import 'package:drift/drift.dart';
import '../database.dart';

/// Data Access Object for Hobby operations
class HobbyDao {
  final ResumeDatabase _database;
  
  HobbyDao(this._database);

  /// Get hobbies by resume ID (ordered by orderIndex)
  Future<List<HobbyData>> getHobbiesByResumeId(String resumeId) => 
      (_database.select(_database.hobby)
        ..where((h) => h.resumeId.equals(resumeId))
        ..orderBy([(h) => OrderingTerm.asc(h.orderIndex)]))
      .get();
  
  /// Insert hobby
  Future<int> insertHobby(HobbyCompanion hobbyCompanion) => 
      _database.into(_database.hobby).insert(hobbyCompanion);
  
  /// Update hobby
  Future<bool> updateHobby(HobbyCompanion hobbyCompanion) => 
      _database.update(_database.hobby).replace(hobbyCompanion);
  
  /// Delete hobby by ID
  Future<int> deleteHobby(String id) => 
      (_database.delete(_database.hobby)..where((h) => h.id.equals(id))).go();
  
  /// Get hobbies by category
  Future<List<HobbyData>> getHobbiesByCategory(String resumeId, String category) =>
      (_database.select(_database.hobby)
        ..where((h) => h.resumeId.equals(resumeId) & h.category.equals(category))
        ..orderBy([(h) => OrderingTerm.asc(h.orderIndex)]))
      .get();
  
  /// Delete hobbies by resume ID
  Future<int> deleteHobbiesByResumeId(String resumeId) => 
      (_database.delete(_database.hobby)..where((h) => h.resumeId.equals(resumeId))).go();
}


