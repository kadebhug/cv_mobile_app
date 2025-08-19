import 'package:drift/drift.dart';
import '../database.dart';

/// Data Access Object for PersonalInfo operations
class PersonalInfoDao {
  final ResumeDatabase _database;
  
  PersonalInfoDao(this._database);

  /// Get personal info by resume ID
  Future<PersonalInfoData?> getPersonalInfoByResumeId(String resumeId) => 
      (_database.select(_database.personalInfo)..where((p) => p.resumeId.equals(resumeId))).getSingleOrNull();
  
  /// Insert personal info
  Future<int> insertPersonalInfo(PersonalInfoCompanion personalInfoCompanion) => 
      _database.into(_database.personalInfo).insert(personalInfoCompanion);
  
  /// Update personal info
  Future<bool> updatePersonalInfo(PersonalInfoCompanion personalInfoCompanion) => 
      _database.update(_database.personalInfo).replace(personalInfoCompanion);
  
  /// Delete personal info by ID
  Future<int> deletePersonalInfo(String id) => 
      (_database.delete(_database.personalInfo)..where((p) => p.id.equals(id))).go();
  
  /// Delete personal info by resume ID
  Future<int> deletePersonalInfoByResumeId(String resumeId) => 
      (_database.delete(_database.personalInfo)..where((p) => p.resumeId.equals(resumeId))).go();
}
