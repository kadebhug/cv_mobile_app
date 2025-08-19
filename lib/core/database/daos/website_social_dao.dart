import 'package:drift/drift.dart';
import '../database.dart';

/// Data Access Object for WebsiteSocial operations
class WebsiteSocialDao {
  final ResumeDatabase _database;
  
  WebsiteSocialDao(this._database);

  /// Get website socials by resume ID (ordered by orderIndex)
  Future<List<WebsiteSocialData>> getWebsiteSocialsByResumeId(String resumeId) => 
      (_database.select(_database.websiteSocial)
        ..where((w) => w.resumeId.equals(resumeId))
        ..orderBy([(w) => OrderingTerm.asc(w.orderIndex)]))
      .get();
  
  /// Insert website social
  Future<int> insertWebsiteSocial(WebsiteSocialCompanion websiteSocialCompanion) => 
      _database.into(_database.websiteSocial).insert(websiteSocialCompanion);
  
  /// Update website social
  Future<bool> updateWebsiteSocial(WebsiteSocialCompanion websiteSocialCompanion) => 
      _database.update(_database.websiteSocial).replace(websiteSocialCompanion);
  
  /// Delete website social by ID
  Future<int> deleteWebsiteSocial(String id) => 
      (_database.delete(_database.websiteSocial)..where((w) => w.id.equals(id))).go();
  
  /// Get website socials by label
  Future<List<WebsiteSocialData>> getWebsiteSocialsByLabel(String resumeId, String label) =>
      (_database.select(_database.websiteSocial)
        ..where((w) => w.resumeId.equals(resumeId) & w.label.equals(label))
        ..orderBy([(w) => OrderingTerm.asc(w.orderIndex)]))
      .get();
  
  /// Delete website socials by resume ID
  Future<int> deleteWebsiteSocialsByResumeId(String resumeId) => 
      (_database.delete(_database.websiteSocial)..where((w) => w.resumeId.equals(resumeId))).go();
}


