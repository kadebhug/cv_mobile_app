import 'package:drift/drift.dart';
import '../database.dart';

/// Data Access Object for Resume operations
class ResumeDao {
  final ResumeDatabase _database;
  
  ResumeDao(this._database);

  /// Get all resumes
  Future<List<ResumeData>> getAllResumes() => _database.select(_database.resume).get();
  
  /// Get resume by ID
  Future<ResumeData?> getResumeById(String id) => 
      (_database.select(_database.resume)..where((r) => r.id.equals(id))).getSingleOrNull();
  
  /// Get the currently active resume
  Future<ResumeData?> getActiveResume() => 
      (_database.select(_database.resume)..where((r) => r.isActive.equals(true))).getSingleOrNull();
  
  /// Insert a new resume
  Future<int> insertResume(ResumeCompanion resumeCompanion) => 
      _database.into(_database.resume).insert(resumeCompanion);
  
  /// Update an existing resume
  Future<bool> updateResume(ResumeCompanion resumeCompanion) => 
      _database.update(_database.resume).replace(resumeCompanion);
  
  /// Delete a resume by ID
  Future<int> deleteResume(String id) => 
      (_database.delete(_database.resume)..where((r) => r.id.equals(id))).go();
  
  /// Set a resume as active (deactivates all others)
  Future<void> setActiveResume(String id) async {
    // First, deactivate all resumes
    await (_database.update(_database.resume)..where((r) => r.isActive.equals(true)))
        .write(const ResumeCompanion(isActive: Value(false)));
    
    // Then activate the selected resume
    await (_database.update(_database.resume)..where((r) => r.id.equals(id)))
        .write(const ResumeCompanion(isActive: Value(true)));
  }
}
