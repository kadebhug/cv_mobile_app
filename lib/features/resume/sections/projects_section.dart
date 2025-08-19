import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../shared/widgets/general/reordable_card.dart';
import '../../../shared/models/project.dart';
import '../bloc/resume_creation_bloc.dart';
import '../bloc/resume_creation_event.dart';
import '../bloc/resume_creation_state.dart';
import 'package:uuid/uuid.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ResumeCreationBloc, ResumeCreationState>(
      builder: (context, state) {
        if (state is ResumeCreationLoaded) {
          final projects = state.completeResume.projects;
          
          return ReusableSectionCard(
            sectionTitle: 'Projects',
            formFields: _getProjectFields(),
            initialEntries: projects.map((project) => _projectToMap(project)).toList(),
            getEntryTitle: (entry, index) => entry['name']?.isNotEmpty == true
                ? '${entry['name']}'
                : 'Project ${index + 1}',
            emptyStateMessage: 'No projects added yet.\nClick the + button to add your first project.',
            onChanged: (entries) => _onProjectsChanged(context, entries),
          );
        }
        
        return const Center(child: CircularProgressIndicator());
      },
    );
  }

  List<SectionFormField> _getProjectFields() {
    return [
      const TextSectionField(
        key: 'name',
        label: 'Project Name',
      ),
      const TextSectionField(
        key: 'description',
        label: 'Description',
        maxLines: 3,
      ),
      const TextSectionField(
        key: 'technologies',
        label: 'Technologies Used',
        hint: 'e.g., Flutter, Firebase, Node.js',
      ),
      const TextSectionField(
        key: 'url',
        label: 'Project URL (Optional)',
        hint: 'https://github.com/username/project',
      ),
      const RowSectionField(
        key: 'dateRange',
        label: 'Date Range',
        fields: [
          DateSectionField(
            key: 'startDate',
            label: 'Start Date',
          ),
          DateSectionField(
            key: 'endDate',
            label: 'End Date',
            allowCurrentToggle: true,
            currentToggleLabel: 'Ongoing project',
          ),
        ],
      ),
    ];
  }

  Map<String, dynamic> _projectToMap(Project project) {
    return {
      'id': project.id,
      'name': project.name,
      'description': project.description,
      'technologies': project.technologies,
      'url': project.url ?? '',
      'startDate': project.startDate.toIso8601String(),
      'endDate': project.isCurrent ? 'Present' : (project.endDate?.toIso8601String() ?? ''),
      'isCurrentJob': project.isCurrent,
    };
  }

  Project _mapToProject(Map<String, dynamic> entry, String resumeId, int orderIndex) {
    return Project(
      id: entry['id']?.toString().isEmpty == true ? const Uuid().v4() : entry['id'],
      resumeId: resumeId,
      name: entry['name'] ?? '',
      description: entry['description'] ?? '',
      technologies: entry['technologies'] ?? '',
      url: entry['url']?.toString().isEmpty == true ? null : entry['url'],
      startDate: entry['startDate'] is String && entry['startDate'].isNotEmpty
          ? DateTime.tryParse(entry['startDate']) ?? DateTime.now()
          : DateTime.now(),
      endDate: entry['isCurrentJob'] == true || entry['endDate'] == 'Present'
          ? null
          : (entry['endDate'] is String && entry['endDate'].isNotEmpty
              ? DateTime.tryParse(entry['endDate'])
              : null),
      isCurrent: entry['isCurrentJob'] == true || entry['endDate'] == 'Present',
      orderIndex: orderIndex,
    );
  }

  void _onProjectsChanged(BuildContext context, List<Map<String, dynamic>> entries) {
    final bloc = context.read<ResumeCreationBloc>();
    final state = bloc.state;
    
    if (state is ResumeCreationLoaded) {
      final resumeId = state.completeResume.resume.id;
      final projects = entries.asMap().entries.map((entry) {
        return _mapToProject(entry.value, resumeId, entry.key);
      }).toList();

      // Clear existing projects and add new ones
      final currentProjects = state.completeResume.projects;
      
      // Remove all current projects
      for (int i = currentProjects.length - 1; i >= 0; i--) {
        bloc.add(RemoveProject(index: i));
      }
      
      // Add new projects
      for (final project in projects) {
        bloc.add(AddProject(project: project));
      }
    }
  }
}