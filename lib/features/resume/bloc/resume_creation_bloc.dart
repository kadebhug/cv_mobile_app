import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import 'resume_creation_event.dart';
import 'resume_creation_state.dart';
import '../../../shared/models/complete_resume.dart';
import '../../../shared/models/resume.dart';
import '../../../shared/models/personal_info.dart';
import '../../../shared/models/experience.dart';
import '../../../shared/models/education.dart';
import '../../../shared/models/skill.dart';
import '../../../shared/models/project.dart';
import '../../../shared/models/certification.dart';
import '../../../shared/models/language.dart';
import '../../../shared/models/hobby.dart';
import '../../../shared/models/reference.dart';
import '../../../shared/models/course.dart';
import '../../../shared/models/website_social.dart';
import '../../../shared/models/custom_section.dart';
import '../../../shared/repositories/resume_repository.dart';
import '../../../shared/services/validation_service.dart';
import '../../../shared/exceptions/app_exceptions.dart';

class ResumeCreationBloc extends Bloc<ResumeCreationEvent, ResumeCreationState> {
  final ResumeRepository _resumeRepository;
  final ValidationService _validationService;

  Timer? _autoSaveTimer;
  static const Duration _autoSaveDelay = Duration(seconds: 3);

  ResumeCreationBloc({
    required ResumeRepository resumeRepository,
    required ValidationService validationService,
  })  : _resumeRepository = resumeRepository,
        _validationService = validationService,
        super(const ResumeCreationInitial()) {
    on<InitializeResumeCreation>(_onInitializeResumeCreation);
    on<LoadExistingResume>(_onLoadExistingResume);
    on<UpdateResumeMetadata>(_onUpdateResumeMetadata);
    on<UpdatePersonalInfo>(_onUpdatePersonalInfo);
    on<AddExperience>(_onAddExperience);
    on<UpdateExperience>(_onUpdateExperience);
    on<RemoveExperience>(_onRemoveExperience);
    on<ReorderExperiences>(_onReorderExperiences);
    on<AddEducation>(_onAddEducation);
    on<UpdateEducation>(_onUpdateEducation);
    on<RemoveEducation>(_onRemoveEducation);
    on<ReorderEducation>(_onReorderEducation);
    on<AddSkill>(_onAddSkill);
    on<UpdateSkill>(_onUpdateSkill);
    on<RemoveSkill>(_onRemoveSkill);
    on<ReorderSkills>(_onReorderSkills);
    on<UpdateAllSkills>(_onUpdateAllSkills);
    on<AddProject>(_onAddProject);
    on<UpdateProject>(_onUpdateProject);
    on<RemoveProject>(_onRemoveProject);
    on<ReorderProjects>(_onReorderProjects);
    on<AddCertification>(_onAddCertification);
    on<UpdateCertification>(_onUpdateCertification);
    on<RemoveCertification>(_onRemoveCertification);
    on<AddLanguage>(_onAddLanguage);
    on<UpdateLanguage>(_onUpdateLanguage);
    on<RemoveLanguage>(_onRemoveLanguage);
    on<AddHobby>(_onAddHobby);
    on<UpdateHobby>(_onUpdateHobby);
    on<RemoveHobby>(_onRemoveHobby);
    on<AddReference>(_onAddReference);
    on<UpdateReference>(_onUpdateReference);
    on<RemoveReference>(_onRemoveReference);
    on<AddCourse>(_onAddCourse);
    on<UpdateCourse>(_onUpdateCourse);
    on<RemoveCourse>(_onRemoveCourse);
    on<AddWebsiteSocial>(_onAddWebsiteSocial);
    on<UpdateWebsiteSocial>(_onUpdateWebsiteSocial);
    on<RemoveWebsiteSocial>(_onRemoveWebsiteSocial);
    on<AddCustomSection>(_onAddCustomSection);
    on<UpdateCustomSection>(_onUpdateCustomSection);
    on<RemoveCustomSection>(_onRemoveCustomSection);
    on<SaveResume>(_onSaveResume);
    on<ResetResumeCreation>(_onResetResumeCreation);
    on<ClearResumeCreation>(_onClearResumeCreation);
  }

  @override
  Future<void> close() {
    _autoSaveTimer?.cancel();
    return super.close();
  }

  // Initialize resume creation
  Future<void> _onInitializeResumeCreation(
    InitializeResumeCreation event,
    Emitter<ResumeCreationState> emit,
  ) async {
    emit(const ResumeCreationLoading());

    try {
      final now = DateTime.now();
      final resume = Resume(
        id: event.resumeId ?? const Uuid().v4(),
        title: 'Untitled Resume',
        template: event.template,
        createdAt: now,
        updatedAt: now,
        isActive: true,
      );

      final completeResume = CompleteResume(resume: resume);
      emit(ResumeCreationLoaded(completeResume: completeResume));
    } catch (e) {
      emit(ResumeCreationError(message: 'Failed to initialize resume: $e'));
    }
  }

  // Load existing resume
  Future<void> _onLoadExistingResume(
    LoadExistingResume event,
    Emitter<ResumeCreationState> emit,
  ) async {
    emit(const ResumeCreationLoading());

    try {
      final completeResume = await _resumeRepository.getCompleteResume(event.resumeId);
      if (completeResume == null) {
        emit(const ResumeCreationError(message: 'Resume not found'));
        return;
      }

      emit(ResumeCreationLoaded(completeResume: completeResume));
    } catch (e) {
      final errorMessage = _getErrorMessage(e);
      emit(ResumeCreationError(message: errorMessage));
    }
  }

  // Update resume metadata
  Future<void> _onUpdateResumeMetadata(
    UpdateResumeMetadata event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedResume = currentState.completeResume.resume.copyWith(
        title: event.title,
        template: event.template,
        updatedAt: DateTime.now(),
      );

      final updatedCompleteResume = currentState.completeResume.copyWith(
        resume: updatedResume,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  // Update personal info
  Future<void> _onUpdatePersonalInfo(
    UpdatePersonalInfo event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedCompleteResume = currentState.completeResume.copyWith(
        personalInfo: event.personalInfo,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  // Experience methods
  Future<void> _onAddExperience(
    AddExperience event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedExperiences = [...currentState.completeResume.experiences, event.experience];
      final updatedCompleteResume = currentState.completeResume.copyWith(
        experiences: updatedExperiences,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  Future<void> _onUpdateExperience(
    UpdateExperience event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedExperiences = List<Experience>.from(currentState.completeResume.experiences);
      updatedExperiences[event.index] = event.experience;
      
      final updatedCompleteResume = currentState.completeResume.copyWith(
        experiences: updatedExperiences,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  Future<void> _onRemoveExperience(
    RemoveExperience event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedExperiences = List<Experience>.from(currentState.completeResume.experiences);
      updatedExperiences.removeAt(event.index);
      
      final updatedCompleteResume = currentState.completeResume.copyWith(
        experiences: updatedExperiences,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  // Education methods
  Future<void> _onAddEducation(
    AddEducation event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedEducation = [...currentState.completeResume.education, event.education];
      final updatedCompleteResume = currentState.completeResume.copyWith(
        education: updatedEducation,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  Future<void> _onUpdateEducation(
    UpdateEducation event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedEducation = List<Education>.from(currentState.completeResume.education);
      updatedEducation[event.index] = event.education;
      
      final updatedCompleteResume = currentState.completeResume.copyWith(
        education: updatedEducation,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  Future<void> _onRemoveEducation(
    RemoveEducation event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedEducation = List<Education>.from(currentState.completeResume.education);
      updatedEducation.removeAt(event.index);
      
      final updatedCompleteResume = currentState.completeResume.copyWith(
        education: updatedEducation,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  // Skills methods
  Future<void> _onAddSkill(
    AddSkill event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedSkills = [...currentState.completeResume.skills, event.skill];
      final updatedCompleteResume = currentState.completeResume.copyWith(
        skills: updatedSkills,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  Future<void> _onUpdateSkill(
    UpdateSkill event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedSkills = List<Skill>.from(currentState.completeResume.skills);
      updatedSkills[event.index] = event.skill;
      
      final updatedCompleteResume = currentState.completeResume.copyWith(
        skills: updatedSkills,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  Future<void> _onRemoveSkill(
    RemoveSkill event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedSkills = List<Skill>.from(currentState.completeResume.skills);
      updatedSkills.removeAt(event.index);
      
      final updatedCompleteResume = currentState.completeResume.copyWith(
        skills: updatedSkills,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  // Save resume
  Future<void> _onSaveResume(
    SaveResume event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      
      // Check if this is an auto-save or manual save
      final isAutoSave = event.isAutoSave ?? false;
      
      if (isAutoSave) {
        emit(ResumeCreationAutoSaving(completeResume: currentState.completeResume));
      } else {
        emit(ResumeCreationSaving(completeResume: currentState.completeResume));
      }

      try {
        // Validate resume before saving
        final validationResult = _validationService.validateCompleteResume(currentState.completeResume);
        
        // For manual saves, require full validation
        if (!isAutoSave && validationResult.hasErrors) {
          emit(ResumeCreationValidationError(
            completeResume: currentState.completeResume,
            validationErrors: validationResult.fieldErrors,
          ));
          return;
        }

        // Update the resume's updatedAt timestamp
        final updatedResume = currentState.completeResume.resume.copyWith(
          updatedAt: DateTime.now(),
        );
        final updatedCompleteResume = currentState.completeResume.copyWith(
          resume: updatedResume,
        );

        // Save to repository
        await _resumeRepository.saveResume(updatedCompleteResume);

        if (isAutoSave) {
          emit(ResumeCreationAutoSaved(completeResume: updatedCompleteResume));
          // After auto-save, return to loaded state
          emit(ResumeCreationLoaded(
            completeResume: updatedCompleteResume,
            isDirty: false,
          ));
        } else {
          emit(ResumeCreationSaved(
            completeResume: updatedCompleteResume,
            message: 'Resume saved successfully',
          ));
          // After manual save, return to loaded state
          emit(ResumeCreationLoaded(
            completeResume: updatedCompleteResume,
            isDirty: false,
          ));
        }
      } catch (e) {
        final errorMessage = _getErrorMessage(e);
        emit(ResumeCreationError(
          message: errorMessage,
          completeResume: currentState.completeResume,
        ));
      }
    }
  }

  // Reset resume creation
  Future<void> _onResetResumeCreation(
    ResetResumeCreation event,
    Emitter<ResumeCreationState> emit,
  ) async {
    emit(const ResumeCreationInitial());
  }

  // Clear resume creation
  Future<void> _onClearResumeCreation(
    ClearResumeCreation event,
    Emitter<ResumeCreationState> emit,
  ) async {
    _autoSaveTimer?.cancel();
    emit(const ResumeCreationInitial());
  }

  // Helper methods
  void _scheduleAutoSave() {
    _autoSaveTimer?.cancel();
    _autoSaveTimer = Timer(_autoSaveDelay, () {
      if (state is ResumeCreationLoaded) {
        final currentState = state as ResumeCreationLoaded;
        if (currentState.isDirty) {
          add(const SaveResume(isAutoSave: true));
        }
      }
    });
  }

  /// Get user-friendly error message from exception
  String _getErrorMessage(dynamic error) {
    if (error is DatabaseException) {
      return 'Failed to save your data. Please try again.';
    } else if (error is ValidationException) {
      return 'Please fix the highlighted errors and try again.';
    } else if (error is NotFoundException) {
      return 'The requested resume was not found.';
    } else {
      return 'An unexpected error occurred. Please try again.';
    }
  }

  /// Validate specific field and return validation result
  ValidationResult validateField(String fieldType, dynamic value) {
    switch (fieldType) {
      case 'personalInfo':
        if (value is PersonalInfo) {
          return _validationService.validatePersonalInfo(value);
        }
        break;
      case 'experience':
        if (value is Experience) {
          return _validationService.validateExperience(value);
        }
        break;
      case 'education':
        if (value is Education) {
          return _validationService.validateEducation(value);
        }
        break;
      case 'skill':
        if (value is Skill) {
          return _validationService.validateSkill(value);
        }
        break;
    }
    return const ValidationResult();
  }

  /// Get completion percentage for the current resume
  int getCompletionPercentage() {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      return currentState.completeResume.completionPercentage;
    }
    return 0;
  }

  /// Check if the resume has unsaved changes
  bool get hasUnsavedChanges {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      return currentState.isDirty;
    }
    return false;
  }

  // Reorder methods
  Future<void> _onReorderExperiences(
    ReorderExperiences event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedExperiences = List<Experience>.from(currentState.completeResume.experiences);
      
      final item = updatedExperiences.removeAt(event.oldIndex);
      updatedExperiences.insert(event.newIndex, item);
      
      // Update order indices
      for (int i = 0; i < updatedExperiences.length; i++) {
        updatedExperiences[i] = updatedExperiences[i].copyWith(orderIndex: i);
      }
      
      final updatedCompleteResume = currentState.completeResume.copyWith(
        experiences: updatedExperiences,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  Future<void> _onReorderEducation(
    ReorderEducation event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedEducation = List<Education>.from(currentState.completeResume.education);
      
      final item = updatedEducation.removeAt(event.oldIndex);
      updatedEducation.insert(event.newIndex, item);
      
      // Update order indices
      for (int i = 0; i < updatedEducation.length; i++) {
        updatedEducation[i] = updatedEducation[i].copyWith(orderIndex: i);
      }
      
      final updatedCompleteResume = currentState.completeResume.copyWith(
        education: updatedEducation,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  Future<void> _onReorderSkills(
    ReorderSkills event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedSkills = List<Skill>.from(currentState.completeResume.skills);
      
      final item = updatedSkills.removeAt(event.oldIndex);
      updatedSkills.insert(event.newIndex, item);
      
      // Update order indices
      for (int i = 0; i < updatedSkills.length; i++) {
        updatedSkills[i] = updatedSkills[i].copyWith(orderIndex: i);
      }
      
      final updatedCompleteResume = currentState.completeResume.copyWith(
        skills: updatedSkills,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  Future<void> _onUpdateAllSkills(
    UpdateAllSkills event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedCompleteResume = currentState.completeResume.copyWith(
        skills: event.skills,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  // Project methods
  Future<void> _onAddProject(
    AddProject event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedProjects = [...currentState.completeResume.projects, event.project];
      final updatedCompleteResume = currentState.completeResume.copyWith(
        projects: updatedProjects,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  Future<void> _onUpdateProject(
    UpdateProject event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedProjects = List<Project>.from(currentState.completeResume.projects);
      updatedProjects[event.index] = event.project;
      
      final updatedCompleteResume = currentState.completeResume.copyWith(
        projects: updatedProjects,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  Future<void> _onRemoveProject(
    RemoveProject event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedProjects = List<Project>.from(currentState.completeResume.projects);
      updatedProjects.removeAt(event.index);
      
      final updatedCompleteResume = currentState.completeResume.copyWith(
        projects: updatedProjects,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  Future<void> _onReorderProjects(
    ReorderProjects event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedProjects = List<Project>.from(currentState.completeResume.projects);
      
      final item = updatedProjects.removeAt(event.oldIndex);
      updatedProjects.insert(event.newIndex, item);
      
      // Update order indices
      for (int i = 0; i < updatedProjects.length; i++) {
        updatedProjects[i] = updatedProjects[i].copyWith(orderIndex: i);
      }
      
      final updatedCompleteResume = currentState.completeResume.copyWith(
        projects: updatedProjects,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  // Certification methods
  Future<void> _onAddCertification(
    AddCertification event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedCertifications = [...currentState.completeResume.certifications, event.certification];
      final updatedCompleteResume = currentState.completeResume.copyWith(
        certifications: updatedCertifications,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  Future<void> _onUpdateCertification(
    UpdateCertification event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedCertifications = List<Certification>.from(currentState.completeResume.certifications);
      updatedCertifications[event.index] = event.certification;
      
      final updatedCompleteResume = currentState.completeResume.copyWith(
        certifications: updatedCertifications,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  Future<void> _onRemoveCertification(
    RemoveCertification event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedCertifications = List<Certification>.from(currentState.completeResume.certifications);
      updatedCertifications.removeAt(event.index);
      
      final updatedCompleteResume = currentState.completeResume.copyWith(
        certifications: updatedCertifications,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  // Language methods
  Future<void> _onAddLanguage(
    AddLanguage event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedLanguages = [...currentState.completeResume.languages, event.language];
      final updatedCompleteResume = currentState.completeResume.copyWith(
        languages: updatedLanguages,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  Future<void> _onUpdateLanguage(
    UpdateLanguage event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedLanguages = List<Language>.from(currentState.completeResume.languages);
      updatedLanguages[event.index] = event.language;
      
      final updatedCompleteResume = currentState.completeResume.copyWith(
        languages: updatedLanguages,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  Future<void> _onRemoveLanguage(
    RemoveLanguage event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedLanguages = List<Language>.from(currentState.completeResume.languages);
      updatedLanguages.removeAt(event.index);
      
      final updatedCompleteResume = currentState.completeResume.copyWith(
        languages: updatedLanguages,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  // Hobby methods
  Future<void> _onAddHobby(
    AddHobby event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedHobbies = [...currentState.completeResume.hobbies, event.hobby];
      final updatedCompleteResume = currentState.completeResume.copyWith(
        hobbies: updatedHobbies,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  Future<void> _onUpdateHobby(
    UpdateHobby event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedHobbies = List<Hobby>.from(currentState.completeResume.hobbies);
      updatedHobbies[event.index] = event.hobby;
      
      final updatedCompleteResume = currentState.completeResume.copyWith(
        hobbies: updatedHobbies,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  Future<void> _onRemoveHobby(
    RemoveHobby event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedHobbies = List<Hobby>.from(currentState.completeResume.hobbies);
      updatedHobbies.removeAt(event.index);
      
      final updatedCompleteResume = currentState.completeResume.copyWith(
        hobbies: updatedHobbies,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  // Reference methods
  Future<void> _onAddReference(
    AddReference event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedReferences = [...currentState.completeResume.references, event.reference];
      final updatedCompleteResume = currentState.completeResume.copyWith(
        references: updatedReferences,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  Future<void> _onUpdateReference(
    UpdateReference event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedReferences = List<Reference>.from(currentState.completeResume.references);
      updatedReferences[event.index] = event.reference;
      
      final updatedCompleteResume = currentState.completeResume.copyWith(
        references: updatedReferences,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  Future<void> _onRemoveReference(
    RemoveReference event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedReferences = List<Reference>.from(currentState.completeResume.references);
      updatedReferences.removeAt(event.index);
      
      final updatedCompleteResume = currentState.completeResume.copyWith(
        references: updatedReferences,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  // Course methods
  Future<void> _onAddCourse(
    AddCourse event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedCourses = [...currentState.completeResume.courses, event.course];
      final updatedCompleteResume = currentState.completeResume.copyWith(
        courses: updatedCourses,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  Future<void> _onUpdateCourse(
    UpdateCourse event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedCourses = List<Course>.from(currentState.completeResume.courses);
      updatedCourses[event.index] = event.course;
      
      final updatedCompleteResume = currentState.completeResume.copyWith(
        courses: updatedCourses,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  Future<void> _onRemoveCourse(
    RemoveCourse event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedCourses = List<Course>.from(currentState.completeResume.courses);
      updatedCourses.removeAt(event.index);
      
      final updatedCompleteResume = currentState.completeResume.copyWith(
        courses: updatedCourses,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  // Website/Social methods
  Future<void> _onAddWebsiteSocial(
    AddWebsiteSocial event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedWebsitesSocials = [...currentState.completeResume.websitesSocials, event.websiteSocial];
      final updatedCompleteResume = currentState.completeResume.copyWith(
        websitesSocials: updatedWebsitesSocials,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  Future<void> _onUpdateWebsiteSocial(
    UpdateWebsiteSocial event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedWebsitesSocials = List<WebsiteSocial>.from(currentState.completeResume.websitesSocials);
      updatedWebsitesSocials[event.index] = event.websiteSocial;
      
      final updatedCompleteResume = currentState.completeResume.copyWith(
        websitesSocials: updatedWebsitesSocials,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  Future<void> _onRemoveWebsiteSocial(
    RemoveWebsiteSocial event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedWebsitesSocials = List<WebsiteSocial>.from(currentState.completeResume.websitesSocials);
      updatedWebsitesSocials.removeAt(event.index);
      
      final updatedCompleteResume = currentState.completeResume.copyWith(
        websitesSocials: updatedWebsitesSocials,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  // Custom Section methods
  Future<void> _onAddCustomSection(
    AddCustomSection event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedCustomSections = [...currentState.completeResume.customSections, event.customSection];
      final updatedCompleteResume = currentState.completeResume.copyWith(
        customSections: updatedCustomSections,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  Future<void> _onUpdateCustomSection(
    UpdateCustomSection event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedCustomSections = List<CustomSection>.from(currentState.completeResume.customSections);
      updatedCustomSections[event.index] = event.customSection;
      
      final updatedCompleteResume = currentState.completeResume.copyWith(
        customSections: updatedCustomSections,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }

  Future<void> _onRemoveCustomSection(
    RemoveCustomSection event,
    Emitter<ResumeCreationState> emit,
  ) async {
    if (state is ResumeCreationLoaded) {
      final currentState = state as ResumeCreationLoaded;
      final updatedCustomSections = List<CustomSection>.from(currentState.completeResume.customSections);
      updatedCustomSections.removeAt(event.index);
      
      final updatedCompleteResume = currentState.completeResume.copyWith(
        customSections: updatedCustomSections,
      );

      emit(currentState.copyWith(
        completeResume: updatedCompleteResume,
        isDirty: true,
      ));

      _scheduleAutoSave();
    }
  }
}
