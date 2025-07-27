import 'package:flutter_test/flutter_test.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'dart:io';

import '../lib/core/database/database.dart' as db;
import '../lib/core/constants/app_constants.dart';

void main() {
  group('Database Migration Tests', () {
    late db.ResumeDatabase database;
    late Directory tempDir;

    setUp(() async {
      // Create a temporary directory for testing
      tempDir = await Directory.systemTemp.createTemp('test_db');
      
      // Create database in temp directory
      final dbFile = File(p.join(tempDir.path, 'test_${AppConstants.databaseName}'));
      
      database = db.ResumeDatabase();
    });

    tearDown(() async {
      await database.close();
      await tempDir.delete(recursive: true);
    });

    test('should create hobbies table after migration', () async {
      // This should trigger the migration from version 1 to 2
      await database.into(database.hobbies).insert(
        db.HobbiesCompanion.insert(
          id: 'test-hobby-id',
          resumeId: 'test-resume-id',
          name: 'Test Hobby',
          description: 'Test Description',
          category: 'Test Category',
          orderIndex: 0,
        ),
      );

      // Verify the hobby was inserted
      final hobbies = await database.select(database.hobbies).get();
      expect(hobbies.length, 1);
      expect(hobbies.first.name, 'Test Hobby');
    });

    test('should handle hobbies table queries without errors', () async {
      // Test that we can query the hobbies table without SQL errors
      final stream = database.select(database.hobbies).watch();
      
      // Add a hobby
      await database.into(database.hobbies).insert(
        db.HobbiesCompanion.insert(
          id: 'test-hobby-id-2',
          resumeId: 'test-resume-id-2',
          name: 'Test Hobby 2',
          description: 'Test Description 2',
          category: 'Test Category 2',
          orderIndex: 0,
        ),
      );

      // Listen to the stream
      final hobbies = await stream.first;
      expect(hobbies.length, 1);
      expect(hobbies.first.name, 'Test Hobby 2');
    });
  });
} 