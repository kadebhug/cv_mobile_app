import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';
import 'dart:async';

import '../../../../shared/models/resume_models.dart';
import '../../../../core/constants/route_constants.dart';
import '../../../../core/database/database.dart' as db;
import '../../../../shared/services/skills_service.dart';
import '../../../../shared/services/hobbies_service.dart';
import '../../../../shared/services/resume_dao.dart';
import 'sections/personal_info_section.dart';
import 'sections/experience_section.dart';
import 'sections/education_section.dart';
import 'sections/skills_section.dart';
import 'sections/projects_section.dart';
import 'sections/certifications_section.dart';
import 'sections/hobbies_section.dart';

class ResumeEditPage extends StatefulWidget {
  final String resumeId;
  
  const ResumeEditPage({super.key, required this.resumeId});

  @override
  State<ResumeEditPage> createState() => _ResumeEditPageState();
}

class _ResumeEditPageState extends State<ResumeEditPage> {
  late Resume _resume;
  PersonalInfo? _personalInfo;
  List<Experience> _experiences = [];
  List<Education> _education = [];
  List<Skill> _skills = [];
  List<Project> _projects = [];
  List<Certification> _certifications = [];
  List<Hobby> _hobbies = [];
  List<CustomSection> _customSections = [];
  
  bool _isLoading = true;
  bool _hasUnsavedChanges = false;
  final Uuid _uuid = const Uuid();
  
  // Stream subscriptions
  StreamSubscription<List<Skill>>? _skillsSubscription;
  StreamSubscription<List<Hobby>>? _hobbiesSubscription;

  @override
  void initState() {
    super.initState();
    print('ResumeEditPage: Initializing with resume ID: ${widget.resumeId}');
    _loadResumeData();
  }

  @override
  void dispose() {
    _skillsSubscription?.cancel();
    _hobbiesSubscription?.cancel();
    super.dispose();
  }

  Future<void> _loadResumeData() async {
    try {
      print('ResumeEditPage: Loading resume data for ID: ${widget.resumeId}');
      
      // Try to load the resume from database first
      final database = context.read<db.ResumeDatabase>();
      if (database == null) {
        throw Exception('Database is not available');
      }
      
      final resumeService = ResumeService(database);
      final existingResume = await resumeService.resumeDao.getResumeById(widget.resumeId);
      
      if (existingResume != null) {
        print('ResumeEditPage: Found existing resume: ${existingResume.title}');
        _resume = Resume(
          id: existingResume.id,
          title: existingResume.title,
          template: existingResume.template,
          createdAt: existingResume.createdAt,
          updatedAt: existingResume.updatedAt,
          isActive: existingResume.isActive,
        );
      } else {
        print('ResumeEditPage: No existing resume found, creating default');
        // For now, create a new resume with sample data
        _resume = Resume(
          id: widget.resumeId,
          title: 'My Resume',
          template: 'chronological',
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
          isActive: true,
        );
      }

      // Initialize with empty sections
      _personalInfo = null;
      _experiences = [];
      _education = [];
      _skills = [];
      _projects = [];
      _certifications = [];
      _hobbies = [];
      _customSections = [];

      // Load skills from database
      try {
        final database = context.read<db.ResumeDatabase>();
        if (database == null) {
          print('ResumeEditPage: Database is null, skipping skills loading');
          _skills = [];
          _isLoading = false;
        } else {
          final skillsService = SkillsService(database);
          final skillsStream = skillsService.getSkillsStream(widget.resumeId);
        
          // Cancel any existing subscription
          _skillsSubscription?.cancel();
          
          // Listen for all updates including the initial one
          _skillsSubscription = skillsStream.listen((skills) {
            print('ResumeEditPage: Skills stream update: ${skills.length} skills');
            if (mounted) {
              setState(() {
                _skills = skills;
                _isLoading = false;
              });
            }
          }, onError: (error) {
            print('ResumeEditPage: Error in skills stream: $error');
            if (mounted) {
              setState(() {
                _skills = [];
                _isLoading = false;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Error loading skills: $error')),
              );
            }
          });
        }
      } catch (e) {
        print('ResumeEditPage: Error setting up skills stream: $e');
        // If skills loading fails, continue with empty skills
        if (mounted) {
          setState(() {
            _skills = [];
            _isLoading = false;
          });
        }
      }

      // Load hobbies from database
      try {
        final database = context.read<db.ResumeDatabase>();
        if (database == null) {
          print('ResumeEditPage: Database is null, skipping hobbies loading');
          _hobbies = [];
        } else {
          final hobbiesService = HobbiesService(database);
          final hobbiesStream = hobbiesService.getHobbiesStream(widget.resumeId);
        
          // Cancel any existing subscription
          _hobbiesSubscription?.cancel();
          
          // Listen for all updates including the initial one
          _hobbiesSubscription = hobbiesStream.listen((hobbies) {
            print('ResumeEditPage: Hobbies stream update: ${hobbies.length} hobbies');
            if (mounted) {
              setState(() {
                _hobbies = hobbies;
              });
            }
          }, onError: (error) {
            print('ResumeEditPage: Error in hobbies stream: $error');
            if (mounted) {
              setState(() {
                _hobbies = [];
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Error loading hobbies: $error')),
              );
            }
          });
        }
      } catch (e) {
        print('ResumeEditPage: Error setting up hobbies stream: $e');
        // If hobbies loading fails, continue with empty hobbies
        if (mounted) {
          setState(() {
            _hobbies = [];
          });
        }
      }

    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error loading resume: $e')),
        );
      }
    }
  }

  void _markAsChanged() {
    if (!_hasUnsavedChanges) {
      setState(() {
        _hasUnsavedChanges = true;
      });
    }
  }

  Future<void> _saveResume() async {
    try {
      // Update resume timestamp
      _resume = _resume.copyWith(updatedAt: DateTime.now());

      setState(() {
        _hasUnsavedChanges = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Resume saved successfully!')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error saving resume: $e')),
      );
    }
  }

  void _onPersonalInfoSaved(PersonalInfo personalInfo) {
    setState(() {
      _personalInfo = personalInfo;
    });
    _markAsChanged();
  }

  void _onExperiencesSaved(List<Experience> experiences) {
    setState(() {
      _experiences = experiences;
    });
    _markAsChanged();
  }

  void _onEducationSaved(List<Education> education) {
    setState(() {
      _education = education;
    });
    _markAsChanged();
  }

  void _onSkillsSaved(List<Skill> skills) {
    setState(() {
      _skills = skills;
    });
    _markAsChanged();
  }

  void _onProjectsSaved(List<Project> projects) {
    setState(() {
      _projects = projects;
    });
    _markAsChanged();
  }

  void _onCertificationsSaved(List<Certification> certifications) {
    setState(() {
      _certifications = certifications;
    });
    _markAsChanged();
  }

  void _onHobbiesSaved(List<Hobby> hobbies) {
    setState(() {
      _hobbies = hobbies;
    });
    _markAsChanged();
  }

  void _navigateToSection(String sectionName) {
    switch (sectionName) {
      case 'personal_info':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PersonalInfoSection(
              personalInfo: _personalInfo,
              resumeId: widget.resumeId,
              onSave: _onPersonalInfoSaved,
            ),
          ),
        );
        break;
      case 'experience':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ExperienceSection(
              experiences: _experiences,
              resumeId: widget.resumeId,
              onSave: _onExperiencesSaved,
            ),
          ),
        );
        break;
      case 'education':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => EducationSection(
              education: _education,
              resumeId: widget.resumeId,
              onSave: _onEducationSaved,
            ),
          ),
        );
        break;
      case 'skills':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SkillsSection(
              skills: _skills,
              resumeId: widget.resumeId,
              onSave: _onSkillsSaved,
            ),
          ),
        );
        break;
      case 'projects':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProjectsSection(
              projects: _projects,
              resumeId: widget.resumeId,
              onSave: _onProjectsSaved,
            ),
          ),
        );
        break;
      case 'certifications':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CertificationsSection(
              certifications: _certifications,
              resumeId: widget.resumeId,
              onSave: _onCertificationsSaved,
            ),
          ),
        );
        break;
      case 'hobbies':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => HobbiesSection(
              hobbies: _hobbies,
              resumeId: widget.resumeId,
              onSave: _onHobbiesSaved,
            ),
          ),
        );
        break;
    }
  }

  int _getCompletionPercentage() {
    int totalSections = 7; // personal info, experience, education, skills, projects, certifications, hobbies
    int completedSections = 0;

    if (_personalInfo != null) completedSections++;
    if (_experiences.isNotEmpty) completedSections++;
    if (_education.isNotEmpty) completedSections++;
    if (_skills.isNotEmpty) completedSections++;
    if (_projects.isNotEmpty) completedSections++;
    if (_certifications.isNotEmpty) completedSections++;
    if (_hobbies.isNotEmpty) completedSections++;

    return ((completedSections / totalSections) * 100).round();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Edit Resume'),
        ),
        body: const Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back),
          tooltip: 'Back',
        ),
        title: Text(_resume.title),
        actions: [
          if (_hasUnsavedChanges)
            TextButton(
              onPressed: _saveResume,
              child: const Text('Save'),
            ),
          IconButton(
            onPressed: () {
              context.push(RouteConstants.resumePreviewWithId(widget.resumeId));
            },
            icon: const Icon(Icons.preview),
            tooltip: 'Preview Resume',
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Progress indicator
          Container(
            padding: const EdgeInsets.all(16),
            color: theme.colorScheme.surfaceVariant,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Resume Completion',
                      style: theme.textTheme.titleMedium,
                    ),
                    Text(
                      '${_getCompletionPercentage()}%',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: _getCompletionPercentage() / 100,
                  backgroundColor: theme.colorScheme.outline.withOpacity(0.2),
                  valueColor: AlwaysStoppedAnimation<Color>(
                    theme.colorScheme.primary,
                  ),
                ),
              ],
            ),
          ),
          
          // Sections list
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildSectionCard(
                  'Personal Information',
                  'Add your contact details and professional summary',
                  Icons.person,
                  _personalInfo != null,
                  () => _navigateToSection('personal_info'),
                ),
                const SizedBox(height: 16),
                
                _buildSectionCard(
                  'Work Experience',
                  'Add your professional work history',
                  Icons.work,
                  _experiences.isNotEmpty,
                  () => _navigateToSection('experience'),
                  itemCount: _experiences.length,
                ),
                const SizedBox(height: 16),
                
                _buildSectionCard(
                  'Education',
                  'Add your educational background',
                  Icons.school,
                  _education.isNotEmpty,
                  () => _navigateToSection('education'),
                  itemCount: _education.length,
                ),
                const SizedBox(height: 16),
                
                _buildSectionCard(
                  'Skills',
                  'Add your technical and soft skills',
                  Icons.psychology,
                  _skills.isNotEmpty,
                  () => _navigateToSection('skills'),
                  itemCount: _skills.length,
                ),
                const SizedBox(height: 16),
                
                _buildSectionCard(
                  'Projects',
                  'Showcase your projects and achievements',
                  Icons.folder,
                  _projects.isNotEmpty,
                  () => _navigateToSection('projects'),
                  itemCount: _projects.length,
                ),
                const SizedBox(height: 16),
                
                _buildSectionCard(
                  'Certifications',
                  'Add your professional certifications',
                  Icons.verified,
                  _certifications.isNotEmpty,
                  () => _navigateToSection('certifications'),
                  itemCount: _certifications.length,
                ),
                const SizedBox(height: 16),
                
                _buildSectionCard(
                  'Hobbies',
                  'Add your hobbies and interests',
                  Icons.sports_esports,
                  _hobbies.isNotEmpty,
                  () => _navigateToSection('hobbies'),
                  itemCount: _hobbies.length,
                ),
                const SizedBox(height: 16),
                
                _buildSectionCard(
                  'Custom Sections',
                  'Add additional sections as needed',
                  Icons.add_circle_outline,
                  _customSections.isNotEmpty,
                  () {
                    // TODO: Navigate to custom sections
                  },
                  itemCount: _customSections.length,
                  comingSoon: true,
                ),
              ],
            ),
          ),
        ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _saveResume,
        icon: const Icon(Icons.save),
        label: const Text('Save Resume'),
      ),
    );
  }

  Widget _buildSectionCard(
    String title,
    String description,
    IconData icon,
    bool isCompleted,
    VoidCallback onTap, {
    int? itemCount,
    bool comingSoon = false,
  }) {
    final theme = Theme.of(context);
    
    return Card(
      child: InkWell(
        onTap: comingSoon ? null : onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isCompleted
                      ? theme.colorScheme.primaryContainer
                      : theme.colorScheme.surfaceVariant,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  color: isCompleted
                      ? theme.colorScheme.onPrimaryContainer
                      : theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        if (isCompleted)
                          Icon(
                            Icons.check_circle,
                            color: theme.colorScheme.primary,
                            size: 20,
                          ),
                        if (comingSoon)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.secondaryContainer,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              'Coming Soon',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSecondaryContainer,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.outline,
                      ),
                    ),
                    if (itemCount != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        '$itemCount item${itemCount == 1 ? '' : 's'}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (!comingSoon)
                Icon(
                  Icons.chevron_right,
                  color: theme.colorScheme.outline,
                ),
            ],
          ),
        ),
      ),
    );
  }
}