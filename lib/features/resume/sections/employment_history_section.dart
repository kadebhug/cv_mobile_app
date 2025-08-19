import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import '../../../shared/models/experience.dart';
import '../../../shared/services/validation_service.dart';
import '../bloc/resume_creation_bloc.dart';
import '../bloc/resume_creation_event.dart';
import '../bloc/resume_creation_state.dart';
import '../../../shared/widgets/form/form_field_builder.dart';

class EmploymentHistorySection extends StatefulWidget {
  const EmploymentHistorySection({super.key});

  @override
  State<EmploymentHistorySection> createState() => _EmploymentHistorySectionState();
}

class _EmploymentHistorySectionState extends State<EmploymentHistorySection> {
  final ValidationService _validationService = ValidationService();
  final Map<String, Map<String, String?>> _validationErrors = {};
  final Map<String, bool> _expandedEntries = {};

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ResumeCreationBloc, ResumeCreationState>(
      builder: (context, state) {
        if (state is ResumeCreationLoaded) {
          final experiences = state.completeResume.experiences;
          
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionHeader(context),
              const SizedBox(height: 16),
              if (experiences.isEmpty)
                _buildEmptyState(context)
              else
                _buildExperiencesList(context, experiences),
            ],
          );
        }
        
        return const Center(child: CircularProgressIndicator());
      },
    );
  }

  Widget _buildSectionHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'Employment History',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        IconButton(
          onPressed: () => _addNewExperience(context),
          icon: const Icon(Icons.add_circle_outline),
          color: const Color(0xFF8B5CF6),
        ),
      ],
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: const Center(
        child: Column(
          children: [
            Text(
              'No employment history added yet.\nClick the + button to add your first entry.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExperiencesList(BuildContext context, List<Experience> experiences) {
    return ReorderableListView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      onReorder: (oldIndex, newIndex) => _reorderExperiences(context, oldIndex, newIndex),
      buildDefaultDragHandles: false,
      children: experiences.asMap().entries.map((entry) {
        final index = entry.key;
        final experience = entry.value;
        return _buildExperienceCard(context, experience, index);
      }).toList(),
    );
  }

  Widget _buildExperienceCard(BuildContext context, Experience experience, int index) {
    final isExpanded = _expandedEntries[experience.id] ?? false;
    final hasErrors = _validationErrors[experience.id]?.isNotEmpty ?? false;
    
    return Card(
      key: ValueKey(experience.id),
      margin: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: hasErrors ? Colors.red[50] : Colors.grey[50],
          borderRadius: BorderRadius.circular(8),
          border: hasErrors ? Border.all(color: Colors.red[300]!) : null,
        ),
        child: Column(
          children: [
            Row(
              children: [
                ReorderableDragStartListener(
                  index: index,
                  child: const Icon(
                    Icons.drag_handle,
                    color: Colors.grey,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        experience.jobTitle.isNotEmpty 
                            ? experience.jobTitle 
                            : 'Employment ${index + 1}',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      if (experience.companyName.isNotEmpty)
                        Text(
                          experience.companyName,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      if (hasErrors)
                        Text(
                          'Please fix validation errors',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.red[600],
                          ),
                        ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => _toggleExpanded(experience.id),
                  icon: Icon(
                    isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                    color: Colors.grey[600],
                  ),
                  iconSize: 24,
                ),
                IconButton(
                  onPressed: () => _removeExperience(context, index),
                  icon: const Icon(Icons.delete_outline),
                  color: Colors.red,
                  iconSize: 20,
                ),
              ],
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              child: isExpanded
                  ? Column(
                      children: [
                        const SizedBox(height: 12),
                        _buildExperienceForm(context, experience, index),
                      ],
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExperienceForm(BuildContext context, Experience experience, int index) {
    final errors = _validationErrors[experience.id] ?? {};
    
    return Column(
      children: [
        // Job Title
        CustomFormFieldBuilder.buildTextField(
          'Job Title *',
          experience.jobTitle,
          (value) => _updateExperienceField(context, experience, index, 'jobTitle', value),
          errorText: errors['jobTitle'],
          onChangedCallback: (value) => _validateField(experience.id, 'jobTitle', value),
        ),
        const SizedBox(height: 12),
        
        // Company Name
        CustomFormFieldBuilder.buildTextField(
          'Company *',
          experience.companyName,
          (value) => _updateExperienceField(context, experience, index, 'companyName', value),
          errorText: errors['companyName'],
          onChangedCallback: (value) => _validateField(experience.id, 'companyName', value),
        ),
        const SizedBox(height: 12),
        
        // Location
        CustomFormFieldBuilder.buildTextField(
          'Location *',
          experience.location,
          (value) => _updateExperienceField(context, experience, index, 'location', value),
          errorText: errors['location'],
          onChangedCallback: (value) => _validateField(experience.id, 'location', value),
        ),
        const SizedBox(height: 12),
        
        // Employment Period
        Row(
          children: [
            Expanded(
              child: CustomFormFieldBuilder.buildDateField(
                context,
                'Start Date *',
                experience.startDate.toIso8601String().split('T')[0],
                (value) => _updateExperienceField(context, experience, index, 'startDate', value),
                {},
                'startDate',
                errorText: errors['startDate'],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomFormFieldBuilder.buildDateField(
                    context,
                    'End Date',
                    experience.isCurrent ? 'Present' : (experience.endDate?.toIso8601String().split('T')[0] ?? ''),
                    (value) => _updateExperienceField(context, experience, index, 'endDate', value),
                    {'isCurrent': experience.isCurrent},
                    'endDate',
                    allowCurrentToggle: true,
                    currentToggleLabel: 'Currently work here',
                    errorText: errors['endDate'],
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        
        // Description
        CustomFormFieldBuilder.buildTextField(
          'Description *',
          experience.description,
          (value) => _updateExperienceField(context, experience, index, 'description', value),
          hint: 'Describe your responsibilities and achievements...',
          maxLines: 4,
          errorText: errors['description'],
          onChangedCallback: (value) => _validateField(experience.id, 'description', value),
        ),
        
        // Character count for description
        if (experience.description.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  '${experience.description.length}/2000',
                  style: TextStyle(
                    fontSize: 12,
                    color: experience.description.length > 2000 ? Colors.red : Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  void _addNewExperience(BuildContext context) {
    final resumeBloc = context.read<ResumeCreationBloc>();
    final state = resumeBloc.state;
    
    if (state is ResumeCreationLoaded) {
      final newExperience = Experience(
        id: const Uuid().v4(),
        resumeId: state.completeResume.resume.id,
        companyName: '',
        jobTitle: '',
        location: '',
        startDate: DateTime.now(),
        endDate: null,
        isCurrent: false,
        description: '',
        orderIndex: state.completeResume.experiences.length,
      );
      
      resumeBloc.add(AddExperience(experience: newExperience));
      
      // Expand the new entry
      setState(() {
        _expandedEntries[newExperience.id] = true;
      });
    }
  }

  void _removeExperience(BuildContext context, int index) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Remove Experience'),
          content: const Text('Are you sure you want to remove this work experience?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                context.read<ResumeCreationBloc>().add(RemoveExperience(index: index));
                
                // Clean up validation errors and expanded state
                final state = context.read<ResumeCreationBloc>().state;
                if (state is ResumeCreationLoaded && index < state.completeResume.experiences.length) {
                  final experienceId = state.completeResume.experiences[index].id;
                  setState(() {
                    _validationErrors.remove(experienceId);
                    _expandedEntries.remove(experienceId);
                  });
                }
              },
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: const Text('Remove'),
            ),
          ],
        );
      },
    );
  }

  void _reorderExperiences(BuildContext context, int oldIndex, int newIndex) {
    if (newIndex > oldIndex) newIndex--;
    context.read<ResumeCreationBloc>().add(
      ReorderExperiences(oldIndex: oldIndex, newIndex: newIndex),
    );
  }

  void _toggleExpanded(String experienceId) {
    setState(() {
      _expandedEntries[experienceId] = !(_expandedEntries[experienceId] ?? false);
    });
  }

  void _updateExperienceField(
    BuildContext context,
    Experience experience,
    int index,
    String field,
    dynamic value,
  ) {
    Experience updatedExperience;
    
    switch (field) {
      case 'jobTitle':
        updatedExperience = experience.copyWith(jobTitle: value as String);
        break;
      case 'companyName':
        updatedExperience = experience.copyWith(companyName: value as String);
        break;
      case 'location':
        updatedExperience = experience.copyWith(location: value as String);
        break;
      case 'startDate':
        try {
          final date = DateTime.parse(value as String);
          updatedExperience = experience.copyWith(startDate: date);
        } catch (e) {
          return; // Invalid date format
        }
        break;
      case 'endDate':
        if (value == 'Present' || value == '') {
          updatedExperience = experience.copyWith(
            endDate: null,
            isCurrent: value == 'Present',
          );
        } else {
          try {
            final date = DateTime.parse(value as String);
            updatedExperience = experience.copyWith(
              endDate: date,
              isCurrent: false,
            );
          } catch (e) {
            return; // Invalid date format
          }
        }
        break;
      case 'description':
        updatedExperience = experience.copyWith(description: value as String);
        break;
      default:
        return;
    }
    
    context.read<ResumeCreationBloc>().add(
      UpdateExperience(index: index, experience: updatedExperience),
    );
    
    // Validate the updated experience
    _validateExperience(updatedExperience);
  }

  void _validateField(String experienceId, String field, String value) {
    // Real-time validation for specific fields
    final errors = _validationErrors[experienceId] ?? {};
    
    switch (field) {
      case 'jobTitle':
        if (value.trim().isEmpty) {
          errors[field] = 'Job title is required';
        } else if (value.length > 100) {
          errors[field] = 'Job title must be 100 characters or less';
        } else {
          errors.remove(field);
        }
        break;
      case 'companyName':
        if (value.trim().isEmpty) {
          errors[field] = 'Company name is required';
        } else if (value.length > 100) {
          errors[field] = 'Company name must be 100 characters or less';
        } else {
          errors.remove(field);
        }
        break;
      case 'description':
        if (value.trim().isEmpty) {
          errors[field] = 'Job description is required';
        } else if (value.length < 20) {
          errors[field] = 'Description must be at least 20 characters';
        } else if (value.length > 2000) {
          errors[field] = 'Description must be 2000 characters or less';
        } else {
          errors.remove(field);
        }
        break;
    }
    
    setState(() {
      if (errors.isEmpty) {
        _validationErrors.remove(experienceId);
      } else {
        _validationErrors[experienceId] = errors;
      }
    });
  }

  void _validateExperience(Experience experience) {
    final validationResult = _validationService.validateExperience(experience);
    
    setState(() {
      if (validationResult.isValid) {
        _validationErrors.remove(experience.id);
      } else {
        _validationErrors[experience.id] = validationResult.fieldErrors.map(
          (key, value) => MapEntry(key, value.isNotEmpty ? value.first : null),
        );
      }
    });
  }
}