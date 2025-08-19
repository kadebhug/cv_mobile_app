import 'package:drift/drift.dart';
import '../database.dart';

/// Data Access Object for Project operations
class ProjectDao {
  final ResumeDatabase _database;
  
  ProjectDao(this._database);

  /// Get projects by resume ID (ordered by orderIndex)
  Future<List<ProjectData>> getProjectsByResumeId(String resumeId) => 
      (_database.select(_database.project)
        ..where((p) => p.resumeId.equals(resumeId))
        ..orderBy([(p) => OrderingTerm.asc(p.orderIndex)]))
      .get();
  
  /// Insert project
  Future<int> insertProject(ProjectCompanion projectCompanion) => 
      _database.into(_database.project).insert(projectCompanion);
  
  /// Update project
  Future<bool> updateProject(ProjectCompanion projectCompanion) => 
      _database.update(_database.project).replace(projectCompanion);
  
  /// Delete project by ID
  Future<int> deleteProject(String id) => 
      (_database.delete(_database.project)..where((p) => p.id.equals(id))).go();
  
  /// Get current projects (where isCurrent is true)
  Future<List<ProjectData>> getCurrentProjects(String resumeId) =>
      (_database.select(_database.project)
        ..where((p) => p.resumeId.equals(resumeId) & p.isCurrent.equals(true))
        ..orderBy([(p) => OrderingTerm.asc(p.orderIndex)]))
      .get();
  
  /// Delete projects by resume ID
  Future<int> deleteProjectsByResumeId(String resumeId) => 
      (_database.delete(_database.project)..where((p) => p.resumeId.equals(resumeId))).go();
}


