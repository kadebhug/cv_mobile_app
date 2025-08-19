import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:cv_app/shared/services/validation_service.dart';
import 'package:cv_app/shared/models/education.dart';

void main() {
  group('EducationSection Validation', () {
    late ValidationService validationService;

    setUp(() {
      validationService = ValidationService();
    });

    test('validates education with all required fields', () {
      // Arrange
      final education = Education(
        id: 'edu-1',
        resumeId: 'test-id',
        schoolName: 'Test University',
        degree: 'Bachelor of Science',
        fieldOfStudy: 'Computer Science',
        location: 'Test City',
        startDate: DateTime(2018, 9),
        endDate: DateTime(2022, 5),
        isCurrent: false,
        gpa: 3.8,
        honors: 'Magna Cum Laude',
        orderIndex: 0,
      );

      // Act
      final result = validationService.validateEducation(education);

      // Assert
      expect(result.isValid, isTrue);
      expect(result.fieldErrors, isEmpty);
    });

    test('validates education with missing required fields', () {
      // Arrange
      final education = Education(
        id: 'edu-1',
        resumeId: 'test-id',
        schoolName: '', // Invalid - empty
        degree: '', // Invalid - empty
        fieldOfStudy: '', // Invalid - empty
        location: '', // Invalid - empty
        startDate: DateTime(2018, 9),
        endDate: null,
        isCurrent: false,
        gpa: null,
        honors: null,
        orderIndex: 0,
      );

      // Act
      final result = validationService.validateEducation(education);

      // Assert
      expect(result.isValid, isFalse);
      expect(result.hasFieldError('schoolName'), isTrue);
      expect(result.hasFieldError('degree'), isTrue);
      expect(result.hasFieldError('fieldOfStudy'), isTrue);
      expect(result.hasFieldError('location'), isTrue);
      expect(result.hasFieldError('endDate'), isTrue); // Required for non-current education
    });

    test('validates education with invalid GPA', () {
      // Arrange
      final education = Education(
        id: 'edu-1',
        resumeId: 'test-id',
        schoolName: 'Test University',
        degree: 'Bachelor of Science',
        fieldOfStudy: 'Computer Science',
        location: 'Test City',
        startDate: DateTime(2018, 9),
        endDate: DateTime(2022, 5),
        isCurrent: false,
        gpa: 5.0, // Invalid - over 4.0
        honors: null,
        orderIndex: 0,
      );

      // Act
      final result = validationService.validateEducation(education);

      // Assert
      expect(result.isValid, isFalse);
      expect(result.hasFieldError('gpa'), isTrue);
      expect(result.getFieldErrors('gpa'), contains('GPA must be between 0.0 and 4.0'));
    });

    test('validates education with invalid date range', () {
      // Arrange
      final education = Education(
        id: 'edu-1',
        resumeId: 'test-id',
        schoolName: 'Test University',
        degree: 'Bachelor of Science',
        fieldOfStudy: 'Computer Science',
        location: 'Test City',
        startDate: DateTime(2022, 9),
        endDate: DateTime(2020, 5), // Invalid - before start date
        isCurrent: false,
        gpa: 3.8,
        honors: null,
        orderIndex: 0,
      );

      // Act
      final result = validationService.validateEducation(education);

      // Assert
      expect(result.isValid, isFalse);
      expect(result.hasFieldError('endDate'), isTrue);
      expect(result.getFieldErrors('endDate'), contains('End date must be after start date'));
    });

    test('validates current education without end date', () {
      // Arrange
      final education = Education(
        id: 'edu-1',
        resumeId: 'test-id',
        schoolName: 'Test University',
        degree: 'Bachelor of Science',
        fieldOfStudy: 'Computer Science',
        location: 'Test City',
        startDate: DateTime(2020, 9),
        endDate: null,
        isCurrent: true, // Current education doesn't need end date
        gpa: 3.8,
        honors: null,
        orderIndex: 0,
      );

      // Act
      final result = validationService.validateEducation(education);

      // Assert
      expect(result.isValid, isTrue);
      expect(result.fieldErrors, isEmpty);
    });

    test('validates education with future start date', () {
      // Arrange
      final education = Education(
        id: 'edu-1',
        resumeId: 'test-id',
        schoolName: 'Test University',
        degree: 'Bachelor of Science',
        fieldOfStudy: 'Computer Science',
        location: 'Test City',
        startDate: DateTime.now().add(const Duration(days: 30)), // Invalid - future date
        endDate: null,
        isCurrent: true,
        gpa: 3.8,
        honors: null,
        orderIndex: 0,
      );

      // Act
      final result = validationService.validateEducation(education);

      // Assert
      expect(result.isValid, isFalse);
      expect(result.hasFieldError('startDate'), isTrue);
      expect(result.getFieldErrors('startDate'), contains('Start date cannot be in the future'));
    });
  });
}