import 'package:equatable/equatable.dart';
import '../../../shared/models/resume.dart';

abstract class ResumeManagementEvent extends Equatable {
  const ResumeManagementEvent();

  @override
  List<Object?> get props => [];
}

/// Load all resumes for the dashboard
class LoadResumes extends ResumeManagementEvent {
  const LoadResumes();
}

/// Refresh the resume list
class RefreshResumes extends ResumeManagementEvent {
  const RefreshResumes();
}

/// Create a new resume
class CreateNewResume extends ResumeManagementEvent {
  final String title;
  final String template;

  const CreateNewResume({
    required this.title,
    required this.template,
  });

  @override
  List<Object?> get props => [title, template];
}

/// Delete a resume
class DeleteResume extends ResumeManagementEvent {
  final String resumeId;

  const DeleteResume({required this.resumeId});

  @override
  List<Object?> get props => [resumeId];
}

/// Duplicate a resume
class DuplicateResume extends ResumeManagementEvent {
  final String resumeId;

  const DuplicateResume({required this.resumeId});

  @override
  List<Object?> get props => [resumeId];
}

/// Set a resume as active
class SetActiveResume extends ResumeManagementEvent {
  final String resumeId;

  const SetActiveResume({required this.resumeId});

  @override
  List<Object?> get props => [resumeId];
}

/// Search resumes by query
class SearchResumes extends ResumeManagementEvent {
  final String query;

  const SearchResumes({required this.query});

  @override
  List<Object?> get props => [query];
}

/// Clear search and show all resumes
class ClearSearch extends ResumeManagementEvent {
  const ClearSearch();
}

/// Filter resumes by criteria
class FilterResumes extends ResumeManagementEvent {
  final ResumeFilter filter;

  const FilterResumes({required this.filter});

  @override
  List<Object?> get props => [filter];
}

/// Clear all filters
class ClearFilters extends ResumeManagementEvent {
  const ClearFilters();
}

/// Sort resumes by criteria
class SortResumes extends ResumeManagementEvent {
  final ResumeSortCriteria sortBy;
  final bool ascending;

  const SortResumes({
    required this.sortBy,
    this.ascending = true,
  });

  @override
  List<Object?> get props => [sortBy, ascending];
}

/// Update resume metadata (title, template)
class UpdateResumeMetadata extends ResumeManagementEvent {
  final String resumeId;
  final String? title;
  final String? template;

  const UpdateResumeMetadata({
    required this.resumeId,
    this.title,
    this.template,
  });

  @override
  List<Object?> get props => [resumeId, title, template];
}

/// Load resumes with completion data
class LoadResumesWithCompletion extends ResumeManagementEvent {
  const LoadResumesWithCompletion();
}

/// Enum for resume filter criteria
enum ResumeFilter {
  all,
  active,
  inactive,
  complete,
  incomplete,
  recentlyModified,
}

/// Enum for resume sort criteria
enum ResumeSortCriteria {
  title,
  createdAt,
  updatedAt,
  completionPercentage,
  template,
}