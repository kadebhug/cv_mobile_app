import 'package:equatable/equatable.dart';
import '../../../shared/models/complete_resume.dart';

abstract class ResumeCreationState extends Equatable {
  const ResumeCreationState();

  @override
  List<Object?> get props => [];
}

// Initial state
class ResumeCreationInitial extends ResumeCreationState {
  const ResumeCreationInitial();
}

// Loading state
class ResumeCreationLoading extends ResumeCreationState {
  const ResumeCreationLoading();
}

// Loaded state with resume data
class ResumeCreationLoaded extends ResumeCreationState {
  final CompleteResume completeResume;
  final bool isDirty; // Track if there are unsaved changes
  final String? errorMessage;

  const ResumeCreationLoaded({
    required this.completeResume,
    this.isDirty = false,
    this.errorMessage,
  });

  ResumeCreationLoaded copyWith({
    CompleteResume? completeResume,
    bool? isDirty,
    String? errorMessage,
    bool clearError = false,
  }) {
    return ResumeCreationLoaded(
      completeResume: completeResume ?? this.completeResume,
      isDirty: isDirty ?? this.isDirty,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [completeResume, isDirty, errorMessage];
}

// Saving state
class ResumeCreationSaving extends ResumeCreationState {
  final CompleteResume completeResume;

  const ResumeCreationSaving({required this.completeResume});

  @override
  List<Object?> get props => [completeResume];
}

// Saved state
class ResumeCreationSaved extends ResumeCreationState {
  final CompleteResume completeResume;
  final String message;

  const ResumeCreationSaved({
    required this.completeResume,
    required this.message,
  });

  @override
  List<Object?> get props => [completeResume, message];
}

// Error state
class ResumeCreationError extends ResumeCreationState {
  final String message;
  final CompleteResume? completeResume;

  const ResumeCreationError({
    required this.message,
    this.completeResume,
  });

  @override
  List<Object?> get props => [message, completeResume];
}

// Validation error state
class ResumeCreationValidationError extends ResumeCreationState {
  final CompleteResume completeResume;
  final Map<String, List<String>> validationErrors;

  const ResumeCreationValidationError({
    required this.completeResume,
    required this.validationErrors,
  });

  @override
  List<Object?> get props => [completeResume, validationErrors];
}

// Auto-save state
class ResumeCreationAutoSaving extends ResumeCreationState {
  final CompleteResume completeResume;

  const ResumeCreationAutoSaving({required this.completeResume});

  @override
  List<Object?> get props => [completeResume];
}

// Auto-saved state
class ResumeCreationAutoSaved extends ResumeCreationState {
  final CompleteResume completeResume;

  const ResumeCreationAutoSaved({required this.completeResume});

  @override
  List<Object?> get props => [completeResume];
}



