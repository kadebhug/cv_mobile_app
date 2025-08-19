import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../shared/widgets/general/reordable_card.dart';
import '../../../shared/models/course.dart';
import '../bloc/resume_creation_bloc.dart';
import '../bloc/resume_creation_event.dart';
import '../bloc/resume_creation_state.dart';
import 'package:uuid/uuid.dart';

class CoursesSection extends StatelessWidget {
  const CoursesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ResumeCreationBloc, ResumeCreationState>(
      builder: (context, state) {
        if (state is ResumeCreationLoaded) {
          final courses = state.completeResume.courses;
          
          return ReusableSectionCard(
            sectionTitle: 'Courses',
            formFields: _getCourseFields(),
            initialEntries: courses.map((course) => _courseToMap(course)).toList(),
            getEntryTitle: (entry, index) => entry['name']?.isNotEmpty == true
                ? '${entry['name']}'
                : 'Course ${index + 1}',
            emptyStateMessage: 'No courses added yet.\nClick the + button to add your first course.',
            onChanged: (entries) => _onCoursesChanged(context, entries),
          );
        }
        
        return const Center(child: CircularProgressIndicator());
      },
    );
  }

  List<SectionFormField> _getCourseFields() {
    return [
      const TextSectionField(
        key: 'name',
        label: 'Course Name',
      ),
      const TextSectionField(
        key: 'institution',
        label: 'Institution',
      ),
      const DateSectionField(
        key: 'completionDate',
        label: 'Completion Date',
      ),
      const TextSectionField(
        key: 'description',
        label: 'Description (Optional)',
        maxLines: 2,
        hint: 'Brief description of what you learned',
      ),
      const TextSectionField(
        key: 'certificateUrl',
        label: 'Certificate URL (Optional)',
        hint: 'Link to your certificate',
      ),
    ];
  }

  Map<String, dynamic> _courseToMap(Course course) {
    return {
      'id': course.id,
      'name': course.name,
      'institution': course.institution,
      'completionDate': course.completionDate.toIso8601String(),
      'description': course.description ?? '',
      'certificateUrl': course.certificateUrl ?? '',
    };
  }

  Course _mapToCourse(Map<String, dynamic> entry, String resumeId, int orderIndex) {
    return Course(
      id: entry['id']?.toString().isEmpty == true ? const Uuid().v4() : entry['id'],
      resumeId: resumeId,
      name: entry['name'] ?? '',
      institution: entry['institution'] ?? '',
      completionDate: entry['completionDate'] is String && entry['completionDate'].isNotEmpty
          ? DateTime.tryParse(entry['completionDate']) ?? DateTime.now()
          : DateTime.now(),
      description: entry['description']?.toString().isEmpty == true ? null : entry['description'],
      certificateUrl: entry['certificateUrl']?.toString().isEmpty == true ? null : entry['certificateUrl'],
      orderIndex: orderIndex,
    );
  }

  void _onCoursesChanged(BuildContext context, List<Map<String, dynamic>> entries) {
    final bloc = context.read<ResumeCreationBloc>();
    final state = bloc.state;
    
    if (state is ResumeCreationLoaded) {
      final resumeId = state.completeResume.resume.id;
      final courses = entries.asMap().entries.map((entry) {
        return _mapToCourse(entry.value, resumeId, entry.key);
      }).toList();

      // Clear existing courses and add new ones
      final currentCourses = state.completeResume.courses;
      
      // Remove all current courses
      for (int i = currentCourses.length - 1; i >= 0; i--) {
        bloc.add(RemoveCourse(index: i));
      }
      
      // Add new courses
      for (final course in courses) {
        bloc.add(AddCourse(course: course));
      }
    }
  }
} 