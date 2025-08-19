import 'package:drift/drift.dart';
import '../database.dart';

/// Data Access Object for Skill operations
class SkillDao {
  final ResumeDatabase _database;
  
  SkillDao(this._database);

  /// Get skills by resume ID (ordered by orderIndex)
  Future<List<SkillData>> getSkillsByResumeId(String resumeId) => 
      (_database.select(_database.skill)
        ..where((s) => s.resumeId.equals(resumeId))
        ..orderBy([(s) => OrderingTerm.asc(s.orderIndex)]))
      .get();
  
  /// Get skills by category
  Future<List<SkillData>> getSkillsByCategory(String resumeId, String category) => 
      (_database.select(_database.skill)
        ..where((s) => s.resumeId.equals(resumeId) & s.category.equals(category))
        ..orderBy([(s) => OrderingTerm.asc(s.orderIndex)]))
      .get();
  
  /// Insert skill
  Future<int> insertSkill(SkillCompanion skillCompanion) => 
      _database.into(_database.skill).insert(skillCompanion);
  
  /// Update skill
  Future<bool> updateSkill(SkillCompanion skillCompanion) => 
      _database.update(_database.skill).replace(skillCompanion);
  
  /// Delete skill by ID
  Future<int> deleteSkill(String id) => 
      (_database.delete(_database.skill)..where((s) => s.id.equals(id))).go();
  
  /// Get all skill categories for a resume
  Future<List<String>> getSkillCategories(String resumeId) =>
      (_database.select(_database.skill)
        ..where((s) => s.resumeId.equals(resumeId))
        ..orderBy([(s) => OrderingTerm.asc(s.category)]))
      .get()
      .then((skills) => skills.map((s) => s.category).toSet().toList());
  
  /// Delete skills by resume ID
  Future<int> deleteSkillsByResumeId(String resumeId) => 
      (_database.delete(_database.skill)..where((s) => s.resumeId.equals(resumeId))).go();
}


