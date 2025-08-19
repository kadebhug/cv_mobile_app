import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:cv_app/shared/models/models_exports.dart';
import 'package:cv_app/shared/repositories/repositories_exports.dart';
import 'package:cv_app/shared/exceptions/exceptions_exports.dart';

// Mock classes
class MockResumeRepository extends Mock implements ResumeRepository {}

void main() {
  group('ResumeRepository Interface Tests', () {
    late MockResumeRepository mockRepository;
    
    // Test data
    final testResumeId = 'test-resume-id';
    final testResume = Resume(
      id: testResumeId,
      title: 'Test Resume',
      template: 'professional',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      isActive: false,
    );
    
    final testPersonalInfo = PersonalInfo(
      id: 'personal-info-id',
      resumeId: testResumeId,
      firstName: 'John',
      lastName: 'Doe',
      email: 'john.doe@example.com',
      phone: '+1234567890',
      address: '123 Main St',
      city: 'Anytown',
      state: 'CA',
      zipCode: '12345',
      country: 'USA',
      summary: 'Test summary',
    );
    
    final testCompleteResume = CompleteResume(
      resume: testResume,
      personalInfo: testPersonalInfo,
      experiences: [],
      education: [],
      skills: [],
      projects: [],
      certifications: [],
      languages: [],
      hobbies: [],
      references: [],
      courses: [],
      websitesSocials: [],
      customSections: [],
    );

    setUp(() {
      mockRepository = MockResumeRepository();
    });

    group('getAllResumes', () {
      test('should return list of resumes when successful', () async {
        // Arrange
        final expectedResumes = [testResume];
        when(() => mockRepository.getAllResumes())
            .thenAnswer((_) async => expectedResumes);

        // Act
        final result = await mockRepository.getAllResumes();

        // Assert
        expect(result, isA<List<Resume>>());
        expect(result.length, equals(1));
        expect(result.first.id, equals(testResumeId));
        verify(() => mockRepository.getAllResumes()).called(1);
      });

      test('should throw DatabaseException when database operation fails', () async {
        // Arrange
        when(() => mockRepository.getAllResumes())
            .thenThrow(const DatabaseException('Database error'));

        // Act & Assert
        expect(
          () => mockRepository.getAllResumes(),
          throwsA(isA<DatabaseException>()),
        );
      });
    });

    group('getCompleteResume', () {
      test('should return complete resume when found', () async {
        // Arrange
        when(() => mockRepository.getCompleteResume(testResumeId))
            .thenAnswer((_) async => testCompleteResume);

        // Act
        final result = await mockRepository.getCompleteResume(testResumeId);

        // Assert
        expect(result, isNotNull);
        expect(result!.resume.id, equals(testResumeId));
        expect(result.personalInfo, isNotNull);
        expect(result.personalInfo!.firstName, equals('John'));
        verify(() => mockRepository.getCompleteResume(testResumeId)).called(1);
      });

      test('should return null when resume not found', () async {
        // Arrange
        when(() => mockRepository.getCompleteResume(testResumeId))
            .thenAnswer((_) async => null);

        // Act
        final result = await mockRepository.getCompleteResume(testResumeId);

        // Assert
        expect(result, isNull);
        verify(() => mockRepository.getCompleteResume(testResumeId)).called(1);
      });

      test('should throw DatabaseException when database operation fails', () async {
        // Arrange
        when(() => mockRepository.getCompleteResume(testResumeId))
            .thenThrow(const DatabaseException('Database error'));

        // Act & Assert
        expect(
          () => mockRepository.getCompleteResume(testResumeId),
          throwsA(isA<DatabaseException>()),
        );
      });
    });

    group('createResume', () {
      test('should create resume successfully', () async {
        // Arrange
        when(() => mockRepository.createResume(testResume))
            .thenAnswer((_) async => testResumeId);

        // Act
        final result = await mockRepository.createResume(testResume);

        // Assert
        expect(result, equals(testResumeId));
        verify(() => mockRepository.createResume(testResume)).called(1);
      });

      test('should throw DatabaseException when creation fails', () async {
        // Arrange
        when(() => mockRepository.createResume(testResume))
            .thenThrow(const DatabaseException('Database error'));

        // Act & Assert
        expect(
          () => mockRepository.createResume(testResume),
          throwsA(isA<DatabaseException>()),
        );
      });
    });

    group('updateResume', () {
      test('should update resume successfully', () async {
        // Arrange
        when(() => mockRepository.updateResume(testResume))
            .thenAnswer((_) async {});

        // Act
        await mockRepository.updateResume(testResume);

        // Assert
        verify(() => mockRepository.updateResume(testResume)).called(1);
      });

      test('should throw NotFoundException when resume not found', () async {
        // Arrange
        when(() => mockRepository.updateResume(testResume))
            .thenThrow(const NotFoundException('Resume not found'));

        // Act & Assert
        expect(
          () => mockRepository.updateResume(testResume),
          throwsA(isA<NotFoundException>()),
        );
      });
    });

    group('deleteResume', () {
      test('should delete resume successfully', () async {
        // Arrange
        when(() => mockRepository.deleteResume(testResumeId))
            .thenAnswer((_) async {});

        // Act
        await mockRepository.deleteResume(testResumeId);

        // Assert
        verify(() => mockRepository.deleteResume(testResumeId)).called(1);
      });

      test('should throw NotFoundException when resume not found', () async {
        // Arrange
        when(() => mockRepository.deleteResume(testResumeId))
            .thenThrow(const NotFoundException('Resume not found'));

        // Act & Assert
        expect(
          () => mockRepository.deleteResume(testResumeId),
          throwsA(isA<NotFoundException>()),
        );
      });
    });

    group('duplicateResume', () {
      test('should duplicate resume successfully', () async {
        // Arrange
        final duplicatedResume = testCompleteResume.copyWith(
          resume: testResume.copyWith(
            id: 'duplicated-id',
            title: 'Test Resume (Copy)',
            isActive: false,
          ),
        );
        
        when(() => mockRepository.duplicateResume(testResumeId))
            .thenAnswer((_) async => duplicatedResume);

        // Act
        final result = await mockRepository.duplicateResume(testResumeId);

        // Assert
        expect(result, isA<CompleteResume>());
        expect(result.resume.title, contains('(Copy)'));
        expect(result.resume.id, isNot(equals(testResumeId)));
        expect(result.resume.isActive, isFalse);
        verify(() => mockRepository.duplicateResume(testResumeId)).called(1);
      });

      test('should throw NotFoundException when original resume not found', () async {
        // Arrange
        when(() => mockRepository.duplicateResume(testResumeId))
            .thenThrow(const NotFoundException('Resume not found'));

        // Act & Assert
        expect(
          () => mockRepository.duplicateResume(testResumeId),
          throwsA(isA<NotFoundException>()),
        );
      });
    });

    group('searchResumes', () {
      test('should return filtered resumes based on query', () async {
        // Arrange
        final filteredResumes = [testResume];
        when(() => mockRepository.searchResumes('test'))
            .thenAnswer((_) async => filteredResumes);

        // Act
        final result = await mockRepository.searchResumes('test');

        // Assert
        expect(result.length, equals(1));
        expect(result.first.title, contains('Test'));
        verify(() => mockRepository.searchResumes('test')).called(1);
      });

      test('should return empty list when no matches found', () async {
        // Arrange
        when(() => mockRepository.searchResumes('nonexistent'))
            .thenAnswer((_) async => []);

        // Act
        final result = await mockRepository.searchResumes('nonexistent');

        // Assert
        expect(result, isEmpty);
        verify(() => mockRepository.searchResumes('nonexistent')).called(1);
      });
    });

    group('getResumesWithCompletion', () {
      test('should return resumes with completion data', () async {
        // Arrange
        final resumesWithCompletion = [
          {
            'resume': testResume,
            'completionPercentage': 60,
            'isComplete': false,
          }
        ];
        
        when(() => mockRepository.getResumesWithCompletion())
            .thenAnswer((_) async => resumesWithCompletion);

        // Act
        final result = await mockRepository.getResumesWithCompletion();

        // Assert
        expect(result.length, equals(1));
        expect(result.first['resume'], equals(testResume));
        expect(result.first['completionPercentage'], isA<int>());
        expect(result.first['isComplete'], isA<bool>());
        verify(() => mockRepository.getResumesWithCompletion()).called(1);
      });
    });

    group('setActiveResume', () {
      test('should set resume as active successfully', () async {
        // Arrange
        when(() => mockRepository.setActiveResume(testResumeId))
            .thenAnswer((_) async {});

        // Act
        await mockRepository.setActiveResume(testResumeId);

        // Assert
        verify(() => mockRepository.setActiveResume(testResumeId)).called(1);
      });

      test('should throw DatabaseException when operation fails', () async {
        // Arrange
        when(() => mockRepository.setActiveResume(testResumeId))
            .thenThrow(const DatabaseException('Database error'));

        // Act & Assert
        expect(
          () => mockRepository.setActiveResume(testResumeId),
          throwsA(isA<DatabaseException>()),
        );
      });
    });

    group('getActiveResume', () {
      test('should return active resume when found', () async {
        // Arrange
        final activeResume = testResume.copyWith(isActive: true);
        when(() => mockRepository.getActiveResume())
            .thenAnswer((_) async => activeResume);

        // Act
        final result = await mockRepository.getActiveResume();

        // Assert
        expect(result, isNotNull);
        expect(result!.isActive, isTrue);
        verify(() => mockRepository.getActiveResume()).called(1);
      });

      test('should return null when no active resume found', () async {
        // Arrange
        when(() => mockRepository.getActiveResume())
            .thenAnswer((_) async => null);

        // Act
        final result = await mockRepository.getActiveResume();

        // Assert
        expect(result, isNull);
        verify(() => mockRepository.getActiveResume()).called(1);
      });
    });
  });
}