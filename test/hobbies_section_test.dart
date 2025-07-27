import 'package:flutter_test/flutter_test.dart';
import 'package:cv_app/shared/models/resume_models.dart';

void main() {
  group('Hobby Model Tests', () {
    test('should create hobby with correct properties', () {
      final hobby = Hobby(
        id: 'test-id',
        resumeId: 'resume-1',
        name: 'Photography',
        description: 'Love taking photos',
        category: 'Arts & Creative',
        orderIndex: 0,
      );

      expect(hobby.id, 'test-id');
      expect(hobby.resumeId, 'resume-1');
      expect(hobby.name, 'Photography');
      expect(hobby.description, 'Love taking photos');
      expect(hobby.category, 'Arts & Creative');
      expect(hobby.orderIndex, 0);
    });

    test('should create hobby from map', () {
      final map = {
        'id': 'test-id',
        'resumeId': 'resume-1',
        'name': 'Photography',
        'description': 'Love taking photos',
        'category': 'Arts & Creative',
        'orderIndex': 0,
      };

      final hobby = Hobby.fromMap(map);

      expect(hobby.id, 'test-id');
      expect(hobby.resumeId, 'resume-1');
      expect(hobby.name, 'Photography');
      expect(hobby.description, 'Love taking photos');
      expect(hobby.category, 'Arts & Creative');
      expect(hobby.orderIndex, 0);
    });

    test('should convert hobby to map', () {
      final hobby = Hobby(
        id: 'test-id',
        resumeId: 'resume-1',
        name: 'Photography',
        description: 'Love taking photos',
        category: 'Arts & Creative',
        orderIndex: 0,
      );

      final map = hobby.toMap();

      expect(map['id'], 'test-id');
      expect(map['resumeId'], 'resume-1');
      expect(map['name'], 'Photography');
      expect(map['description'], 'Love taking photos');
      expect(map['category'], 'Arts & Creative');
      expect(map['orderIndex'], 0);
    });

    test('should copy hobby with new values', () {
      final originalHobby = Hobby(
        id: 'test-id',
        resumeId: 'resume-1',
        name: 'Photography',
        description: 'Love taking photos',
        category: 'Arts & Creative',
        orderIndex: 0,
      );

      final updatedHobby = originalHobby.copyWith(
        name: 'Cooking',
        description: 'Love cooking',
        category: 'Cooking & Food',
      );

      expect(updatedHobby.id, 'test-id');
      expect(updatedHobby.resumeId, 'resume-1');
      expect(updatedHobby.name, 'Cooking');
      expect(updatedHobby.description, 'Love cooking');
      expect(updatedHobby.category, 'Cooking & Food');
      expect(updatedHobby.orderIndex, 0);
    });

    test('should handle default values in fromMap', () {
      final map = {
        'id': 'test-id',
        'resumeId': 'resume-1',
        'name': 'Photography',
      };

      final hobby = Hobby.fromMap(map);

      expect(hobby.id, 'test-id');
      expect(hobby.resumeId, 'resume-1');
      expect(hobby.name, 'Photography');
      expect(hobby.description, '');
      expect(hobby.category, 'Other');
      expect(hobby.orderIndex, 0);
    });
  });
} 