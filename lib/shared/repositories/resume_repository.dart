import '../models/models_exports.dart' as models;

/// Abstract repository interface for resume operations
abstract class ResumeRepository {
  /// Get all resumes with basic information
  Future<List<models.Resume>> getAllResumes();
  
  /// Get a complete resume with all sections by ID
  Future<models.CompleteResume?> getCompleteResume(String id);
  
  /// Save a complete resume (create or update)
  Future<String> saveResume(models.CompleteResume resume);
  
  /// Create a new resume with basic information
  Future<String> createResume(models.Resume resume);
  
  /// Update an existing resume
  Future<void> updateResume(models.Resume resume);
  
  /// Delete a resume and all associated data
  Future<void> deleteResume(String id);
  
  /// Duplicate an existing resume with a new ID
  Future<models.CompleteResume> duplicateResume(String id);
  
  /// Get resume by ID (basic information only)
  Future<models.Resume?> getResumeById(String id);
  
  /// Set a resume as active (deactivates all others)
  Future<void> setActiveResume(String id);
  
  /// Get the currently active resume
  Future<models.Resume?> getActiveResume();
  
  /// Search resumes by title or content
  Future<List<models.Resume>> searchResumes(String query);
  
  /// Get resumes with completion percentage
  Future<List<Map<String, dynamic>>> getResumesWithCompletion();
}