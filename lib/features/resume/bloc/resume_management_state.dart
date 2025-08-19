import 'package:equatable/equatable.dart';
import '../../../shared/models/resume.dart';
import '../../../shared/models/complete_resume.dart';
import 'resume_management_event.dart';

abstract class ResumeManagementState extends Equatable {
  const ResumeManagementState();

  @override
  List<Object?> get props => [];
}

/// Initial state
class ResumeManagementInitial extends ResumeManagementState {
  const ResumeManagementInitial();
}

/// Loading state
class ResumeManagementLoading extends ResumeManagementState {
  const ResumeManagementLoading();
}

/// Loaded state with resume data
class ResumeManagementLoaded extends ResumeManagementState {
  final List<ResumeWithCompletion> resumes;
  final List<ResumeWithCompletion> filteredResumes;
  final String? searchQuery;
  final ResumeFilter? activeFilter;
  final ResumeSortCriteria sortBy;
  final bool sortAscending;
  final Resume? activeResume;

  const ResumeManagementLoaded({
    required this.resumes,
    required this.filteredResumes,
    this.searchQuery,
    this.activeFilter,
    this.sortBy = ResumeSortCriteria.updatedAt,
    this.sortAscending = false, // Default to newest first
    this.activeResume,
  });

  ResumeManagementLoaded copyWith({
    List<ResumeWithCompletion>? resumes,
    List<ResumeWithCompletion>? filteredResumes,
    String? searchQuery,
    ResumeFilter? activeFilter,
    ResumeSortCriteria? sortBy,
    bool? sortAscending,
    Resume? activeResume,
    bool clearSearch = false,
    bool clearFilter = false,
  }) {
    return ResumeManagementLoaded(
      resumes: resumes ?? this.resumes,
      filteredResumes: filteredResumes ?? this.filteredResumes,
      searchQuery: clearSearch ? null : (searchQuery ?? this.searchQuery),
      activeFilter: clearFilter ? null : (activeFilter ?? this.activeFilter),
      sortBy: sortBy ?? this.sortBy,
      sortAscending: sortAscending ?? this.sortAscending,
      activeResume: activeResume ?? this.activeResume,
    );
  }

  @override
  List<Object?> get props => [
        resumes,
        filteredResumes,
        searchQuery,
        activeFilter,
        sortBy,
        sortAscending,
        activeResume,
      ];
}

/// Creating resume state
class ResumeManagementCreating extends ResumeManagementState {
  final String title;
  final String template;

  const ResumeManagementCreating({
    required this.title,
    required this.template,
  });

  @override
  List<Object?> get props => [title, template];
}

/// Resume created successfully
class ResumeManagementCreated extends ResumeManagementState {
  final Resume createdResume;
  final String message;

  const ResumeManagementCreated({
    required this.createdResume,
    required this.message,
  });

  @override
  List<Object?> get props => [createdResume, message];
}

/// Deleting resume state
class ResumeManagementDeleting extends ResumeManagementState {
  final String resumeId;

  const ResumeManagementDeleting({required this.resumeId});

  @override
  List<Object?> get props => [resumeId];
}

/// Resume deleted successfully
class ResumeManagementDeleted extends ResumeManagementState {
  final String resumeId;
  final String message;

  const ResumeManagementDeleted({
    required this.resumeId,
    required this.message,
  });

  @override
  List<Object?> get props => [resumeId, message];
}

/// Duplicating resume state
class ResumeManagementDuplicating extends ResumeManagementState {
  final String resumeId;

  const ResumeManagementDuplicating({required this.resumeId});

  @override
  List<Object?> get props => [resumeId];
}

/// Resume duplicated successfully
class ResumeManagementDuplicated extends ResumeManagementState {
  final CompleteResume duplicatedResume;
  final String message;

  const ResumeManagementDuplicated({
    required this.duplicatedResume,
    required this.message,
  });

  @override
  List<Object?> get props => [duplicatedResume, message];
}

/// Updating resume metadata state
class ResumeManagementUpdating extends ResumeManagementState {
  final String resumeId;

  const ResumeManagementUpdating({required this.resumeId});

  @override
  List<Object?> get props => [resumeId];
}

/// Resume metadata updated successfully
class ResumeManagementUpdated extends ResumeManagementState {
  final Resume updatedResume;
  final String message;

  const ResumeManagementUpdated({
    required this.updatedResume,
    required this.message,
  });

  @override
  List<Object?> get props => [updatedResume, message];
}

/// Error state
class ResumeManagementError extends ResumeManagementState {
  final String message;
  final String? errorCode;
  final dynamic originalError;

  const ResumeManagementError({
    required this.message,
    this.errorCode,
    this.originalError,
  });

  @override
  List<Object?> get props => [message, errorCode, originalError];
}

/// Data class to hold resume with completion information
class ResumeWithCompletion extends Equatable {
  final Resume resume;
  final int completionPercentage;
  final bool isComplete;

  const ResumeWithCompletion({
    required this.resume,
    required this.completionPercentage,
    required this.isComplete,
  });

  factory ResumeWithCompletion.fromMap(Map<String, dynamic> map) {
    return ResumeWithCompletion(
      resume: map['resume'] as Resume,
      completionPercentage: map['completionPercentage'] as int,
      isComplete: map['isComplete'] as bool,
    );
  }

  @override
  List<Object?> get props => [resume, completionPercentage, isComplete];

  @override
  String toString() {
    return 'ResumeWithCompletion(resume: $resume, completionPercentage: $completionPercentage, isComplete: $isComplete)';
  }
}