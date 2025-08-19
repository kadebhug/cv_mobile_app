import 'dart:async';
import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:uuid/uuid.dart';

import 'package:cv_app/features/resume/bloc/resume_management_bloc.dart';
import 'package:cv_app/features/resume/bloc/resume_management_event.dart';
import 'package:cv_app/features/resume/bloc/resume_management_state.dart';
import 'package:cv_app/shared/repositories/resume_repository.dart';
import 'package:cv_app/shared/models/models_exports.dart';
import 'package:cv_app/shared/exceptions/app_exceptions.dart';

// Mock classes
class MockResumeRepository extends Mock implements ResumeRepository {}

// Fake classes for fallback values
class FakeResume extends Fake implements Resume {}

void main() {
  setUpAll(() {
    registerFallbackValue(FakeResume());
  });
  group('ResumeManagementBloc', () {
    late ResumeManagementBloc bloc;
    late MockResumeRepository mockRepository;

    // Test data
    final testResumeId1 = const Uuid().v4();
    final testResumeId2 = const Uuid().v4();
    final testResumeId3 = const Uuid().v4();

    final testResume1 = Resume(
      id: testResumeId1,
      title: 'Software Developer Resume',
      template: 'professional',
      createdAt: DateTime(2024, 1, 1),
      updatedAt: DateTime(2024, 1, 15),
      isActive: true,
    );

    final testResume2 = Resume(
      id: testResumeId2,
      title: 'Marketing Manager Resume',
      template: 'modern',
      createdAt: DateTime(2024, 1, 5),
      updatedAt: DateTime(2024, 1, 10),
      isActive: false,
    );

    final testResume3 = Resume(
      id: testResumeId3,
      title: 'Data Scientist Resume',
      template: 'creative',
      createdAt: DateTime(2024, 1, 3),
      updatedAt: DateTime(2024, 1, 20),
      isActive: false,
    );

    final testResumes = [testResume1, testResume2, testResume3];

    final testCompleteResume1 = CompleteResume(
      resume: testResume1,
      personalInfo: PersonalInfo(
        id: const Uuid().v4(),
        resumeId: testResumeId1,
        firstName: 'John',
        lastName: 'Doe',
        email: 'john.doe@example.com',
        phone: '+1234567890',
        address: '123 Main St',
        city: 'New York',
        state: 'NY',
        zipCode: '10001',
        country: 'USA',
        summary: 'Experienced software developer',
      ),
      experiences: [
        Experience(
          id: const Uuid().v4(),
          resumeId: testResumeId1,
          jobTitle: 'Software Developer',
          companyName: 'Tech Corp',
          location: 'New York, NY',
          startDate: DateTime(2020, 1, 1),
          endDate: DateTime(2024, 1, 1),
          description: 'Developed mobile applications',
          orderIndex: 0,
        ),
      ],
      education: [
        Education(
          id: const Uuid().v4(),
          resumeId: testResumeId1,
          degree: 'Bachelor of Science',
          fieldOfStudy: 'Computer Science',
          schoolName: 'University of Technology',
          location: 'Boston, MA',
          startDate: DateTime(2016, 9, 1),
          endDate: DateTime(2020, 5, 1),
          orderIndex: 0,
        ),
      ],
      skills: [
        Skill(
          id: const Uuid().v4(),
          resumeId: testResumeId1,
          name: 'Flutter',
          category: 'Programming',
          proficiencyLevel: 5,
          orderIndex: 0,
        ),
      ],
    );

    final testCompleteResume2 = CompleteResume(
      resume: testResume2,
      personalInfo: PersonalInfo(
        id: const Uuid().v4(),
        resumeId: testResumeId2,
        firstName: 'Jane',
        lastName: 'Smith',
        email: 'jane.smith@example.com',
        phone: '+1234567891',
        address: '456 Oak Ave',
        city: 'Los Angeles',
        state: 'CA',
        zipCode: '90210',
        country: 'USA',
        summary: 'Marketing professional',
      ),
    );

    final testResumesWithCompletion = [
      {
        'resume': testResume1,
        'completionPercentage': 100,
        'isComplete': true,
      },
      {
        'resume': testResume2,
        'completionPercentage': 20,
        'isComplete': false,
      },
      {
        'resume': testResume3,
        'completionPercentage': 0,
        'isComplete': false,
      },
    ];

    setUp(() {
      mockRepository = MockResumeRepository();
      bloc = ResumeManagementBloc(resumeRepository: mockRepository);
    });

    tearDown(() {
      bloc.close();
    });

    test('initial state is ResumeManagementInitial', () {
      expect(bloc.state, equals(const ResumeManagementInitial()));
    });

    group('LoadResumes', () {
      blocTest<ResumeManagementBloc, ResumeManagementState>(
        'emits [loading, loaded] when resumes are loaded successfully',
        build: () {
          when(() => mockRepository.getAllResumes())
              .thenAnswer((_) async => testResumes);
          when(() => mockRepository.getActiveResume())
              .thenAnswer((_) async => testResume1);
          when(() => mockRepository.getCompleteResume(testResumeId1))
              .thenAnswer((_) async => testCompleteResume1);
          when(() => mockRepository.getCompleteResume(testResumeId2))
              .thenAnswer((_) async => testCompleteResume2);
          when(() => mockRepository.getCompleteResume(testResumeId3))
              .thenAnswer((_) async => null);
          return bloc;
        },
        act: (bloc) => bloc.add(const LoadResumes()),
        expect: () => [
          const ResumeManagementLoading(),
          isA<ResumeManagementLoaded>()
              .having((state) => state.resumes.length, 'resumes length', 3)
              .having((state) => state.filteredResumes.length, 'filtered resumes length', 3)
              .having((state) => state.activeResume, 'active resume', testResume1)
              .having((state) => state.sortBy, 'sort by', ResumeSortCriteria.updatedAt)
              .having((state) => state.sortAscending, 'sort ascending', false),
        ],
        verify: (_) {
          verify(() => mockRepository.getAllResumes()).called(1);
          verify(() => mockRepository.getActiveResume()).called(1);
          verify(() => mockRepository.getCompleteResume(testResumeId1)).called(1);
          verify(() => mockRepository.getCompleteResume(testResumeId2)).called(1);
          verify(() => mockRepository.getCompleteResume(testResumeId3)).called(1);
        },
      );

      blocTest<ResumeManagementBloc, ResumeManagementState>(
        'emits [loading, error] when loading resumes fails',
        build: () {
          when(() => mockRepository.getAllResumes())
              .thenThrow(const DatabaseException('Database error'));
          return bloc;
        },
        act: (bloc) => bloc.add(const LoadResumes()),
        expect: () => [
          const ResumeManagementLoading(),
          isA<ResumeManagementError>()
              .having((state) => state.message, 'message', 'Failed to access resume data. Please try again.'),
        ],
      );
    });

    group('LoadResumesWithCompletion', () {
      blocTest<ResumeManagementBloc, ResumeManagementState>(
        'emits [loading, loaded] when resumes with completion are loaded successfully',
        build: () {
          when(() => mockRepository.getResumesWithCompletion())
              .thenAnswer((_) async => testResumesWithCompletion);
          when(() => mockRepository.getActiveResume())
              .thenAnswer((_) async => testResume1);
          return bloc;
        },
        act: (bloc) => bloc.add(const LoadResumesWithCompletion()),
        expect: () => [
          const ResumeManagementLoading(),
          isA<ResumeManagementLoaded>()
              .having((state) => state.resumes.length, 'resumes length', 3)
              .having((state) => state.filteredResumes.length, 'filtered resumes length', 3)
              .having((state) => state.activeResume, 'active resume', testResume1),
        ],
        verify: (_) {
          verify(() => mockRepository.getResumesWithCompletion()).called(1);
          verify(() => mockRepository.getActiveResume()).called(1);
        },
      );
    });

    group('CreateNewResume', () {
      const newTitle = 'New Resume';
      const newTemplate = 'modern';

      blocTest<ResumeManagementBloc, ResumeManagementState>(
        'emits [creating, created, loading, loaded] when resume is created successfully',
        build: () {
          when(() => mockRepository.createResume(any()))
              .thenAnswer((_) async => 'new-resume-id');
          when(() => mockRepository.getResumesWithCompletion())
              .thenAnswer((_) async => testResumesWithCompletion);
          when(() => mockRepository.getActiveResume())
              .thenAnswer((_) async => testResume1);
          return bloc;
        },
        act: (bloc) => bloc.add(const CreateNewResume(
          title: newTitle,
          template: newTemplate,
        )),
        expect: () => [
          const ResumeManagementCreating(title: newTitle, template: newTemplate),
          isA<ResumeManagementCreated>()
              .having((state) => state.createdResume.title, 'title', newTitle)
              .having((state) => state.createdResume.template, 'template', newTemplate)
              .having((state) => state.message, 'message', 'Resume "New Resume" created successfully'),
          const ResumeManagementLoading(),
          isA<ResumeManagementLoaded>(),
        ],
        verify: (_) {
          verify(() => mockRepository.createResume(any())).called(1);
        },
      );

      blocTest<ResumeManagementBloc, ResumeManagementState>(
        'emits [creating, error] when resume creation fails',
        build: () {
          when(() => mockRepository.createResume(any()))
              .thenThrow(const DatabaseException('Creation failed'));
          return bloc;
        },
        act: (bloc) => bloc.add(const CreateNewResume(
          title: newTitle,
          template: newTemplate,
        )),
        expect: () => [
          const ResumeManagementCreating(title: newTitle, template: newTemplate),
          isA<ResumeManagementError>()
              .having((state) => state.message, 'message', 'Failed to access resume data. Please try again.'),
        ],
      );
    });

    group('DeleteResume', () {
      blocTest<ResumeManagementBloc, ResumeManagementState>(
        'emits [deleting, deleted, loading, loaded] when resume is deleted successfully',
        build: () {
          when(() => mockRepository.getResumeById(testResumeId1))
              .thenAnswer((_) async => testResume1);
          when(() => mockRepository.deleteResume(testResumeId1))
              .thenAnswer((_) async {});
          when(() => mockRepository.getResumesWithCompletion())
              .thenAnswer((_) async => testResumesWithCompletion);
          when(() => mockRepository.getActiveResume())
              .thenAnswer((_) async => testResume1);
          return bloc;
        },
        act: (bloc) => bloc.add(DeleteResume(resumeId: testResumeId1)),
        expect: () => [
          ResumeManagementDeleting(resumeId: testResumeId1),
          ResumeManagementDeleted(
            resumeId: testResumeId1,
            message: '"Software Developer Resume" deleted successfully',
          ),
          const ResumeManagementLoading(),
          isA<ResumeManagementLoaded>(),
        ],
        verify: (_) {
          verify(() => mockRepository.getResumeById(testResumeId1)).called(1);
          verify(() => mockRepository.deleteResume(testResumeId1)).called(1);
        },
      );

      blocTest<ResumeManagementBloc, ResumeManagementState>(
        'emits [deleting, error] when resume deletion fails',
        build: () {
          when(() => mockRepository.getResumeById(testResumeId1))
              .thenAnswer((_) async => testResume1);
          when(() => mockRepository.deleteResume(testResumeId1))
              .thenThrow(const DatabaseException('Deletion failed'));
          return bloc;
        },
        act: (bloc) => bloc.add(DeleteResume(resumeId: testResumeId1)),
        expect: () => [
          ResumeManagementDeleting(resumeId: testResumeId1),
          isA<ResumeManagementError>()
              .having((state) => state.message, 'message', 'Failed to access resume data. Please try again.'),
        ],
      );
    });

    group('DuplicateResume', () {
      blocTest<ResumeManagementBloc, ResumeManagementState>(
        'emits [duplicating, duplicated, loading, loaded] when resume is duplicated successfully',
        build: () {
          when(() => mockRepository.duplicateResume(testResumeId1))
              .thenAnswer((_) async => testCompleteResume1);
          when(() => mockRepository.getResumesWithCompletion())
              .thenAnswer((_) async => testResumesWithCompletion);
          when(() => mockRepository.getActiveResume())
              .thenAnswer((_) async => testResume1);
          return bloc;
        },
        act: (bloc) => bloc.add(DuplicateResume(resumeId: testResumeId1)),
        expect: () => [
          ResumeManagementDuplicating(resumeId: testResumeId1),
          ResumeManagementDuplicated(
            duplicatedResume: testCompleteResume1,
            message: 'Resume duplicated successfully',
          ),
          const ResumeManagementLoading(),
          isA<ResumeManagementLoaded>(),
        ],
        verify: (_) {
          verify(() => mockRepository.duplicateResume(testResumeId1)).called(1);
        },
      );

      blocTest<ResumeManagementBloc, ResumeManagementState>(
        'emits [duplicating, error] when resume duplication fails',
        build: () {
          when(() => mockRepository.duplicateResume(testResumeId1))
              .thenThrow(const NotFoundException('Resume not found'));
          return bloc;
        },
        act: (bloc) => bloc.add(DuplicateResume(resumeId: testResumeId1)),
        expect: () => [
          ResumeManagementDuplicating(resumeId: testResumeId1),
          isA<ResumeManagementError>()
              .having((state) => state.message, 'message', 'The requested resume was not found.'),
        ],
      );
    });

    group('SetActiveResume', () {
      blocTest<ResumeManagementBloc, ResumeManagementState>(
        'updates active resume when in loaded state',
        build: () {
          when(() => mockRepository.setActiveResume(testResumeId2))
              .thenAnswer((_) async {});
          return bloc;
        },
        seed: () => ResumeManagementLoaded(
          resumes: [
            ResumeWithCompletion(resume: testResume1, completionPercentage: 100, isComplete: true),
            ResumeWithCompletion(resume: testResume2, completionPercentage: 20, isComplete: false),
          ],
          filteredResumes: [
            ResumeWithCompletion(resume: testResume1, completionPercentage: 100, isComplete: true),
            ResumeWithCompletion(resume: testResume2, completionPercentage: 20, isComplete: false),
          ],
          activeResume: testResume1,
        ),
        act: (bloc) => bloc.add(SetActiveResume(resumeId: testResumeId2)),
        expect: () => [
          isA<ResumeManagementLoaded>()
              .having((state) => state.activeResume, 'active resume', testResume2),
        ],
        verify: (_) {
          verify(() => mockRepository.setActiveResume(testResumeId2)).called(1);
        },
      );

      blocTest<ResumeManagementBloc, ResumeManagementState>(
        'emits error when setting active resume fails',
        build: () {
          when(() => mockRepository.setActiveResume(testResumeId2))
              .thenThrow(const DatabaseException('Failed to set active'));
          return bloc;
        },
        seed: () => ResumeManagementLoaded(
          resumes: [
            ResumeWithCompletion(resume: testResume1, completionPercentage: 100, isComplete: true),
            ResumeWithCompletion(resume: testResume2, completionPercentage: 20, isComplete: false),
          ],
          filteredResumes: [
            ResumeWithCompletion(resume: testResume1, completionPercentage: 100, isComplete: true),
            ResumeWithCompletion(resume: testResume2, completionPercentage: 20, isComplete: false),
          ],
          activeResume: testResume1,
        ),
        act: (bloc) => bloc.add(SetActiveResume(resumeId: testResumeId2)),
        expect: () => [
          isA<ResumeManagementError>()
              .having((state) => state.message, 'message', 'Failed to access resume data. Please try again.'),
        ],
      );
    });

    group('SearchResumes', () {
      final loadedState = ResumeManagementLoaded(
        resumes: [
          ResumeWithCompletion(resume: testResume1, completionPercentage: 100, isComplete: true),
          ResumeWithCompletion(resume: testResume2, completionPercentage: 20, isComplete: false),
          ResumeWithCompletion(resume: testResume3, completionPercentage: 0, isComplete: false),
        ],
        filteredResumes: [
          ResumeWithCompletion(resume: testResume1, completionPercentage: 100, isComplete: true),
          ResumeWithCompletion(resume: testResume2, completionPercentage: 20, isComplete: false),
          ResumeWithCompletion(resume: testResume3, completionPercentage: 0, isComplete: false),
        ],
      );

      blocTest<ResumeManagementBloc, ResumeManagementState>(
        'filters resumes by title when search query is provided',
        build: () => bloc,
        seed: () => loadedState,
        act: (bloc) => bloc.add(const SearchResumes(query: 'Software')),
        expect: () => [
          isA<ResumeManagementLoaded>()
              .having((state) => state.filteredResumes.length, 'filtered resumes length', 1)
              .having((state) => state.filteredResumes.first.resume.title, 'first resume title', 'Software Developer Resume')
              .having((state) => state.searchQuery, 'search query', 'Software'),
        ],
      );

      blocTest<ResumeManagementBloc, ResumeManagementState>(
        'filters resumes by template when search query matches template',
        build: () => bloc,
        seed: () => loadedState,
        act: (bloc) => bloc.add(const SearchResumes(query: 'modern')),
        expect: () => [
          isA<ResumeManagementLoaded>()
              .having((state) => state.filteredResumes.length, 'filtered resumes length', 1)
              .having((state) => state.filteredResumes.first.resume.template, 'first resume template', 'modern')
              .having((state) => state.searchQuery, 'search query', 'modern'),
        ],
      );

      blocTest<ResumeManagementBloc, ResumeManagementState>(
        'shows all resumes when search query is empty',
        build: () => bloc,
        seed: () => loadedState.copyWith(searchQuery: 'Software'),
        act: (bloc) => bloc.add(const SearchResumes(query: '')),
        expect: () => [
          isA<ResumeManagementLoaded>()
              .having((state) => state.filteredResumes.length, 'filtered resumes length', 3)
              .having((state) => state.searchQuery, 'search query', null),
        ],
      );
    });

    group('ClearSearch', () {
      blocTest<ResumeManagementBloc, ResumeManagementState>(
        'clears search and shows all resumes',
        build: () => bloc,
        seed: () => ResumeManagementLoaded(
          resumes: [
            ResumeWithCompletion(resume: testResume1, completionPercentage: 100, isComplete: true),
            ResumeWithCompletion(resume: testResume2, completionPercentage: 20, isComplete: false),
          ],
          filteredResumes: [
            ResumeWithCompletion(resume: testResume1, completionPercentage: 100, isComplete: true),
          ],
          searchQuery: 'Software',
        ),
        act: (bloc) => bloc.add(const ClearSearch()),
        expect: () => [
          isA<ResumeManagementLoaded>()
              .having((state) => state.filteredResumes.length, 'filtered resumes length', 2)
              .having((state) => state.searchQuery, 'search query', null),
        ],
      );
    });

    group('FilterResumes', () {
      final loadedState = ResumeManagementLoaded(
        resumes: [
          ResumeWithCompletion(resume: testResume1, completionPercentage: 100, isComplete: true),
          ResumeWithCompletion(resume: testResume2, completionPercentage: 20, isComplete: false),
          ResumeWithCompletion(resume: testResume3, completionPercentage: 0, isComplete: false),
        ],
        filteredResumes: [
          ResumeWithCompletion(resume: testResume1, completionPercentage: 100, isComplete: true),
          ResumeWithCompletion(resume: testResume2, completionPercentage: 20, isComplete: false),
          ResumeWithCompletion(resume: testResume3, completionPercentage: 0, isComplete: false),
        ],
      );

      blocTest<ResumeManagementBloc, ResumeManagementState>(
        'filters by active resumes',
        build: () => bloc,
        seed: () => loadedState,
        act: (bloc) => bloc.add(const FilterResumes(filter: ResumeFilter.active)),
        expect: () => [
          isA<ResumeManagementLoaded>()
              .having((state) => state.filteredResumes.length, 'filtered resumes length', 1)
              .having((state) => state.filteredResumes.first.resume.isActive, 'first resume is active', true)
              .having((state) => state.activeFilter, 'active filter', ResumeFilter.active),
        ],
      );

      blocTest<ResumeManagementBloc, ResumeManagementState>(
        'filters by complete resumes',
        build: () => bloc,
        seed: () => loadedState,
        act: (bloc) => bloc.add(const FilterResumes(filter: ResumeFilter.complete)),
        expect: () => [
          isA<ResumeManagementLoaded>()
              .having((state) => state.filteredResumes.length, 'filtered resumes length', 1)
              .having((state) => state.filteredResumes.first.isComplete, 'first resume is complete', true)
              .having((state) => state.activeFilter, 'active filter', ResumeFilter.complete),
        ],
      );

      blocTest<ResumeManagementBloc, ResumeManagementState>(
        'filters by incomplete resumes',
        build: () => bloc,
        seed: () => loadedState,
        act: (bloc) => bloc.add(const FilterResumes(filter: ResumeFilter.incomplete)),
        expect: () => [
          isA<ResumeManagementLoaded>()
              .having((state) => state.filteredResumes.length, 'filtered resumes length', 2)
              .having((state) => state.activeFilter, 'active filter', ResumeFilter.incomplete),
        ],
      );
    });

    group('ClearFilters', () {
      blocTest<ResumeManagementBloc, ResumeManagementState>(
        'clears filters and shows all resumes',
        build: () => bloc,
        seed: () => ResumeManagementLoaded(
          resumes: [
            ResumeWithCompletion(resume: testResume1, completionPercentage: 100, isComplete: true),
            ResumeWithCompletion(resume: testResume2, completionPercentage: 20, isComplete: false),
          ],
          filteredResumes: [
            ResumeWithCompletion(resume: testResume1, completionPercentage: 100, isComplete: true),
          ],
          activeFilter: ResumeFilter.complete,
        ),
        act: (bloc) => bloc.add(const ClearFilters()),
        expect: () => [
          isA<ResumeManagementLoaded>()
              .having((state) => state.filteredResumes.length, 'filtered resumes length', 2)
              .having((state) => state.activeFilter, 'active filter', null),
        ],
      );
    });

    group('SortResumes', () {
      final loadedState = ResumeManagementLoaded(
        resumes: [
          ResumeWithCompletion(resume: testResume1, completionPercentage: 100, isComplete: true),
          ResumeWithCompletion(resume: testResume2, completionPercentage: 20, isComplete: false),
          ResumeWithCompletion(resume: testResume3, completionPercentage: 0, isComplete: false),
        ],
        filteredResumes: [
          ResumeWithCompletion(resume: testResume1, completionPercentage: 100, isComplete: true),
          ResumeWithCompletion(resume: testResume2, completionPercentage: 20, isComplete: false),
          ResumeWithCompletion(resume: testResume3, completionPercentage: 0, isComplete: false),
        ],
      );

      blocTest<ResumeManagementBloc, ResumeManagementState>(
        'sorts resumes by title ascending',
        build: () => bloc,
        seed: () => loadedState,
        act: (bloc) => bloc.add(const SortResumes(
          sortBy: ResumeSortCriteria.title,
          ascending: true,
        )),
        expect: () => [
          isA<ResumeManagementLoaded>()
              .having((state) => state.resumes.first.resume.title, 'first resume title', 'Data Scientist Resume')
              .having((state) => state.sortBy, 'sort by', ResumeSortCriteria.title)
              .having((state) => state.sortAscending, 'sort ascending', true),
        ],
      );

      blocTest<ResumeManagementBloc, ResumeManagementState>(
        'sorts resumes by completion percentage descending',
        build: () => bloc,
        seed: () => loadedState,
        act: (bloc) => bloc.add(const SortResumes(
          sortBy: ResumeSortCriteria.completionPercentage,
          ascending: false,
        )),
        expect: () => [
          isA<ResumeManagementLoaded>()
              .having((state) => state.resumes.first.completionPercentage, 'first resume completion', 100)
              .having((state) => state.sortBy, 'sort by', ResumeSortCriteria.completionPercentage)
              .having((state) => state.sortAscending, 'sort ascending', false),
        ],
      );
    });

    group('UpdateResumeMetadata', () {
      blocTest<ResumeManagementBloc, ResumeManagementState>(
        'emits [updating, updated, loading, loaded] when metadata is updated successfully',
        build: () {
          when(() => mockRepository.getResumeById(testResumeId1))
              .thenAnswer((_) async => testResume1);
          when(() => mockRepository.updateResume(any()))
              .thenAnswer((_) async {});
          when(() => mockRepository.getResumesWithCompletion())
              .thenAnswer((_) async => testResumesWithCompletion);
          when(() => mockRepository.getActiveResume())
              .thenAnswer((_) async => testResume1);
          return bloc;
        },
        act: (bloc) => bloc.add(UpdateResumeMetadata(
          resumeId: testResumeId1,
          title: 'Updated Title',
          template: 'creative',
        )),
        expect: () => [
          ResumeManagementUpdating(resumeId: testResumeId1),
          isA<ResumeManagementUpdated>()
              .having((state) => state.updatedResume.title, 'title', 'Updated Title')
              .having((state) => state.updatedResume.template, 'template', 'creative')
              .having((state) => state.message, 'message', 'Resume updated successfully'),
          const ResumeManagementLoading(),
          isA<ResumeManagementLoaded>(),
        ],
        verify: (_) {
          verify(() => mockRepository.getResumeById(testResumeId1)).called(1);
          verify(() => mockRepository.updateResume(any())).called(1);
        },
      );

      blocTest<ResumeManagementBloc, ResumeManagementState>(
        'emits [updating, error] when resume is not found',
        build: () {
          when(() => mockRepository.getResumeById(testResumeId1))
              .thenAnswer((_) async => null);
          return bloc;
        },
        act: (bloc) => bloc.add(UpdateResumeMetadata(
          resumeId: testResumeId1,
          title: 'Updated Title',
        )),
        expect: () => [
          ResumeManagementUpdating(resumeId: testResumeId1),
          isA<ResumeManagementError>()
              .having((state) => state.message, 'message', 'The requested resume was not found.'),
        ],
      );
    });

    group('Helper methods', () {
      test('currentResumes returns filtered resumes when in loaded state', () {
        final loadedState = ResumeManagementLoaded(
          resumes: [
            ResumeWithCompletion(resume: testResume1, completionPercentage: 100, isComplete: true),
          ],
          filteredResumes: [
            ResumeWithCompletion(resume: testResume1, completionPercentage: 100, isComplete: true),
          ],
        );
        
        bloc.emit(loadedState);
        expect(bloc.currentResumes.length, equals(1));
        expect(bloc.currentResumes.first.resume.id, equals(testResumeId1));
      });

      test('currentResumes returns empty list when not in loaded state', () {
        expect(bloc.currentResumes, isEmpty);
      });

      test('currentActiveResume returns active resume when in loaded state', () {
        final loadedState = ResumeManagementLoaded(
          resumes: [
            ResumeWithCompletion(resume: testResume1, completionPercentage: 100, isComplete: true),
          ],
          filteredResumes: [
            ResumeWithCompletion(resume: testResume1, completionPercentage: 100, isComplete: true),
          ],
          activeResume: testResume1,
        );
        
        bloc.emit(loadedState);
        expect(bloc.currentActiveResume, equals(testResume1));
      });

      test('isSearchActive returns true when search query is present', () {
        final loadedState = ResumeManagementLoaded(
          resumes: [],
          filteredResumes: [],
          searchQuery: 'test',
        );
        
        bloc.emit(loadedState);
        expect(bloc.isSearchActive, isTrue);
      });

      test('isFilterActive returns true when filter is active', () {
        final loadedState = ResumeManagementLoaded(
          resumes: [],
          filteredResumes: [],
          activeFilter: ResumeFilter.complete,
        );
        
        bloc.emit(loadedState);
        expect(bloc.isFilterActive, isTrue);
      });
    });
  });
}