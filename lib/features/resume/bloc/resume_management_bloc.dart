import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import 'resume_management_event.dart';
import 'resume_management_state.dart';
import '../../../shared/models/resume.dart';
import '../../../shared/models/complete_resume.dart';
import '../../../shared/repositories/resume_repository.dart';
import '../../../shared/exceptions/app_exceptions.dart';

class ResumeManagementBloc extends Bloc<ResumeManagementEvent, ResumeManagementState> {
  final ResumeRepository _resumeRepository;
  final Uuid _uuid = const Uuid();

  ResumeManagementBloc({
    required ResumeRepository resumeRepository,
  })  : _resumeRepository = resumeRepository,
        super(const ResumeManagementInitial()) {
    on<LoadResumes>(_onLoadResumes);
    on<RefreshResumes>(_onRefreshResumes);
    on<CreateNewResume>(_onCreateNewResume);
    on<DeleteResume>(_onDeleteResume);
    on<DuplicateResume>(_onDuplicateResume);
    on<SetActiveResume>(_onSetActiveResume);
    on<SearchResumes>(_onSearchResumes);
    on<ClearSearch>(_onClearSearch);
    on<FilterResumes>(_onFilterResumes);
    on<ClearFilters>(_onClearFilters);
    on<SortResumes>(_onSortResumes);
    on<UpdateResumeMetadata>(_onUpdateResumeMetadata);
    on<LoadResumesWithCompletion>(_onLoadResumesWithCompletion);
  }

  /// Load all resumes
  Future<void> _onLoadResumes(
    LoadResumes event,
    Emitter<ResumeManagementState> emit,
  ) async {
    emit(const ResumeManagementLoading());

    try {
      final resumes = await _resumeRepository.getAllResumes();
      final activeResume = await _resumeRepository.getActiveResume();
      
      // Convert to ResumeWithCompletion objects
      final resumesWithCompletion = <ResumeWithCompletion>[];
      for (final resume in resumes) {
        final completeResume = await _resumeRepository.getCompleteResume(resume.id);
        if (completeResume != null) {
          resumesWithCompletion.add(ResumeWithCompletion(
            resume: resume,
            completionPercentage: completeResume.completionPercentage,
            isComplete: completeResume.isComplete,
          ));
        } else {
          // Fallback for resumes without complete data
          resumesWithCompletion.add(ResumeWithCompletion(
            resume: resume,
            completionPercentage: 0,
            isComplete: false,
          ));
        }
      }

      // Sort by last updated (newest first) by default
      final sortedResumes = _sortResumes(
        resumesWithCompletion,
        ResumeSortCriteria.updatedAt,
        false,
      );

      emit(ResumeManagementLoaded(
        resumes: sortedResumes,
        filteredResumes: sortedResumes,
        activeResume: activeResume,
      ));
    } catch (e) {
      final errorMessage = _getErrorMessage(e);
      emit(ResumeManagementError(
        message: errorMessage,
        originalError: e,
      ));
    }
  }

  /// Refresh resumes (reload from database)
  Future<void> _onRefreshResumes(
    RefreshResumes event,
    Emitter<ResumeManagementState> emit,
  ) async {
    // Reuse the load logic
    add(const LoadResumes());
  }

  /// Load resumes with completion data (optimized version)
  Future<void> _onLoadResumesWithCompletion(
    LoadResumesWithCompletion event,
    Emitter<ResumeManagementState> emit,
  ) async {
    emit(const ResumeManagementLoading());

    try {
      final resumesWithCompletionData = await _resumeRepository.getResumesWithCompletion();
      final activeResume = await _resumeRepository.getActiveResume();
      
      final resumesWithCompletion = resumesWithCompletionData
          .map((data) => ResumeWithCompletion.fromMap(data))
          .toList();

      // Sort by last updated (newest first) by default
      final sortedResumes = _sortResumes(
        resumesWithCompletion,
        ResumeSortCriteria.updatedAt,
        false,
      );

      emit(ResumeManagementLoaded(
        resumes: sortedResumes,
        filteredResumes: sortedResumes,
        activeResume: activeResume,
      ));
    } catch (e) {
      final errorMessage = _getErrorMessage(e);
      emit(ResumeManagementError(
        message: errorMessage,
        originalError: e,
      ));
    }
  }

  /// Create a new resume
  Future<void> _onCreateNewResume(
    CreateNewResume event,
    Emitter<ResumeManagementState> emit,
  ) async {
    emit(ResumeManagementCreating(
      title: event.title,
      template: event.template,
    ));

    try {
      final now = DateTime.now();
      final newResume = Resume(
        id: _uuid.v4(),
        title: event.title,
        template: event.template,
        createdAt: now,
        updatedAt: now,
        isActive: false,
      );

      await _resumeRepository.createResume(newResume);

      emit(ResumeManagementCreated(
        createdResume: newResume,
        message: 'Resume "${event.title}" created successfully',
      ));

      // Reload the resumes list
      add(const LoadResumesWithCompletion());
    } catch (e) {
      final errorMessage = _getErrorMessage(e);
      emit(ResumeManagementError(
        message: errorMessage,
        originalError: e,
      ));
    }
  }

  /// Delete a resume
  Future<void> _onDeleteResume(
    DeleteResume event,
    Emitter<ResumeManagementState> emit,
  ) async {
    emit(ResumeManagementDeleting(resumeId: event.resumeId));

    try {
      // Get resume title for confirmation message
      final resume = await _resumeRepository.getResumeById(event.resumeId);
      final resumeTitle = resume?.title ?? 'Resume';

      await _resumeRepository.deleteResume(event.resumeId);

      emit(ResumeManagementDeleted(
        resumeId: event.resumeId,
        message: '"$resumeTitle" deleted successfully',
      ));

      // Reload the resumes list
      add(const LoadResumesWithCompletion());
    } catch (e) {
      final errorMessage = _getErrorMessage(e);
      emit(ResumeManagementError(
        message: errorMessage,
        originalError: e,
      ));
    }
  }

  /// Duplicate a resume
  Future<void> _onDuplicateResume(
    DuplicateResume event,
    Emitter<ResumeManagementState> emit,
  ) async {
    emit(ResumeManagementDuplicating(resumeId: event.resumeId));

    try {
      final duplicatedResume = await _resumeRepository.duplicateResume(event.resumeId);

      emit(ResumeManagementDuplicated(
        duplicatedResume: duplicatedResume,
        message: 'Resume duplicated successfully',
      ));

      // Reload the resumes list
      add(const LoadResumesWithCompletion());
    } catch (e) {
      final errorMessage = _getErrorMessage(e);
      emit(ResumeManagementError(
        message: errorMessage,
        originalError: e,
      ));
    }
  }

  /// Set active resume
  Future<void> _onSetActiveResume(
    SetActiveResume event,
    Emitter<ResumeManagementState> emit,
  ) async {
    try {
      await _resumeRepository.setActiveResume(event.resumeId);

      // If we're in a loaded state, update the active resume
      if (state is ResumeManagementLoaded) {
        final currentState = state as ResumeManagementLoaded;
        final activeResume = currentState.resumes
            .firstWhere((r) => r.resume.id == event.resumeId)
            .resume;

        emit(currentState.copyWith(activeResume: activeResume));
      }
    } catch (e) {
      final errorMessage = _getErrorMessage(e);
      emit(ResumeManagementError(
        message: errorMessage,
        originalError: e,
      ));
    }
  }

  /// Search resumes
  Future<void> _onSearchResumes(
    SearchResumes event,
    Emitter<ResumeManagementState> emit,
  ) async {
    if (state is ResumeManagementLoaded) {
      final currentState = state as ResumeManagementLoaded;
      
      if (event.query.trim().isEmpty) {
        // If query is empty, show all resumes
        emit(currentState.copyWith(
          filteredResumes: currentState.resumes,
          searchQuery: null,
          clearSearch: true,
        ));
        return;
      }

      try {
        // Search in the current resumes list
        final query = event.query.toLowerCase();
        final filteredResumes = currentState.resumes.where((resumeWithCompletion) {
          final resume = resumeWithCompletion.resume;
          return resume.title.toLowerCase().contains(query) ||
                 resume.template.toLowerCase().contains(query);
        }).toList();

        emit(currentState.copyWith(
          filteredResumes: filteredResumes,
          searchQuery: event.query,
        ));
      } catch (e) {
        final errorMessage = _getErrorMessage(e);
        emit(ResumeManagementError(
          message: errorMessage,
          originalError: e,
        ));
      }
    }
  }

  /// Clear search
  Future<void> _onClearSearch(
    ClearSearch event,
    Emitter<ResumeManagementState> emit,
  ) async {
    if (state is ResumeManagementLoaded) {
      final currentState = state as ResumeManagementLoaded;
      emit(currentState.copyWith(
        filteredResumes: currentState.resumes,
        clearSearch: true,
      ));
    }
  }

  /// Filter resumes
  Future<void> _onFilterResumes(
    FilterResumes event,
    Emitter<ResumeManagementState> emit,
  ) async {
    if (state is ResumeManagementLoaded) {
      final currentState = state as ResumeManagementLoaded;
      
      List<ResumeWithCompletion> filteredResumes;
      
      switch (event.filter) {
        case ResumeFilter.all:
          filteredResumes = currentState.resumes;
          break;
        case ResumeFilter.active:
          filteredResumes = currentState.resumes
              .where((r) => r.resume.isActive)
              .toList();
          break;
        case ResumeFilter.inactive:
          filteredResumes = currentState.resumes
              .where((r) => !r.resume.isActive)
              .toList();
          break;
        case ResumeFilter.complete:
          filteredResumes = currentState.resumes
              .where((r) => r.isComplete)
              .toList();
          break;
        case ResumeFilter.incomplete:
          filteredResumes = currentState.resumes
              .where((r) => !r.isComplete)
              .toList();
          break;
        case ResumeFilter.recentlyModified:
          final oneWeekAgo = DateTime.now().subtract(const Duration(days: 7));
          filteredResumes = currentState.resumes
              .where((r) => r.resume.updatedAt.isAfter(oneWeekAgo))
              .toList();
          break;
      }

      // Apply search query if present
      if (currentState.searchQuery != null && currentState.searchQuery!.isNotEmpty) {
        final query = currentState.searchQuery!.toLowerCase();
        filteredResumes = filteredResumes.where((resumeWithCompletion) {
          final resume = resumeWithCompletion.resume;
          return resume.title.toLowerCase().contains(query) ||
                 resume.template.toLowerCase().contains(query);
        }).toList();
      }

      emit(currentState.copyWith(
        filteredResumes: filteredResumes,
        activeFilter: event.filter,
      ));
    }
  }

  /// Clear filters
  Future<void> _onClearFilters(
    ClearFilters event,
    Emitter<ResumeManagementState> emit,
  ) async {
    if (state is ResumeManagementLoaded) {
      final currentState = state as ResumeManagementLoaded;
      
      List<ResumeWithCompletion> filteredResumes = currentState.resumes;
      
      // Apply search query if present
      if (currentState.searchQuery != null && currentState.searchQuery!.isNotEmpty) {
        final query = currentState.searchQuery!.toLowerCase();
        filteredResumes = filteredResumes.where((resumeWithCompletion) {
          final resume = resumeWithCompletion.resume;
          return resume.title.toLowerCase().contains(query) ||
                 resume.template.toLowerCase().contains(query);
        }).toList();
      }

      emit(currentState.copyWith(
        filteredResumes: filteredResumes,
        clearFilter: true,
      ));
    }
  }

  /// Sort resumes
  Future<void> _onSortResumes(
    SortResumes event,
    Emitter<ResumeManagementState> emit,
  ) async {
    if (state is ResumeManagementLoaded) {
      final currentState = state as ResumeManagementLoaded;
      
      final sortedResumes = _sortResumes(
        currentState.resumes,
        event.sortBy,
        event.ascending,
      );
      
      final sortedFilteredResumes = _sortResumes(
        currentState.filteredResumes,
        event.sortBy,
        event.ascending,
      );

      emit(currentState.copyWith(
        resumes: sortedResumes,
        filteredResumes: sortedFilteredResumes,
        sortBy: event.sortBy,
        sortAscending: event.ascending,
      ));
    }
  }

  /// Update resume metadata
  Future<void> _onUpdateResumeMetadata(
    UpdateResumeMetadata event,
    Emitter<ResumeManagementState> emit,
  ) async {
    emit(ResumeManagementUpdating(resumeId: event.resumeId));

    try {
      final existingResume = await _resumeRepository.getResumeById(event.resumeId);
      if (existingResume == null) {
        throw NotFoundException('Resume with ID ${event.resumeId} not found');
      }

      final updatedResume = existingResume.copyWith(
        title: event.title ?? existingResume.title,
        template: event.template ?? existingResume.template,
        updatedAt: DateTime.now(),
      );

      await _resumeRepository.updateResume(updatedResume);

      emit(ResumeManagementUpdated(
        updatedResume: updatedResume,
        message: 'Resume updated successfully',
      ));

      // Reload the resumes list
      add(const LoadResumesWithCompletion());
    } catch (e) {
      final errorMessage = _getErrorMessage(e);
      emit(ResumeManagementError(
        message: errorMessage,
        originalError: e,
      ));
    }
  }

  /// Helper method to sort resumes
  List<ResumeWithCompletion> _sortResumes(
    List<ResumeWithCompletion> resumes,
    ResumeSortCriteria sortBy,
    bool ascending,
  ) {
    final sortedList = List<ResumeWithCompletion>.from(resumes);
    
    sortedList.sort((a, b) {
      int comparison;
      
      switch (sortBy) {
        case ResumeSortCriteria.title:
          comparison = a.resume.title.compareTo(b.resume.title);
          break;
        case ResumeSortCriteria.createdAt:
          comparison = a.resume.createdAt.compareTo(b.resume.createdAt);
          break;
        case ResumeSortCriteria.updatedAt:
          comparison = a.resume.updatedAt.compareTo(b.resume.updatedAt);
          break;
        case ResumeSortCriteria.completionPercentage:
          comparison = a.completionPercentage.compareTo(b.completionPercentage);
          break;
        case ResumeSortCriteria.template:
          comparison = a.resume.template.compareTo(b.resume.template);
          break;
      }
      
      return ascending ? comparison : -comparison;
    });
    
    return sortedList;
  }

  /// Get user-friendly error message from exception
  String _getErrorMessage(dynamic error) {
    if (error is DatabaseException) {
      return 'Failed to access resume data. Please try again.';
    } else if (error is NotFoundException) {
      return 'The requested resume was not found.';
    } else if (error is ValidationException) {
      return 'Invalid resume data. Please check your input.';
    } else {
      return 'An unexpected error occurred. Please try again.';
    }
  }

  /// Get current resumes list
  List<ResumeWithCompletion> get currentResumes {
    if (state is ResumeManagementLoaded) {
      return (state as ResumeManagementLoaded).filteredResumes;
    }
    return [];
  }

  /// Get current active resume
  Resume? get currentActiveResume {
    if (state is ResumeManagementLoaded) {
      return (state as ResumeManagementLoaded).activeResume;
    }
    return null;
  }

  /// Check if search is active
  bool get isSearchActive {
    if (state is ResumeManagementLoaded) {
      final currentState = state as ResumeManagementLoaded;
      return currentState.searchQuery != null && currentState.searchQuery!.isNotEmpty;
    }
    return false;
  }

  /// Check if filter is active
  bool get isFilterActive {
    if (state is ResumeManagementLoaded) {
      final currentState = state as ResumeManagementLoaded;
      return currentState.activeFilter != null && currentState.activeFilter != ResumeFilter.all;
    }
    return false;
  }

  /// Get current search query
  String? get currentSearchQuery {
    if (state is ResumeManagementLoaded) {
      return (state as ResumeManagementLoaded).searchQuery;
    }
    return null;
  }

  /// Get current active filter
  ResumeFilter? get currentActiveFilter {
    if (state is ResumeManagementLoaded) {
      return (state as ResumeManagementLoaded).activeFilter;
    }
    return null;
  }
}