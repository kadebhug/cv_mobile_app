import 'package:equatable/equatable.dart';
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

abstract class ResumeCreationEvent extends Equatable {
  const ResumeCreationEvent();

  @override
  List<Object?> get props => [];
}

// Initialize resume creation
class InitializeResumeCreation extends ResumeCreationEvent {
  final String? resumeId;
  final String template;

  const InitializeResumeCreation({
    this.resumeId,
    required this.template,
  });

  @override
  List<Object?> get props => [resumeId, template];
}

// Load existing resume
class LoadExistingResume extends ResumeCreationEvent {
  final String resumeId;

  const LoadExistingResume({required this.resumeId});

  @override
  List<Object?> get props => [resumeId];
}

// Update resume metadata
class UpdateResumeMetadata extends ResumeCreationEvent {
  final String title;
  final String template;

  const UpdateResumeMetadata({
    required this.title,
    required this.template,
  });

  @override
  List<Object?> get props => [title, template];
}

// Personal Info Events
class UpdatePersonalInfo extends ResumeCreationEvent {
  final PersonalInfo personalInfo;

  const UpdatePersonalInfo({required this.personalInfo});

  @override
  List<Object?> get props => [personalInfo];
}

// Experience Events
class AddExperience extends ResumeCreationEvent {
  final Experience experience;

  const AddExperience({required this.experience});

  @override
  List<Object?> get props => [experience];
}

class UpdateExperience extends ResumeCreationEvent {
  final int index;
  final Experience experience;

  const UpdateExperience({
    required this.index,
    required this.experience,
  });

  @override
  List<Object?> get props => [index, experience];
}

class RemoveExperience extends ResumeCreationEvent {
  final int index;

  const RemoveExperience({required this.index});

  @override
  List<Object?> get props => [index];
}

class ReorderExperiences extends ResumeCreationEvent {
  final int oldIndex;
  final int newIndex;

  const ReorderExperiences({
    required this.oldIndex,
    required this.newIndex,
  });

  @override
  List<Object?> get props => [oldIndex, newIndex];
}

// Education Events
class AddEducation extends ResumeCreationEvent {
  final Education education;

  const AddEducation({required this.education});

  @override
  List<Object?> get props => [education];
}

class UpdateEducation extends ResumeCreationEvent {
  final int index;
  final Education education;

  const UpdateEducation({
    required this.index,
    required this.education,
  });

  @override
  List<Object?> get props => [index, education];
}

class RemoveEducation extends ResumeCreationEvent {
  final int index;

  const RemoveEducation({required this.index});

  @override
  List<Object?> get props => [index];
}

class ReorderEducation extends ResumeCreationEvent {
  final int oldIndex;
  final int newIndex;

  const ReorderEducation({
    required this.oldIndex,
    required this.newIndex,
  });

  @override
  List<Object?> get props => [oldIndex, newIndex];
}

// Skills Events
class AddSkill extends ResumeCreationEvent {
  final Skill skill;

  const AddSkill({required this.skill});

  @override
  List<Object?> get props => [skill];
}

class UpdateSkill extends ResumeCreationEvent {
  final int index;
  final Skill skill;

  const UpdateSkill({
    required this.index,
    required this.skill,
  });

  @override
  List<Object?> get props => [index, skill];
}

class RemoveSkill extends ResumeCreationEvent {
  final int index;

  const RemoveSkill({required this.index});

  @override
  List<Object?> get props => [index];
}

class ReorderSkills extends ResumeCreationEvent {
  final int oldIndex;
  final int newIndex;

  const ReorderSkills({
    required this.oldIndex,
    required this.newIndex,
  });

  @override
  List<Object?> get props => [oldIndex, newIndex];
}

class UpdateAllSkills extends ResumeCreationEvent {
  final List<Skill> skills;

  const UpdateAllSkills({required this.skills});

  @override
  List<Object?> get props => [skills];
}

// Projects Events
class AddProject extends ResumeCreationEvent {
  final Project project;

  const AddProject({required this.project});

  @override
  List<Object?> get props => [project];
}

class UpdateProject extends ResumeCreationEvent {
  final int index;
  final Project project;

  const UpdateProject({
    required this.index,
    required this.project,
  });

  @override
  List<Object?> get props => [index, project];
}

class RemoveProject extends ResumeCreationEvent {
  final int index;

  const RemoveProject({required this.index});

  @override
  List<Object?> get props => [index];
}

class ReorderProjects extends ResumeCreationEvent {
  final int oldIndex;
  final int newIndex;

  const ReorderProjects({
    required this.oldIndex,
    required this.newIndex,
  });

  @override
  List<Object?> get props => [oldIndex, newIndex];
}

// Certifications Events
class AddCertification extends ResumeCreationEvent {
  final Certification certification;

  const AddCertification({required this.certification});

  @override
  List<Object?> get props => [certification];
}

class UpdateCertification extends ResumeCreationEvent {
  final int index;
  final Certification certification;

  const UpdateCertification({
    required this.index,
    required this.certification,
  });

  @override
  List<Object?> get props => [index, certification];
}

class RemoveCertification extends ResumeCreationEvent {
  final int index;

  const RemoveCertification({required this.index});

  @override
  List<Object?> get props => [index];
}

// Languages Events
class AddLanguage extends ResumeCreationEvent {
  final Language language;

  const AddLanguage({required this.language});

  @override
  List<Object?> get props => [language];
}

class UpdateLanguage extends ResumeCreationEvent {
  final int index;
  final Language language;

  const UpdateLanguage({
    required this.index,
    required this.language,
  });

  @override
  List<Object?> get props => [index, language];
}

class RemoveLanguage extends ResumeCreationEvent {
  final int index;

  const RemoveLanguage({required this.index});

  @override
  List<Object?> get props => [index];
}

// Hobbies Events
class AddHobby extends ResumeCreationEvent {
  final Hobby hobby;

  const AddHobby({required this.hobby});

  @override
  List<Object?> get props => [hobby];
}

class UpdateHobby extends ResumeCreationEvent {
  final int index;
  final Hobby hobby;

  const UpdateHobby({
    required this.index,
    required this.hobby,
  });

  @override
  List<Object?> get props => [index, hobby];
}

class RemoveHobby extends ResumeCreationEvent {
  final int index;

  const RemoveHobby({required this.index});

  @override
  List<Object?> get props => [index];
}

// References Events
class AddReference extends ResumeCreationEvent {
  final Reference reference;

  const AddReference({required this.reference});

  @override
  List<Object?> get props => [reference];
}

class UpdateReference extends ResumeCreationEvent {
  final int index;
  final Reference reference;

  const UpdateReference({
    required this.index,
    required this.reference,
  });

  @override
  List<Object?> get props => [index, reference];
}

class RemoveReference extends ResumeCreationEvent {
  final int index;

  const RemoveReference({required this.index});

  @override
  List<Object?> get props => [index];
}

// Courses Events
class AddCourse extends ResumeCreationEvent {
  final Course course;

  const AddCourse({required this.course});

  @override
  List<Object?> get props => [course];
}

class UpdateCourse extends ResumeCreationEvent {
  final int index;
  final Course course;

  const UpdateCourse({
    required this.index,
    required this.course,
  });

  @override
  List<Object?> get props => [index, course];
}

class RemoveCourse extends ResumeCreationEvent {
  final int index;

  const RemoveCourse({required this.index});

  @override
  List<Object?> get props => [index];
}

// Websites & Socials Events
class AddWebsiteSocial extends ResumeCreationEvent {
  final WebsiteSocial websiteSocial;

  const AddWebsiteSocial({required this.websiteSocial});

  @override
  List<Object?> get props => [websiteSocial];
}

class UpdateWebsiteSocial extends ResumeCreationEvent {
  final int index;
  final WebsiteSocial websiteSocial;

  const UpdateWebsiteSocial({
    required this.index,
    required this.websiteSocial,
  });

  @override
  List<Object?> get props => [index, websiteSocial];
}

class RemoveWebsiteSocial extends ResumeCreationEvent {
  final int index;

  const RemoveWebsiteSocial({required this.index});

  @override
  List<Object?> get props => [index];
}

// Custom Sections Events
class AddCustomSection extends ResumeCreationEvent {
  final CustomSection customSection;

  const AddCustomSection({required this.customSection});

  @override
  List<Object?> get props => [customSection];
}

class UpdateCustomSection extends ResumeCreationEvent {
  final int index;
  final CustomSection customSection;

  const UpdateCustomSection({
    required this.index,
    required this.customSection,
  });

  @override
  List<Object?> get props => [index, customSection];
}

class RemoveCustomSection extends ResumeCreationEvent {
  final int index;

  const RemoveCustomSection({required this.index});

  @override
  List<Object?> get props => [index];
}

// Save and Reset Events
class SaveResume extends ResumeCreationEvent {
  final bool? isAutoSave;
  
  const SaveResume({this.isAutoSave});
  
  @override
  List<Object?> get props => [isAutoSave];
}

class ResetResumeCreation extends ResumeCreationEvent {
  const ResetResumeCreation();
}

class ClearResumeCreation extends ResumeCreationEvent {
  const ClearResumeCreation();
}



