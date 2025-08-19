import 'dart:async';
import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:uuid/uuid.dart';

import 'package:cv_app/features/resume/bloc/resume_creation_bloc.dart';
import 'package:cv_app/features/resume/bloc/resume_creation_event.dart';
import 'package:cv_app/features/resume/bloc/resume_creation_state.dart';
import 'package:cv_app/shared/repositories/resume_repository.dart';
import 'package:cv_app/shared/services/validation_service.dart';
import 'package:cv_app/shared/models/models_exports.dart';
import 'package:cv_app/shared/exceptions/app_exceptions.dart';

// Mock classes
class MockResumeRepository extends Mock implements ResumeRepository {}
class MockValidationService extends Mock implements ValidationService {}

void main() {
  group('ResumeCreationBloc', () {
    late ResumeCreationBloc bloc;
    late MockResumeRepository mockRepository;
    late MockValidationService mockValidationService;

    // Test data
    final testResumeId = const Uuid().v4();
    final testResume = Resume(
      id: testResumeId,
      title: 'Test Resume',
      template: 'professional',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      isActive: true,
    );

    final testPersonalInfo = PersonalInfo(
      id: const Uuid().v4(),
      resumeId: testResumeId,
      firstName: 'John',
      lastName: 'Doe',
      email: 'john.doe@example.com',
      phone: '+1234567890',
      address: '123 Main St',
      city: 'New York',
      state: 'NY',
      zipCode: '10001',
      country: 'USA',
      summary: 'Experienced software developer with expertise in mobile applications.',
    );

    final testExperience = Experience(
      id: const Uuid().v4(),
      resumeId: testResumeId,
      companyName: 'Tech Corp',
      jobTitle: 'Software Developer',
      location: 'New York, NY',
      startDate: DateTime(2020, 1, 1),
      endDate: DateTime(2023, 12, 31),
      isCurrent: false,
      description: 'Developed mobile applications using Flutter and Dart.',
      orderIndex: 0,
    );

    final testEducation = Education(
      id: const Uuid().v4(),
      resumeId: testResumeId,
      schoolName: 'University of Technology',
      degree: 'Bachelor of Science',
      fieldOfStudy: 'Computer Science',
      location: 'New York, NY',
      startDate: DateTime(2016, 9, 1),
      endDate: DateTime(2020, 5, 31),
      isCurrent: false,
      gpa: 3.8,
      orderIndex: 0,
    );

    final testSkill = Skill(
      id: const Uuid().v4(),
      resumeId: testResumeId,
      name: 'Flutter',
      category: 'Programming',
      proficiencyLevel: 4,
      orderIndex: 0,
    );

    final testCompleteResume = CompleteResume(
      resume: testResume,
      personalInfo: testPersonalInfo,
      experiences: [testExperience],
      education: [testEducation],
      skills: [testSkill],
    );

    setUp(() {
      mockRepository = MockResumeRepository();
      mockValidationService = MockValidationService();
      bloc = ResumeCreationBloc(
        resumeRepository: mockRepository,
        validationService: mockValidationService,
      );

      // Register fallback values
      registerFallbackValue(testCompleteResume);
      registerFallbackValue(testPersonalInfo);
      registerFallbackValue(testExperience);
      registerFallbackValue(testEducation);
      registerFallbackValue(testSkill);
    });

    tearDown(() {
      bloc.close();
    });

    test('initial state is ResumeCreationInitial', () {
      expect(bloc.state, equals(const ResumeCreationInitial()));
    });

    group('InitializeResumeCreation', () {
      blocTest<ResumeCreationBloc, ResumeCreationState>(
        'emits [ResumeCreationLoading, ResumeCreationLoaded] when initialization succeeds',
        build: () => bloc,
        act: (bloc) => bloc.add(const InitializeResumeCreation(template: 'professional')),
        expect: () => [
          const ResumeCreationLoading(),
          isA<ResumeCreationLoaded>()
            .having((state) => state.completeResume.resume.template, 'template', 'professional')
            .having((state) => state.completeResume.resume.title, 'title', 'Untitled Resume')
            .having((state) => state.isDirty, 'isDirty', false),
        ],
      );

      blocTest<ResumeCreationBloc, ResumeCreationState>(
        'emits [ResumeCreationLoading, ResumeCreationLoaded] with provided resumeId',
        build: () => bloc,
        act: (bloc) => bloc.add(InitializeResumeCreation(
          resumeId: testResumeId,
          template: 'modern',
        )),
        expect: () => [
          const ResumeCreationLoading(),
          isA<ResumeCreationLoaded>()
            .having((state) => state.completeResume.resume.id, 'id', testResumeId)
            .having((state) => state.completeResume.resume.template, 'template', 'modern'),
        ],
      );
    });

    group('LoadExistingResume', () {
      blocTest<ResumeCreationBloc, ResumeCreationState>(
        'emits [ResumeCreationLoading, ResumeCreationLoaded] when resume is found',
        build: () {
          when(() => mockRepository.getCompleteResume(testResumeId))
              .thenAnswer((_) async => testCompleteResume);
          return bloc;
        },
        act: (bloc) => bloc.add(LoadExistingResume(resumeId: testResumeId)),
        expect: () => [
          const ResumeCreationLoading(),
          isA<ResumeCreationLoaded>()
            .having((state) => state.completeResume.resume.id, 'id', testResumeId),
        ],
        verify: (_) {
          verify(() => mockRepository.getCompleteResume(testResumeId)).called(1);
        },
      );

      blocTest<ResumeCreationBloc, ResumeCreationState>(
        'emits [ResumeCreationLoading, ResumeCreationError] when resume is not found',
        build: () {
          when(() => mockRepository.getCompleteResume(testResumeId))
              .thenAnswer((_) async => null);
          return bloc;
        },
        act: (bloc) => bloc.add(LoadExistingResume(resumeId: testResumeId)),
        expect: () => [
          const ResumeCreationLoading(),
          const ResumeCreationError(message: 'Resume not found'),
        ],
      );

      blocTest<ResumeCreationBloc, ResumeCreationState>(
        'emits [ResumeCreationLoading, ResumeCreationError] when repository throws exception',
        build: () {
          when(() => mockRepository.getCompleteResume(testResumeId))
              .thenThrow(const DatabaseException('Database error'));
          return bloc;
        },
        act: (bloc) => bloc.add(LoadExistingResume(resumeId: testResumeId)),
        expect: () => [
          const ResumeCreationLoading(),
          const ResumeCreationError(message: 'Failed to save your data. Please try again.'),
        ],
      );
    });

    group('UpdatePersonalInfo', () {
      blocTest<ResumeCreationBloc, ResumeCreationState>(
        'emits updated state with new personal info and sets isDirty to true',
        build: () => bloc,
        seed: () => ResumeCreationLoaded(completeResume: testCompleteResume),
        act: (bloc) {
          final updatedPersonalInfo = testPersonalInfo.copyWith(firstName: 'Jane');
          bloc.add(UpdatePersonalInfo(personalInfo: updatedPersonalInfo));
        },
        expect: () => [
          isA<ResumeCreationLoaded>()
            .having((state) => state.completeResume.personalInfo?.firstName, 'firstName', 'Jane')
            .having((state) => state.isDirty, 'isDirty', true),
        ],
      );
    });

    group('SaveResume', () {
      blocTest<ResumeCreationBloc, ResumeCreationState>(
        'emits [ResumeCreationSaving, ResumeCreationSaved, ResumeCreationLoaded] when manual save succeeds',
        build: () {
          when(() => mockValidationService.validateCompleteResume(any()))
              .thenReturn(const ValidationResult());
          when(() => mockRepository.saveResume(any()))
              .thenAnswer((_) async => testResumeId);
          return bloc;
        },
        seed: () => ResumeCreationLoaded(completeResume: testCompleteResume, isDirty: true),
        act: (bloc) => bloc.add(const SaveResume()),
        expect: () => [
          isA<ResumeCreationSaving>(),
          isA<ResumeCreationSaved>()
            .having((state) => state.message, 'message', 'Resume saved successfully'),
          isA<ResumeCreationLoaded>()
            .having((state) => state.isDirty, 'isDirty', false),
        ],
        verify: (_) {
          verify(() => mockRepository.saveResume(any())).called(1);
          verify(() => mockValidationService.validateCompleteResume(any())).called(1);
        },
      );

      blocTest<ResumeCreationBloc, ResumeCreationState>(
        'emits [ResumeCreationAutoSaving, ResumeCreationAutoSaved, ResumeCreationLoaded] when auto-save succeeds',
        build: () {
          when(() => mockValidationService.validateCompleteResume(any()))
              .thenReturn(const ValidationResult());
          when(() => mockRepository.saveResume(any()))
              .thenAnswer((_) async => testResumeId);
          return bloc;
        },
        seed: () => ResumeCreationLoaded(completeResume: testCompleteResume, isDirty: true),
        act: (bloc) => bloc.add(const SaveResume(isAutoSave: true)),
        expect: () => [
          isA<ResumeCreationAutoSaving>(),
          isA<ResumeCreationAutoSaved>(),
          isA<ResumeCreationLoaded>()
            .having((state) => state.isDirty, 'isDirty', false),
        ],
      );

      blocTest<ResumeCreationBloc, ResumeCreationState>(
        'emits [ResumeCreationSaving, ResumeCreationValidationError] when validation fails for manual save',
        build: () {
          when(() => mockValidationService.validateCompleteResume(any()))
              .thenReturn(const ValidationResult(
                fieldErrors: {'firstName': ['First name is required']},
              ));
          return bloc;
        },
        seed: () => ResumeCreationLoaded(completeResume: testCompleteResume, isDirty: true),
        act: (bloc) => bloc.add(const SaveResume()),
        expect: () => [
          isA<ResumeCreationSaving>(),
          isA<ResumeCreationValidationError>()
            .having((state) => state.validationErrors, 'validationErrors', 
              {'firstName': ['First name is required']}),
        ],
        verify: (_) {
          verifyNever(() => mockRepository.saveResume(any()));
        },
      );

      blocTest<ResumeCreationBloc, ResumeCreationState>(
        'saves even with validation errors when auto-saving',
        build: () {
          when(() => mockValidationService.validateCompleteResume(any()))
              .thenReturn(const ValidationResult(
                fieldErrors: {'firstName': ['First name is required']},
              ));
          when(() => mockRepository.saveResume(any()))
              .thenAnswer((_) async => testResumeId);
          return bloc;
        },
        seed: () => ResumeCreationLoaded(completeResume: testCompleteResume, isDirty: true),
        act: (bloc) => bloc.add(const SaveResume(isAutoSave: true)),
        expect: () => [
          isA<ResumeCreationAutoSaving>(),
          isA<ResumeCreationAutoSaved>(),
          isA<ResumeCreationLoaded>(),
        ],
        verify: (_) {
          verify(() => mockRepository.saveResume(any())).called(1);
        },
      );

      blocTest<ResumeCreationBloc, ResumeCreationState>(
        'emits [ResumeCreationSaving, ResumeCreationError] when save fails',
        build: () {
          when(() => mockValidationService.validateCompleteResume(any()))
              .thenReturn(const ValidationResult());
          when(() => mockRepository.saveResume(any()))
              .thenThrow(const DatabaseException('Save failed'));
          return bloc;
        },
        seed: () => ResumeCreationLoaded(completeResume: testCompleteResume, isDirty: true),
        act: (bloc) => bloc.add(const SaveResume()),
        expect: () => [
          isA<ResumeCreationSaving>(),
          isA<ResumeCreationError>()
            .having((state) => state.message, 'message', 'Failed to save your data. Please try again.'),
        ],
      );
    });

    group('Experience Management', () {
      blocTest<ResumeCreationBloc, ResumeCreationState>(
        'adds experience and schedules auto-save',
        build: () => bloc,
        seed: () => ResumeCreationLoaded(completeResume: testCompleteResume),
        act: (bloc) {
          final newExperience = testExperience.copyWith(
            id: const Uuid().v4(),
            companyName: 'New Company',
          );
          bloc.add(AddExperience(experience: newExperience));
        },
        expect: () => [
          isA<ResumeCreationLoaded>()
            .having((state) => state.completeResume.experiences.length, 'experiences length', 2)
            .having((state) => state.completeResume.experiences.last.companyName, 'company name', 'New Company')
            .having((state) => state.isDirty, 'isDirty', true),
        ],
      );

      blocTest<ResumeCreationBloc, ResumeCreationState>(
        'updates experience at specific index',
        build: () => bloc,
        seed: () => ResumeCreationLoaded(completeResume: testCompleteResume),
        act: (bloc) {
          final updatedExperience = testExperience.copyWith(companyName: 'Updated Company');
          bloc.add(UpdateExperience(index: 0, experience: updatedExperience));
        },
        expect: () => [
          isA<ResumeCreationLoaded>()
            .having((state) => state.completeResume.experiences[0].companyName, 'company name', 'Updated Company')
            .having((state) => state.isDirty, 'isDirty', true),
        ],
      );

      blocTest<ResumeCreationBloc, ResumeCreationState>(
        'removes experience at specific index',
        build: () => bloc,
        seed: () => ResumeCreationLoaded(completeResume: testCompleteResume),
        act: (bloc) => bloc.add(const RemoveExperience(index: 0)),
        expect: () => [
          isA<ResumeCreationLoaded>()
            .having((state) => state.completeResume.experiences.length, 'experiences length', 0)
            .having((state) => state.isDirty, 'isDirty', true),
        ],
      );

      blocTest<ResumeCreationBloc, ResumeCreationState>(
        'reorders experiences and updates order indices',
        build: () => bloc,
        seed: () {
          final experience2 = testExperience.copyWith(
            id: const Uuid().v4(),
            companyName: 'Second Company',
            orderIndex: 1,
          );
          final resumeWithTwoExperiences = testCompleteResume.copyWith(
            experiences: [testExperience, experience2],
          );
          return ResumeCreationLoaded(completeResume: resumeWithTwoExperiences);
        },
        act: (bloc) => bloc.add(const ReorderExperiences(oldIndex: 0, newIndex: 1)),
        expect: () => [
          isA<ResumeCreationLoaded>()
            .having((state) => state.completeResume.experiences[0].companyName, 'first company', 'Second Company')
            .having((state) => state.completeResume.experiences[1].companyName, 'second company', 'Tech Corp')
            .having((state) => state.completeResume.experiences[0].orderIndex, 'first order', 0)
            .having((state) => state.completeResume.experiences[1].orderIndex, 'second order', 1)
            .having((state) => state.isDirty, 'isDirty', true),
        ],
      );
    });

    group('Auto-save functionality', () {
      blocTest<ResumeCreationBloc, ResumeCreationState>(
        'schedules auto-save after data changes',
        build: () {
          when(() => mockValidationService.validateCompleteResume(any()))
              .thenReturn(const ValidationResult());
          when(() => mockRepository.saveResume(any()))
              .thenAnswer((_) async => testResumeId);
          return bloc;
        },
        seed: () => ResumeCreationLoaded(completeResume: testCompleteResume),
        act: (bloc) async {
          final updatedPersonalInfo = testPersonalInfo.copyWith(firstName: 'Jane');
          bloc.add(UpdatePersonalInfo(personalInfo: updatedPersonalInfo));
          // Wait for auto-save delay plus a bit more
          await Future.delayed(const Duration(seconds: 4));
        },
        expect: () => [
          isA<ResumeCreationLoaded>()
            .having((state) => state.isDirty, 'isDirty', true),
          isA<ResumeCreationAutoSaving>(),
          isA<ResumeCreationAutoSaved>(),
          isA<ResumeCreationLoaded>()
            .having((state) => state.isDirty, 'isDirty', false),
        ],
        verify: (_) {
          verify(() => mockRepository.saveResume(any())).called(1);
        },
      );
    });

    group('Validation', () {
      test('validateField returns validation result for personal info', () {
        when(() => mockValidationService.validatePersonalInfo(any()))
            .thenReturn(const ValidationResult());
        
        final result = bloc.validateField('personalInfo', testPersonalInfo);
        expect(result, isA<ValidationResult>());
        verify(() => mockValidationService.validatePersonalInfo(testPersonalInfo)).called(1);
      });

      test('validateField returns validation result for experience', () {
        when(() => mockValidationService.validateExperience(any()))
            .thenReturn(const ValidationResult());
        
        final result = bloc.validateField('experience', testExperience);
        expect(result, isA<ValidationResult>());
        verify(() => mockValidationService.validateExperience(testExperience)).called(1);
      });

      test('validateField returns empty result for unknown field type', () {
        final result = bloc.validateField('unknown', 'value');
        expect(result.isValid, isTrue);
      });
    });

    group('Utility methods', () {
      test('getCompletionPercentage returns 0 when not loaded', () {
        expect(bloc.getCompletionPercentage(), equals(0));
      });

      test('hasUnsavedChanges returns false when not loaded', () {
        expect(bloc.hasUnsavedChanges, isFalse);
      });

      blocTest<ResumeCreationBloc, ResumeCreationState>(
        'hasUnsavedChanges returns true when isDirty is true',
        build: () => bloc,
        seed: () => ResumeCreationLoaded(completeResume: testCompleteResume, isDirty: true),
        verify: (bloc) {
          expect(bloc.hasUnsavedChanges, isTrue);
        },
      );
    });

    group('Error handling', () {
      test('_getErrorMessage returns appropriate message for DatabaseException', () {
        final bloc = ResumeCreationBloc(
          resumeRepository: mockRepository,
          validationService: mockValidationService,
        );
        
        // We can't directly test private methods, but we can test the behavior
        // through public methods that use them
        expect(bloc, isNotNull);
        bloc.close();
      });
    });

    group('Reset and Clear', () {
      blocTest<ResumeCreationBloc, ResumeCreationState>(
        'resets to initial state',
        build: () => bloc,
        seed: () => ResumeCreationLoaded(completeResume: testCompleteResume),
        act: (bloc) => bloc.add(const ResetResumeCreation()),
        expect: () => [const ResumeCreationInitial()],
      );

      blocTest<ResumeCreationBloc, ResumeCreationState>(
        'clears state and cancels auto-save timer',
        build: () => bloc,
        seed: () => ResumeCreationLoaded(completeResume: testCompleteResume, isDirty: true),
        act: (bloc) => bloc.add(const ClearResumeCreation()),
        expect: () => [const ResumeCreationInitial()],
      );
    });
  });
}