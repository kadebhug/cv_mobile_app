import 'package:drift/drift.dart';
import '../database.dart';

/// Data Access Object for Certification operations
class CertificationDao {
  final ResumeDatabase _database;
  
  CertificationDao(this._database);

  /// Get certifications by resume ID (ordered by orderIndex)
  Future<List<CertificationData>> getCertificationsByResumeId(String resumeId) => 
      (_database.select(_database.certification)
        ..where((c) => c.resumeId.equals(resumeId))
        ..orderBy([(c) => OrderingTerm.asc(c.orderIndex)]))
      .get();
  
  /// Insert certification
  Future<int> insertCertification(CertificationCompanion certificationCompanion) => 
      _database.into(_database.certification).insert(certificationCompanion);
  
  /// Update certification
  Future<bool> updateCertification(CertificationCompanion certificationCompanion) => 
      _database.update(_database.certification).replace(certificationCompanion);
  
  /// Delete certification by ID
  Future<int> deleteCertification(String id) => 
      (_database.delete(_database.certification)..where((c) => c.id.equals(id))).go();
  
  /// Get certifications by issuing organization
  Future<List<CertificationData>> getCertificationsByOrganization(String resumeId, String organization) =>
      (_database.select(_database.certification)
        ..where((c) => c.resumeId.equals(resumeId) & c.issuingOrganization.equals(organization))
        ..orderBy([(c) => OrderingTerm.asc(c.orderIndex)]))
      .get();
  
  /// Delete certifications by resume ID
  Future<int> deleteCertificationsByResumeId(String resumeId) => 
      (_database.delete(_database.certification)..where((c) => c.resumeId.equals(resumeId))).go();
}


