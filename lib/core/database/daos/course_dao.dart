import 'package:drift/drift.dart';
import '../database.dart';

/// Data Access Object for Course operations
class CourseDao {
  final ResumeDatabase _database;
  
  CourseDao(this._database);

  /// Get courses by resume ID (ordered by orderIndex)
  Future<List<CourseData>> getCoursesByResumeId(String resumeId) => 
      (_database.select(_database.course)
        ..where((c) => c.resumeId.equals(resumeId))
        ..orderBy([(c) => OrderingTerm.asc(c.orderIndex)]))
      .get();
  
  /// Insert course
  Future<int> insertCourse(CourseCompanion courseCompanion) => 
      _database.into(_database.course).insert(courseCompanion);
  
  /// Update course
  Future<bool> updateCourse(CourseCompanion courseCompanion) => 
      _database.update(_database.course).replace(courseCompanion);
  
  /// Delete course by ID
  Future<int> deleteCourse(String id) => 
      (_database.delete(_database.course)..where((c) => c.id.equals(id))).go();
  
  /// Get courses by institution
  Future<List<CourseData>> getCoursesByInstitution(String resumeId, String institution) =>
      (_database.select(_database.course)
        ..where((c) => c.resumeId.equals(resumeId) & c.institution.equals(institution))
        ..orderBy([(c) => OrderingTerm.asc(c.orderIndex)]))
      .get();
  
  /// Delete courses by resume ID
  Future<int> deleteCoursesByResumeId(String resumeId) => 
      (_database.delete(_database.course)..where((c) => c.resumeId.equals(resumeId))).go();
}


