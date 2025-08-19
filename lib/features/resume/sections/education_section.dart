import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import '../../../shared/models/education.dart';
import '../../../shared/services/validation_service.dart';
import '../bloc/resume_creation_bloc.dart';
import '../bloc/resume_creation_event.dart';
import '../bloc/resume_creation_state.dart';
import '../../../shared/widgets/general/field_builder.dart';

class EducationSection extends StatefulWidget {
  const EducationSection({super.key});

  @override
  State<EducationSection> createState() => _EducationSectionState();
}

class _EducationSectionState extends State<EducationSection> {
  final ValidationService _validationService = ValidationService();
  Set<String> expandedEntries = {};

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ResumeCreationBloc, ResumeCreationState>(
      builder: (context, state) {
        if (state is! ResumeCreationLoaded) {
          return const Center(child: CircularProgressIndicator());
        }

        final education = state.completeResume.education;
        
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Education',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                IconButton(
                  onPressed: () => _addEducation(context, state.completeResume.resume.id),
                  icon: const Icon(Icons.add_circle_outline),
                  color: const Color(0xFF8B5CF6),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (education.isEmpty)
              _buildEmptyState()
            else
              ReorderableListView(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                onReorder: (oldIndex, newIndex) => _reorderEducation(context, oldIndex, newIndex),
                buildDefaultDragHandles: false,
                children: education.asMap().entries.map((entry) {
                  final index = entry.key;
                  final educationEntry = entry.value;
                  return _buildEducationCard(context, educationEntry, index);
                }).toList(),
              ),
          ],
        );
      },
    );
  }

  Widget _buildEmptyState() {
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
              'No education added yet.\nClick the + button to add your first entry.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEducationCard(BuildContext context, Education education, int index) {
    final isExpanded = expandedEntries.contains(education.id);
    final validationResult = _validationService.validateEducation(education);
    
    return Card(
      key: ValueKey(education.id),
      margin: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey[50],
          borderRadius: BorderRadius.circular(8),
          border: validationResult.hasErrors 
              ? Border.all(color: Colors.red.shade300, width: 1)
              : null,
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
                        education.degree.isNotEmpty 
                            ? '${education.degree} in ${education.fieldOfStudy}'
                            : 'Education ${index + 1}',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      if (education.schoolName.isNotEmpty)
                        Text(
                          education.schoolName,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      if (validationResult.hasErrors)
                        Text(
                          '${validationResult.allErrors.length} error(s)',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.red.shade600,
                          ),
                        ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => _toggleExpanded(education.id),
                  icon: Icon(
                    isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                    color: Colors.grey[600],
                  ),
                  iconSize: 24,
                ),
                IconButton(
                  onPressed: () => _removeEducation(context, index),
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
                        _buildEducationForm(context, education, index, validationResult),
                      ],
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEducationForm(BuildContext context, Education education, int index, ValidationResult validationResult) {
    return Column(
      children: [
        // School Name
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FieldBuilder.buildTextField(
                'School Name',
                education.schoolName,
                (value) => _updateEducation(context, index, education.copyWith(schoolName: value)),
              ),
              if (validationResult.hasFieldError('schoolName'))
                ...validationResult.getFieldErrors('schoolName').map(
                  (error) => Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      error,
                      style: TextStyle(
                        color: Colors.red.shade600,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        
        // Degree
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FieldBuilder.buildTextField(
                'Degree',
                education.degree,
                (value) => _updateEducation(context, index, education.copyWith(degree: value)),
              ),
              if (validationResult.hasFieldError('degree'))
                ...validationResult.getFieldErrors('degree').map(
                  (error) => Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      error,
                      style: TextStyle(
                        color: Colors.red.shade600,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        
        // Field of Study
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FieldBuilder.buildTextField(
                'Field of Study',
                education.fieldOfStudy,
                (value) => _updateEducation(context, index, education.copyWith(fieldOfStudy: value)),
              ),
              if (validationResult.hasFieldError('fieldOfStudy'))
                ...validationResult.getFieldErrors('fieldOfStudy').map(
                  (error) => Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      error,
                      style: TextStyle(
                        color: Colors.red.shade600,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        
        // Location
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FieldBuilder.buildTextField(
                'Location',
                education.location,
                (value) => _updateEducation(context, index, education.copyWith(location: value)),
              ),
              if (validationResult.hasFieldError('location'))
                ...validationResult.getFieldErrors('location').map(
                  (error) => Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      error,
                      style: TextStyle(
                        color: Colors.red.shade600,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        
        // Date Range
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FieldBuilder.buildEducationDateField(
                      context,
                      'Start Date',
                      _formatDate(education.startDate),
                      (key, value) => _updateEducationDateField(context, index, education, key, value),
                      {},
                      'startDate',
                    ),
                    if (validationResult.hasFieldError('startDate'))
                      ...validationResult.getFieldErrors('startDate').map(
                        (error) => Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            error,
                            style: TextStyle(
                              color: Colors.red.shade600,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FieldBuilder.buildEducationDateField(
                      context,
                      'End Date',
                      education.isCurrent ? 'Present' : _formatDate(education.endDate),
                      (key, value) => _updateEducationDateField(context, index, education, key, value),
                      {'isCurrent': education.isCurrent},
                      'endDate',
                      allowCurrentToggle: true,
                      currentToggleLabel: 'Currently studying here',
                    ),
                    if (validationResult.hasFieldError('endDate'))
                      ...validationResult.getFieldErrors('endDate').map(
                        (error) => Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            error,
                            style: TextStyle(
                              color: Colors.red.shade600,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
        
        // GPA
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FieldBuilder.buildTextField(
                'GPA (Optional)',
                education.gpa?.toString() ?? '',
                (value) {
                  final gpa = double.tryParse(value);
                  _updateEducation(context, index, education.copyWith(gpa: gpa));
                },
                hint: 'e.g., 3.8',
              ),
              if (validationResult.hasFieldError('gpa'))
                ...validationResult.getFieldErrors('gpa').map(
                  (error) => Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      error,
                      style: TextStyle(
                        color: Colors.red.shade600,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        
        // Honors
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FieldBuilder.buildTextField(
                'Honors & Awards (Optional)',
                education.honors ?? '',
                (value) => _updateEducation(context, index, education.copyWith(honors: value.isEmpty ? null : value)),
                hint: 'e.g., Magna Cum Laude, Dean\'s List',
                maxLines: 2,
              ),
              if (validationResult.hasFieldError('honors'))
                ...validationResult.getFieldErrors('honors').map(
                  (error) => Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      error,
                      style: TextStyle(
                        color: Colors.red.shade600,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  void _addEducation(BuildContext context, String resumeId) {
    final newEducation = Education(
      id: const Uuid().v4(),
      resumeId: resumeId,
      schoolName: '',
      degree: '',
      fieldOfStudy: '',
      location: '',
      startDate: DateTime.now(),
      endDate: null,
      isCurrent: false,
      gpa: null,
      honors: null,
      orderIndex: 0,
    );

    context.read<ResumeCreationBloc>().add(AddEducation(education: newEducation));
    
    // Expand the new entry
    setState(() {
      expandedEntries.add(newEducation.id);
    });
  }

  void _updateEducation(BuildContext context, int index, Education education) {
    context.read<ResumeCreationBloc>().add(UpdateEducation(
      index: index,
      education: education,
    ));
  }

  void _updateEducationDateField(BuildContext context, int index, Education education, String key, dynamic value) {
    switch (key) {
      case 'startDate':
        if (value is String && value.isNotEmpty) {
          final startDate = DateTime.tryParse(value);
          if (startDate != null) {
            _updateEducation(context, index, education.copyWith(startDate: startDate));
          }
        }
        break;
      case 'endDate':
        if (value == null) {
          // This means isCurrent is true
          _updateEducation(context, index, education.copyWith(
            isCurrent: true,
            endDate: null,
          ));
        } else if (value is String && value.isNotEmpty) {
          final endDate = DateTime.tryParse(value);
          if (endDate != null) {
            _updateEducation(context, index, education.copyWith(
              isCurrent: false,
              endDate: endDate,
            ));
          }
        }
        break;
      case 'isCurrent':
        if (value is bool) {
          _updateEducation(context, index, education.copyWith(
            isCurrent: value,
            endDate: value ? null : education.endDate,
          ));
        }
        break;
    }
  }

  void _removeEducation(BuildContext context, int index) {
    context.read<ResumeCreationBloc>().add(RemoveEducation(index: index));
  }

  void _reorderEducation(BuildContext context, int oldIndex, int newIndex) {
    context.read<ResumeCreationBloc>().add(ReorderEducation(
      oldIndex: oldIndex,
      newIndex: newIndex,
    ));
  }

  void _toggleExpanded(String educationId) {
    setState(() {
      if (expandedEntries.contains(educationId)) {
        expandedEntries.remove(educationId);
      } else {
        expandedEntries.add(educationId);
      }
    });
  }

  String _formatDate(DateTime? date) {
    if (date == null) return '';
    return '${date.month}/${date.year}';
  }
} 