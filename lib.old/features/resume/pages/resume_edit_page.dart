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

class _ResumeEditPageState extends State<ResumeEditPage> with TickerProviderStateMixin {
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
  bool _isProgressExpanded = false;
  final Uuid _uuid = const Uuid();
  
  // Stream subscriptions
  StreamSubscription<List<Skill>>? _skillsSubscription;
  StreamSubscription<List<Hobby>>? _hobbiesSubscription;
  
  // Animation controllers
  late AnimationController _progressAnimationController;
  late AnimationController _cardAnimationController;
  late AnimationController _expandAnimationController;
  late Animation<double> _progressAnimation;
  late Animation<double> _cardAnimation;
  late Animation<double> _expandAnimation;

  @override
  void initState() {
    super.initState();
    print('ResumeEditPage: Initializing with resume ID: ${widget.resumeId}');
    
    // Initialize animations
    _progressAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _cardAnimationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _expandAnimationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    
    _progressAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _progressAnimationController, curve: Curves.easeInOut),
    );
    _cardAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _cardAnimationController, curve: Curves.easeOut),
    );
    _expandAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _expandAnimationController, curve: Curves.easeInOut),
    );
    
    _loadResumeData();
  }

  @override
  void dispose() {
    _skillsSubscription?.cancel();
    _hobbiesSubscription?.cancel();
    _progressAnimationController.dispose();
    _cardAnimationController.dispose();
    _expandAnimationController.dispose();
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
              _startAnimations();
            }
          }, onError: (error) {
            print('ResumeEditPage: Error in skills stream: $error');
            if (mounted) {
              setState(() {
                _skills = [];
                _isLoading = false;
              });
              _startAnimations();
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
          _startAnimations();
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
        _startAnimations();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error loading resume: $e')),
        );
      }
    }
  }

  void _startAnimations() {
    _progressAnimationController.forward();
    _cardAnimationController.forward();
  }

  void _toggleProgressExpansion() {
    setState(() {
      _isProgressExpanded = !_isProgressExpanded;
    });
    
    if (_isProgressExpanded) {
      _expandAnimationController.forward();
    } else {
      _expandAnimationController.reverse();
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

  String _getCompletionMessage() {
    final percentage = _getCompletionPercentage();
    if (percentage == 0) return 'Start building your resume!';
    if (percentage < 30) return 'Great start! Keep going!';
    if (percentage < 60) return 'You\'re making good progress!';
    if (percentage < 90) return 'Almost there! Just a few more sections.';
    return 'Excellent! Your resume is nearly complete!';
  }

  List<String> _getNextSteps() {
    final steps = <String>[];
    if (_personalInfo == null) steps.add('Add your contact information');
    if (_experiences.isEmpty) steps.add('Include your work experience');
    if (_education.isEmpty) steps.add('Add your education background');
    if (_skills.isEmpty) steps.add('List your key skills');
    if (_projects.isEmpty) steps.add('Showcase your projects');
    if (_certifications.isEmpty) steps.add('Add relevant certifications');
    if (_hobbies.isEmpty) steps.add('Include personal interests');
    return steps.take(3).toList(); // Show only top 3 next steps
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    if (_isLoading) {
      return Scaffold(
        backgroundColor: theme.colorScheme.surface,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(
                color: theme.colorScheme.primary,
              ),
              const SizedBox(height: 16),
              Text(
                'Loading your resume...',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        backgroundColor: theme.colorScheme.surface,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: theme.colorScheme.onSurface,
          ),
          tooltip: 'Back',
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _resume.title,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Resume Builder',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        actions: [
          if (_hasUnsavedChanges)
            Container(
              margin: const EdgeInsets.only(right: 8),
              child: ElevatedButton.icon(
                onPressed: _saveResume,
                icon: const Icon(Icons.save, size: 18),
                label: const Text('Save'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.colorScheme.primary,
                  foregroundColor: theme.colorScheme.onPrimary,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          IconButton(
            onPressed: () {
              context.push(RouteConstants.resumePreviewWithId(widget.resumeId));
            },
            icon: Icon(
              Icons.preview,
              color: theme.colorScheme.onSurface,
            ),
            tooltip: 'Preview Resume',
          ),
          PopupMenuButton<String>(
            icon: Icon(
              Icons.more_vert,
              color: theme.colorScheme.onSurface,
            ),
            tooltip: 'More options',
            onSelected: (value) {
              switch (value) {
                case 'save':
                  _saveResume();
                  break;
                case 'preview':
                  context.push(RouteConstants.resumePreviewWithId(widget.resumeId));
                  break;
                case 'share':
                  // TODO: Implement share functionality
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Share functionality coming soon!')),
                  );
                  break;
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'save',
                child: Row(
                  children: [
                    Icon(
                      Icons.save,
                      size: 20,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 12),
                    const Text('Save Resume'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'preview',
                child: Row(
                  children: [
                    Icon(
                      Icons.preview,
                      size: 20,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 12),
                    const Text('Preview Resume'),
                  ],
                ),
              ),
              const PopupMenuDivider(),
              PopupMenuItem(
                value: 'share',
                child: Row(
                  children: [
                    Icon(
                      Icons.share,
                      size: 20,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 12),
                    const Text('Share Resume'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Enhanced Progress Section with Expandable Next Steps
            AnimatedBuilder(
              animation: _progressAnimation,
              builder: (context, child) {
                return Container(
                  margin: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        theme.colorScheme.primaryContainer,
                        theme.colorScheme.primaryContainer.withOpacity(0.8),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: theme.colorScheme.shadow.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: _toggleProgressExpansion,
                      borderRadius: BorderRadius.circular(16),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Resume Progress',
                                        style: theme.textTheme.titleMedium?.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: theme.colorScheme.onPrimaryContainer,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        _getCompletionMessage(),
                                        style: theme.textTheme.bodyMedium?.copyWith(
                                          color: theme.colorScheme.onPrimaryContainer.withOpacity(0.8),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: theme.colorScheme.primary,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Text(
                                        '${_getCompletionPercentage()}%',
                                        style: theme.textTheme.titleMedium?.copyWith(
                                          color: theme.colorScheme.onPrimary,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    AnimatedRotation(
                                      turns: _isProgressExpanded ? 0.5 : 0.0,
                                      duration: const Duration(milliseconds: 300),
                                      child: Icon(
                                        Icons.keyboard_arrow_down,
                                        color: theme.colorScheme.onPrimaryContainer,
                                        size: 24,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            Stack(
                              children: [
                                Container(
                                  height: 8,
                                  decoration: BoxDecoration(
                                    color: theme.colorScheme.onPrimaryContainer.withOpacity(0.3),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                                AnimatedContainer(
                                  duration: const Duration(milliseconds: 500),
                                  height: 8,
                                  width: MediaQuery.of(context).size.width * 0.7 * (_getCompletionPercentage() / 100),
                                  decoration: BoxDecoration(
                                    color: theme.colorScheme.primary,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                              ],
                            ),
                            
                            // Expandable Next Steps Section
                            if (_getCompletionPercentage() < 100)
                              AnimatedBuilder(
                                animation: _expandAnimation,
                                builder: (context, child) {
                                  return SizeTransition(
                                    sizeFactor: _expandAnimation,
                                    child: FadeTransition(
                                      opacity: _expandAnimation,
                                      child: Column(
                                        children: [
                                          const SizedBox(height: 16),
                                          Container(
                                            padding: const EdgeInsets.all(16),
                                            decoration: BoxDecoration(
                                              color: theme.colorScheme.primary.withOpacity(0.1),
                                              borderRadius: BorderRadius.circular(12),
                                              border: Border.all(
                                                color: theme.colorScheme.primary.withOpacity(0.2),
                                                width: 1,
                                              ),
                                            ),
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  children: [
                                                    Icon(
                                                      Icons.lightbulb_outline,
                                                      color: theme.colorScheme.onPrimaryContainer,
                                                      size: 20,
                                                    ),
                                                    const SizedBox(width: 8),
                                                    Text(
                                                      'Next Steps',
                                                      style: theme.textTheme.titleSmall?.copyWith(
                                                        fontWeight: FontWeight.bold,
                                                        color: theme.colorScheme.onPrimaryContainer,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const SizedBox(height: 12),
                                                ..._getNextSteps().map((step) => Padding(
                                                  padding: const EdgeInsets.only(bottom: 8),
                                                  child: Row(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      Container(
                                                        margin: const EdgeInsets.only(top: 6),
                                                        width: 6,
                                                        height: 6,
                                                        decoration: BoxDecoration(
                                                          color: theme.colorScheme.primary,
                                                          shape: BoxShape.circle,
                                                        ),
                                                      ),
                                                      const SizedBox(width: 12),
                                                      Expanded(
                                                        child: Text(
                                                          step,
                                                          style: theme.textTheme.bodyMedium?.copyWith(
                                                            color: theme.colorScheme.onPrimaryContainer.withOpacity(0.9),
                                                            height: 1.4,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                )),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
            
            // Sections Grid
            Expanded(
              child: AnimatedBuilder(
                animation: _cardAnimation,
                builder: (context, child) {
                  return Transform.scale(
                    scale: 0.8 + (0.2 * _cardAnimation.value),
                    child: Opacity(
                      opacity: _cardAnimation.value,
                      child: GridView.builder(
                        padding: const EdgeInsets.all(16),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.85,
                          crossAxisSpacing: 8,
                          mainAxisSpacing: 8,
                        ),
                        itemCount: 8, // 7 sections + 1 custom
                        itemBuilder: (context, index) {
                          return _buildModernSectionCard(index);
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      // Remove the floating action button entirely
    );
  }

  Widget _buildModernSectionCard(int index) {
    final theme = Theme.of(context);
    final sections = [
      {
        'title': 'Personal Info',
        'icon': Icons.person_outline,
        'color': const Color(0xFF2196F3),
        'gradient': [const Color(0xFF2196F3), const Color(0xFF1976D2)],
        'completed': _personalInfo != null,
        'count': null,
        'onTap': () => _navigateToSection('personal_info'),
        'description': 'Contact & Summary',
        'subtitle': 'Tell us about yourself',
        'pattern': 'personal',
      },
      {
        'title': 'Experience',
        'icon': Icons.work_outline,
        'color': const Color(0xFF4CAF50),
        'gradient': [const Color(0xFF4CAF50), const Color(0xFF388E3C)],
        'completed': _experiences.isNotEmpty,
        'count': _experiences.length,
        'onTap': () => _navigateToSection('experience'),
        'description': 'Work History',
        'subtitle': 'Your professional journey',
        'pattern': 'experience',
      },
      {
        'title': 'Education',
        'icon': Icons.school_outlined,
        'color': const Color(0xFFFF9800),
        'gradient': [const Color(0xFFFF9800), const Color(0xFFF57C00)],
        'completed': _education.isNotEmpty,
        'count': _education.length,
        'onTap': () => _navigateToSection('education'),
        'description': 'Academic Background',
        'subtitle': 'Your learning path',
        'pattern': 'education',
      },
      {
        'title': 'Skills',
        'icon': Icons.psychology_outlined,
        'color': const Color(0xFF9C27B0),
        'gradient': [const Color(0xFF9C27B0), const Color(0xFF7B1FA2)],
        'completed': _skills.isNotEmpty,
        'count': _skills.length,
        'onTap': () => _navigateToSection('skills'),
        'description': 'Technical & Soft Skills',
        'subtitle': 'What you excel at',
        'pattern': 'skills',
      },
      {
        'title': 'Projects',
        'icon': Icons.folder_outlined,
        'color': const Color(0xFF009688),
        'gradient': [const Color(0xFF009688), const Color(0xFF00796B)],
        'completed': _projects.isNotEmpty,
        'count': _projects.length,
        'onTap': () => _navigateToSection('projects'),
        'description': 'Portfolio & Achievements',
        'subtitle': 'Showcase your work',
        'pattern': 'projects',
      },
      {
        'title': 'Certifications',
        'icon': Icons.verified_outlined,
        'color': const Color(0xFF3F51B5),
        'gradient': [const Color(0xFF3F51B5), const Color(0xFF303F9F)],
        'completed': _certifications.isNotEmpty,
        'count': _certifications.length,
        'onTap': () => _navigateToSection('certifications'),
        'description': 'Professional Credentials',
        'subtitle': 'Your qualifications',
        'pattern': 'certifications',
      },
      {
        'title': 'Hobbies',
        'icon': Icons.sports_esports_outlined,
        'color': const Color(0xFFE91E63),
        'gradient': [const Color(0xFFE91E63), const Color(0xFFC2185B)],
        'completed': _hobbies.isNotEmpty,
        'count': _hobbies.length,
        'onTap': () => _navigateToSection('hobbies'),
        'description': 'Interests & Activities',
        'subtitle': 'What drives you',
        'pattern': 'hobbies',
      },
      {
        'title': 'Custom',
        'icon': Icons.add_circle_outline,
        'color': const Color(0xFF607D8B),
        'gradient': [const Color(0xFF607D8B), const Color(0xFF455A64)],
        'completed': false,
        'count': _customSections.length,
        'onTap': () {
          // TODO: Navigate to custom sections
        },
        'description': 'Additional Sections',
        'subtitle': 'Create your own',
        'pattern': 'custom',
        'comingSoon': true,
      },
    ];

    final section = sections[index];
    final isCompleted = section['completed'] as bool;
    final count = section['count'] as int?;
    final comingSoon = section['comingSoon'] as bool? ?? false;
    final gradient = section['gradient'] as List<Color>;
    final pattern = section['pattern'] as String;

    return Container(
      margin: const EdgeInsets.all(4),
      child: Card(
        elevation: isCompleted ? 8 : 4,
        shadowColor: (section['color'] as Color).withOpacity(0.3),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: isCompleted 
            ? BorderSide(color: (section['color'] as Color).withOpacity(0.4), width: 2)
            : BorderSide.none,
        ),
        child: InkWell(
          onTap: comingSoon ? null : section['onTap'] as VoidCallback,
          borderRadius: BorderRadius.circular(20),
          child: Container(
            height: 180,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isCompleted
                  ? [
                      gradient[0].withOpacity(0.15),
                      gradient[1].withOpacity(0.08),
                      Colors.white.withOpacity(0.95),
                    ]
                  : [
                      theme.colorScheme.surface,
                      theme.colorScheme.surface,
                    ],
              ),
            ),
            child: Stack(
              children: [
                // Background Pattern
                Positioned(
                  top: -20,
                  right: -20,
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: (section['color'] as Color).withOpacity(0.05),
                    ),
                  ),
                ),
                Positioned(
                  bottom: -30,
                  left: -30,
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: (section['color'] as Color).withOpacity(0.03),
                    ),
                  ),
                ),
                
                // Main Content
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header Row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Icon Container
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: isCompleted
                                  ? gradient
                                  : [
                                      theme.colorScheme.surfaceVariant,
                                      theme.colorScheme.surfaceVariant.withOpacity(0.8),
                                    ],
                              ),
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: isCompleted ? [
                                BoxShadow(
                                  color: (section['color'] as Color).withOpacity(0.3),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ] : null,
                            ),
                            child: Icon(
                              section['icon'] as IconData,
                              color: isCompleted
                                  ? Colors.white
                                  : theme.colorScheme.onSurfaceVariant,
                              size: 24,
                            ),
                          ),
                          
                          // Status Indicators
                          Column(
                            children: [
                              if (isCompleted)
                                Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    color: theme.colorScheme.primary,
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: theme.colorScheme.primary.withOpacity(0.3),
                                        blurRadius: 4,
                                        offset: const Offset(0, 1),
                                      ),
                                    ],
                                  ),
                                  child: const Icon(
                                    Icons.check,
                                    color: Colors.white,
                                    size: 12,
                                  ),
                                ),
                              if (comingSoon)
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        theme.colorScheme.secondaryContainer,
                                        theme.colorScheme.secondaryContainer.withOpacity(0.8),
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                    boxShadow: [
                                      BoxShadow(
                                        color: theme.colorScheme.shadow.withOpacity(0.1),
                                        blurRadius: 4,
                                        offset: const Offset(0, 1),
                                      ),
                                    ],
                                  ),
                                  child: Text(
                                    'Soon',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: theme.colorScheme.onSecondaryContainer,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 10,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                      
                      const Spacer(),
                      
                      // Content Section
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Title
                          Text(
                            section['title'] as String,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: isCompleted 
                                ? (section['color'] as Color)
                                : theme.colorScheme.onSurface,
                              fontSize: 16,
                            ),
                          ),
                          
                          const SizedBox(height: 4),
                          
                          // Subtitle
                          Text(
                            section['subtitle'] as String,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: isCompleted 
                                ? (section['color'] as Color).withOpacity(0.7)
                                : theme.colorScheme.onSurfaceVariant,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          
                          const SizedBox(height: 8),
                          
                          // Bottom Row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // Description
                              Expanded(
                                child: Text(
                                  section['description'] as String,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant,
                                    fontSize: 11,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              
                              // Count Badge
                              if (count != null && count > 0)
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        (section['color'] as Color).withOpacity(0.2),
                                        (section['color'] as Color).withOpacity(0.1),
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: (section['color'] as Color).withOpacity(0.3),
                                      width: 1,
                                    ),
                                  ),
                                  child: Text(
                                    '$count',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: (section['color'] as Color),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 11,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                
                // Completion Overlay
                if (isCompleted)
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: theme.colorScheme.primary.withOpacity(0.3),
                            blurRadius: 4,
                            offset: const Offset(0, 1),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 10,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}