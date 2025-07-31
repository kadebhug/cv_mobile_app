import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:reorderable_grid_view/reorderable_grid_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:async';
import '../../../../shared/models/resume_models.dart';
import '../../../../shared/services/skills_service.dart';
import '../../../../core/database/database.dart' as db;
import '../../../../core/constants/app_constants.dart';
import '../../../../shared/services/resume_dao.dart';
import '../../../../shared/services/sample_data_service.dart';

class SkillsSection extends StatefulWidget {
  final List<Skill> skills;
  final String resumeId;
  final Function(List<Skill>) onSave;

  const SkillsSection({
    super.key,
    required this.skills,
    required this.resumeId,
    required this.onSave,
  });

  @override
  State<SkillsSection> createState() => _SkillsSectionState();
}

class _SkillsSectionState extends State<SkillsSection>
    with TickerProviderStateMixin {
  late List<Skill> _skills;
  late SkillsService _skillsService;
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  StreamSubscription<List<Skill>>? _skillsSubscription;

  @override
  void initState() {
    super.initState();

    print('SkillsSection: initState - skills: ${widget.skills}');
    _skills = List.from(widget.skills);
    
    // Initialize animations
    _fadeController = AnimationController(
      duration: AppConstants.animationNormal,
      vsync: this,
    );
    _slideController = AnimationController(
      duration: AppConstants.animationNormal,
      vsync: this,
    );
    
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));
    
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));
    
    // Start animations
    _fadeController.forward();
    _slideController.forward();
    
    // Safely get database with null check
    final database = context.read<db.ResumeDatabase>();
    if (database != null) {
      _skillsService = SkillsService(database);
      _loadSkillsFromDatabase();
    } else {
      print('SkillsSection: Database is null, cannot initialize skills service');
      _skills = [];
    }
  }

  @override
  void dispose() {
    _skillsSubscription?.cancel();
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  Future<void> _loadSkillsFromDatabase() async {
    try {
      print('SkillsSection: Loading skills for resume: ${widget.resumeId}');
      
      // Cancel any existing subscription
      _skillsSubscription?.cancel();
      
      final skillsStream = _skillsService.getSkillsStream(widget.resumeId);
      
      _skillsSubscription = skillsStream.listen((skills) {
        print('SkillsSection: Skills stream update: ${skills.length} skills');
        if (mounted) {
          setState(() {
            _skills = skills;
          });
        }
      }, onError: (error) {
        print('SkillsSection: Error in skills stream: $error');
        if (mounted) {
          setState(() {
            _skills = [];
          });
          _showErrorSnackBar('Error loading skills: $error');
        }
      });
    } catch (e) {
      print('SkillsSection: Error loading skills: $e');
      if (mounted) {
        setState(() {
          _skills = [];
        });
        _showErrorSnackBar('Error loading skills: $e');
      }
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppConstants.errorColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusM),
        ),
      ),
    );
  }

  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppConstants.successColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusM),
        ),
      ),
    );
  }

  // Debug method to show current skills info
  void _showDebugInfo() {
    print('SkillsSection: Debug info - Current skills count: ${_skills.length}');
    for (int i = 0; i < _skills.length; i++) {
      final skill = _skills[i];
      print('SkillsSection: Skill $i - ID: ${skill.id}, Name: ${skill.name}, Category: ${skill.category}, ResumeId: ${skill.resumeId}');
    }
    
    if (mounted) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Current Skills'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Resume ID: ${widget.resumeId}'),
              Text('Skills Count: ${_skills.length}'),
              const SizedBox(height: 8),
              if (_skills.isEmpty)
                const Text('No skills found. Try generating sample data.')
              else
                ..._skills.map((skill) => Text('• ${skill.name} (${skill.category}) - Level ${skill.proficiencyLevel}')),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
            if (_skills.isEmpty)
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  _loadSampleData();
                },
                child: const Text('Load Sample Data'),
              ),
          ],
        ),
      );
    }
  }

  // Load sample data if no skills exist
  Future<void> _loadSampleData() async {
    try {
      print('SkillsSection: Loading sample data for resume: ${widget.resumeId}');
      
      // Check if we need to create sample data
      if (_skills.isEmpty) {
        final database = context.read<db.ResumeDatabase>();
        if (database != null) {
          final resumeService = ResumeService(database);
          final sampleDataService = SampleDataService(resumeService);
          
          // Check if sample data exists
          final hasSampleData = await sampleDataService.hasSampleData();
          
          if (!hasSampleData) {
            print('SkillsSection: Generating sample data');
            await sampleDataService.generateSampleData();
            _showSuccessSnackBar('Sample data loaded successfully!');
          } else {
            print('SkillsSection: Sample data already exists');
            _showSuccessSnackBar('Sample data already available!');
          }
          
          // Reload skills from database
          await _loadSkillsFromDatabase();
        }
      }
    } catch (e) {
      print('SkillsSection: Error loading sample data: $e');
      _showErrorSnackBar('Error loading sample data: $e');
    }
  }

  void _addSkill() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => SkillForm(
        skill: null,
        resumeId: widget.resumeId,
        onSave: (skill) async {
          try {
            final newSkill = skill.copyWith(
              orderIndex: _skills.length,
            );
            await _skillsService.saveSkill(newSkill);
            Navigator.pop(context);
            _showSuccessSnackBar('Skill added successfully!');
          } catch (e) {
            _showErrorSnackBar('Error adding skill: $e');
          }
        },
      ),
    );
  }

  void _editSkill(Skill skill) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => SkillForm(
        skill: skill,
        resumeId: widget.resumeId,
        onSave: (updatedSkill) async {
          try {
            await _skillsService.saveSkill(updatedSkill);
            Navigator.pop(context);
            _showSuccessSnackBar('Skill updated successfully!');
          } catch (e) {
            _showErrorSnackBar('Error updating skill: $e');
          }
        },
      ),
    );
  }

  Future<void> _deleteSkill(Skill skill) async {
    try {
      await _skillsService.deleteSkill(skill.id);
      _showSuccessSnackBar('Skill deleted successfully!');
    } catch (e) {
      _showErrorSnackBar('Error deleting skill: $e');
    }
  }

  Future<void> _duplicateSkill(Skill skill) async {
    try {
      final newSkill = skill.copyWith(
        id: '',
        orderIndex: _skills.length,
      );
      await _skillsService.saveSkill(newSkill);
      _showSuccessSnackBar('Skill duplicated successfully!');
    } catch (e) {
      _showErrorSnackBar('Error duplicating skill: $e');
    }
  }

  Future<void> _reorderSkills(int oldIndex, int newIndex) async {
    try {
      if (oldIndex < newIndex) {
        newIndex -= 1;
      }
      final item = _skills.removeAt(oldIndex);
      _skills.insert(newIndex, item);
      
      // Update order indices
      for (int i = 0; i < _skills.length; i++) {
        _skills[i] = _skills[i].copyWith(orderIndex: i);
      }
      
      await _skillsService.saveSkills(_skills);
    } catch (e) {
      _showErrorSnackBar('Error reordering skills: $e');
    }
  }

  Future<void> _reorderCategorySkills(String category, int oldIndex, int newIndex) async {
    final categorySkills = _getSkillsByCategory(category);

    if (oldIndex < newIndex) {
      newIndex -= 1;
    }
    
    final skillToMove = categorySkills.removeAt(oldIndex);
    categorySkills.insert(newIndex, skillToMove);

    int categoryStartIndex = _skills.indexWhere((skill) => skill.category == category);
    
    _skills.removeWhere((skill) => skill.category == category);

    _skills.insertAll(categoryStartIndex, categorySkills);

    for (int i = 0; i < _skills.length; i++) {
      _skills[i] = _skills[i].copyWith(orderIndex: i);
    }

    try {
      await _skillsService.saveSkills(_skills);
    } catch (e) {
       _showErrorSnackBar('Error reordering skills: $e');
    }
  }

  Future<void> _saveSkills() async {
    try {
      await _skillsService.replaceSkills(widget.resumeId, _skills);
      widget.onSave(_skills);
      _showSuccessSnackBar('Skills section saved successfully!');
    } catch (e) {
      _showErrorSnackBar('Error saving skills: $e');
    }
  }

  List<Skill> _getSkillsByCategory(String category) {
    return _skills.where((skill) => skill.category == category).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      backgroundColor: AppConstants.backgroundColor,
      appBar: AppBar(
        title: const Text('Skills'),
        backgroundColor: AppConstants.surfaceColor,
        elevation: 0,
        actions: [
          // Debug button
          IconButton(
            onPressed: _showDebugInfo,
            icon: const Icon(Icons.info_outline),
            tooltip: 'Show Debug Info',
          ),
          Container(
            margin: const EdgeInsets.only(right: AppConstants.spacingM),
            child: ElevatedButton(
              onPressed: _saveSkills,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppConstants.primaryColor,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.spacingL,
                  vertical: AppConstants.spacingS,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppConstants.radiusM),
                ),
              ),
              child: const Text(
                'Save',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ],
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: Column(
            children: [
              // Header Section
              Container(
                padding: const EdgeInsets.all(AppConstants.spacingL),
                decoration: BoxDecoration(
                  color: AppConstants.surfaceColor,
                  border: Border(
                    bottom: BorderSide(
                      color: AppConstants.borderColor,
                      width: 1,
                    ),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Skills & Expertise',
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppConstants.textPrimary,
                            ),
                          ),
                          const SizedBox(height: AppConstants.spacingS),
                          Text(
                            'Showcase your technical and soft skills',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: AppConstants.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: AppConstants.primaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(AppConstants.radiusL),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppConstants.spacingM,
                        vertical: AppConstants.spacingS,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.psychology_outlined,
                            size: 16,
                            color: AppConstants.primaryColor,
                          ),
                          const SizedBox(width: AppConstants.spacingS),
                          Text(
                            '${_skills.length}',
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: AppConstants.primaryColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              
              // Add Skill Button
              Container(
                padding: const EdgeInsets.all(AppConstants.spacingL),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _addSkill,
                    icon: const Icon(Icons.add, size: 20),
                    label: const Text(
                      'Add New Skill',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppConstants.primaryColor,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                        vertical: AppConstants.spacingM,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppConstants.radiusL),
                      ),
                    ),
                  ),
                ),
              ),
              
              // Skills Content
              Expanded(
                child: _skills.isEmpty
                    ? _buildEmptyState(theme)
                    : _buildSkillsContent(theme),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(ThemeData theme) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.spacingXL),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(AppConstants.spacingL),
              decoration: BoxDecoration(
                color: AppConstants.primaryColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.psychology_outlined,
                size: 64,
                color: AppConstants.primaryColor,
              ),
            ),
            const SizedBox(height: AppConstants.spacingL),
            Text(
              'No skills added yet',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppConstants.textPrimary,
              ),
            ),
            const SizedBox(height: AppConstants.spacingM),
            Text(
              'Add your skills to showcase your expertise and capabilities to potential employers',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: AppConstants.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppConstants.spacingXL),
            ElevatedButton.icon(
              onPressed: _addSkill,
              icon: const Icon(Icons.add),
              label: const Text('Add Your First Skill'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppConstants.primaryColor,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.spacingL,
                  vertical: AppConstants.spacingM,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppConstants.radiusL),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSkillsContent(ThemeData theme) {
    // Get all unique categories from skills
    final categories = _skills.map((skill) => skill.category).toSet().toList();
    categories.sort(); // Sort alphabetically
    
    return ListView(
      padding: const EdgeInsets.all(AppConstants.spacingL),
      children: [
        // Build sections for each category
        ...categories.map((category) {
          return Column(
            children: [
              _buildCategorySection(category, _getCategoryIcon(category), theme),
              const SizedBox(height: AppConstants.spacingXL),
            ],
          );
        }).toList(),
        
        // Bottom spacing
        const SizedBox(height: AppConstants.spacingXXL),
      ],
    );
  }

  Widget _buildCategorySection(String category, IconData icon, ThemeData theme) {
    final categorySkills = _getSkillsByCategory(category);
    
    if (categorySkills.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Category Header
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.spacingM,
            vertical: AppConstants.spacingS,
          ),
          decoration: BoxDecoration(
            color: AppConstants.primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(AppConstants.radiusM),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 20,
                color: AppConstants.primaryColor,
              ),
              const SizedBox(width: AppConstants.spacingS),
              Text(
                category,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppConstants.primaryColor,
                ),
              ),
              const SizedBox(width: AppConstants.spacingS),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.spacingS,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: AppConstants.primaryColor,
                  borderRadius: BorderRadius.circular(AppConstants.radiusS),
                ),
                child: Text(
                  '${categorySkills.length}',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppConstants.spacingM),
        
        // Skills Grid
        ReorderableGridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 1,
          childAspectRatio: 4.0,
          mainAxisSpacing: AppConstants.spacingS,
          crossAxisSpacing: AppConstants.spacingS,
          children: categorySkills.map((skill) {
            return _buildSkillCard(skill, theme);
          }).toList(),
          onReorder: (oldIndex, newIndex) => _reorderCategorySkills(category, oldIndex, newIndex),
        ),
      ],
    );
  }

  Widget _buildSkillCard(Skill skill, ThemeData theme) {
    return Slidable(
      key: ValueKey(skill.id),
      endActionPane: ActionPane(
        motion: const ScrollMotion(),
        children: [
          SlidableAction(
            onPressed: (_) => _editSkill(skill),
            backgroundColor: AppConstants.primaryColor,
            foregroundColor: Colors.white,
            icon: Icons.edit,
            label: 'Edit',
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(AppConstants.radiusM),
              bottomLeft: Radius.circular(AppConstants.radiusM),
            ),
          ),
          SlidableAction(
            onPressed: (_) => _duplicateSkill(skill),
            backgroundColor: AppConstants.secondaryColor,
            foregroundColor: Colors.white,
            icon: Icons.copy,
            label: 'Duplicate',
          ),
          SlidableAction(
            onPressed: (_) => _deleteSkill(skill),
            backgroundColor: AppConstants.errorColor,
            foregroundColor: Colors.white,
            icon: Icons.delete,
            label: 'Delete',
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(AppConstants.radiusM),
              bottomRight: Radius.circular(AppConstants.radiusM),
            ),
          ),
        ],
      ),
      child: Container(
        decoration: BoxDecoration(
          color: AppConstants.surfaceColor,
          borderRadius: BorderRadius.circular(AppConstants.radiusL),
          border: Border.all(
            color: AppConstants.borderColor,
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.spacingL),
          child: Row(
            children: [
              // Skill Icon
              Container(
                padding: const EdgeInsets.all(AppConstants.spacingM),
                decoration: BoxDecoration(
                  color: AppConstants.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppConstants.radiusM),
                ),
                child: Icon(
                  _getSkillIcon(skill.category),
                  size: 24,
                  color: AppConstants.primaryColor,
                ),
              ),
              const SizedBox(width: AppConstants.spacingM),
              
              // Skill Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      skill.name,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppConstants.textPrimary,
                      ),
                    ),
                    const SizedBox(height: AppConstants.spacingXS),
                    Text(
                      skill.category,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AppConstants.primaryColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              
              // Proficiency Level
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    skill.proficiencyText,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: AppConstants.textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: AppConstants.spacingXS),
                  Row(
                    children: List.generate(5, (index) {
                      return Container(
                        margin: const EdgeInsets.only(right: 2),
                        child: Icon(
                          index < skill.proficiencyLevel
                              ? Icons.star
                              : Icons.star_border,
                          size: 16,
                          color: index < skill.proficiencyLevel
                              ? AppConstants.primaryColor
                              : AppConstants.borderColor,
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'technical skills':
      case 'mobile development':
      case 'programming languages':
      case 'web development':
        return Icons.code;
      case 'soft skills':
      case 'team leadership':
        return Icons.people;
      case 'languages':
        return Icons.language;
      case 'tools & technologies':
      case 'git':
        return Icons.build;
      case 'methodologies':
      case 'agile development':
        return Icons.work;
      default:
        return Icons.psychology_outlined;
    }
  }

  IconData _getSkillIcon(String category) {
    switch (category) {
      case 'Technical Skills':
        return Icons.code;
      case 'Soft Skills':
        return Icons.people;
      case 'Languages':
        return Icons.language;
      default:
        return Icons.psychology_outlined;
    }
  }
}

class SkillForm extends StatefulWidget {
  final Skill? skill;
  final String resumeId;
  final Future<void> Function(Skill) onSave;

  const SkillForm({
    super.key,
    this.skill,
    required this.resumeId,
    required this.onSave,
  });

  @override
  State<SkillForm> createState() => _SkillFormState();
}

class _SkillFormState extends State<SkillForm>
    with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormBuilderState>();
  int _proficiencyLevel = 3;
  late AnimationController _slideController;
  late Animation<Offset> _slideAnimation;

  static const List<String> _categories = [
    'Technical Skills',
    'Soft Skills',
    'Languages',
    'Other',
  ];

  static const Map<String, List<String>> _skillSuggestions = {
    'Technical Skills': [
      'JavaScript', 'Python', 'Java', 'C++', 'React', 'Node.js', 'SQL',
      'AWS', 'Docker', 'Kubernetes', 'Git', 'Machine Learning', 'Data Analysis',
      'UI/UX Design', 'Mobile Development', 'DevOps', 'Cybersecurity',
    ],
    'Soft Skills': [
      'Leadership', 'Communication', 'Problem Solving', 'Teamwork',
      'Time Management', 'Critical Thinking', 'Adaptability', 'Creativity',
      'Negotiation', 'Project Management', 'Customer Service', 'Analytical Thinking',
    ],
    'Languages': [
      'English', 'Spanish', 'French', 'German', 'Chinese', 'Japanese',
      'Korean', 'Arabic', 'Portuguese', 'Italian', 'Russian', 'Hindi',
    ],
    'Other': [
      'Microsoft Office', 'Adobe Creative Suite', 'Salesforce', 'QuickBooks',
      'Google Analytics', 'SEO', 'Content Writing', 'Public Speaking',
      'Event Planning', 'Budget Management', 'Research', 'Training',
    ],
  };

  @override
  void initState() {
    super.initState();
    _proficiencyLevel = widget.skill?.proficiencyLevel ?? 3;
    
    _slideController = AnimationController(
      duration: AppConstants.animationNormal,
      vsync: this,
    );
    
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));
    
    _slideController.forward();
  }

  @override
  void dispose() {
    _slideController.dispose();
    super.dispose();
  }

  Future<void> _saveSkill() async {
    final currentState = _formKey.currentState;
    if (currentState?.saveAndValidate() ?? false) {
      final formData = currentState!.value;
      
      final skill = Skill(
        id: widget.skill?.id ?? '',
        resumeId: widget.resumeId,
        name: formData['name'] ?? '',
        category: formData['category'] ?? '',
        proficiencyLevel: _proficiencyLevel,
        orderIndex: widget.skill?.orderIndex ?? 0,
      );

      await widget.onSave(skill);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SlideTransition(
        position: _slideAnimation,
        child: DraggableScrollableSheet(
          initialChildSize: 0.8,
          minChildSize: 0.6,
          maxChildSize: 0.95,
          builder: (context, scrollController) {
            return Container(
              decoration: BoxDecoration(
                color: AppConstants.surfaceColor,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(AppConstants.radiusXL),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 20,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Handle bar
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: AppConstants.spacingM),
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppConstants.borderColor,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  
                  // Header
                  Container(
                    padding: const EdgeInsets.all(AppConstants.spacingL),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: AppConstants.borderColor,
                          width: 1,
                        ),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.skill == null ? 'Add New Skill' : 'Edit Skill',
                              style: theme.textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppConstants.textPrimary,
                              ),
                            ),
                            const SizedBox(height: AppConstants.spacingXS),
                            Text(
                              widget.skill == null 
                                  ? 'Add a new skill to your resume'
                                  : 'Update your skill information',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: AppConstants.textSecondary,
                              ),
                            ),
                          ],
                        ),
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: Icon(
                            Icons.close,
                            color: AppConstants.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  // Form
                  Expanded(
                    child: SingleChildScrollView(
                      controller: scrollController,
                      padding: const EdgeInsets.all(AppConstants.spacingL),
                      child: FormBuilder(
                        key: _formKey,
                        initialValue: {
                          'name': widget.skill?.name ?? '',
                          'category': widget.skill?.category ?? 'Technical Skills',
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Skill Name
                            _buildFormField(
                              'name',
                              'Skill Name',
                              Icons.psychology_outlined,
                              validator: [
                                FormBuilderValidators.required(),
                              ],
                            ),
                            const SizedBox(height: AppConstants.spacingL),
                            
                            // Category
                            _buildDropdownField(
                              'category',
                              'Category',
                              Icons.category,
                              _categories,
                              validator: [
                                FormBuilderValidators.required(),
                              ],
                            ),
                            const SizedBox(height: AppConstants.spacingL),
                            
                            // Skill Suggestions
                            _buildSkillSuggestions(theme),
                            const SizedBox(height: AppConstants.spacingL),
                            
                            // Proficiency Level
                            _buildProficiencySection(theme),
                            const SizedBox(height: AppConstants.spacingXL),
                            
                            // Save button
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: _saveSkill,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppConstants.primaryColor,
                                  foregroundColor: Colors.white,
                                  elevation: 0,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: AppConstants.spacingM,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(AppConstants.radiusL),
                                  ),
                                ),
                                child: Text(
                                  widget.skill == null ? 'Add Skill' : 'Update Skill',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: AppConstants.spacingL),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildFormField(
    String name,
    String label,
    IconData icon, {
    List<FormFieldValidator<dynamic>>? validator,
  }) {
    return FormBuilderTextField(
      name: name,
      decoration: InputDecoration(
        labelText: '$label *',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusM),
        ),
        prefixIcon: Icon(icon, color: AppConstants.primaryColor),
        filled: true,
        fillColor: AppConstants.backgroundColor,
      ),
      validator: validator?.isNotEmpty == true
          ? FormBuilderValidators.compose(validator!)
          : null,
    );
  }

  Widget _buildDropdownField(
    String name,
    String label,
    IconData icon,
    List<String> items, {
    List<FormFieldValidator<dynamic>>? validator,
  }) {
    return FormBuilderDropdown<String>(
      name: name,
      decoration: InputDecoration(
        labelText: '$label *',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusM),
        ),
        prefixIcon: Icon(icon, color: AppConstants.primaryColor),
        filled: true,
        fillColor: AppConstants.backgroundColor,
      ),
      items: items
          .map((item) => DropdownMenuItem(
                value: item,
                child: Text(item),
              ))
          .toList(),
      validator: validator?.isNotEmpty == true
          ? FormBuilderValidators.compose(validator!)
          : null,
    );
  }

  Widget _buildSkillSuggestions(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Popular Skills',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppConstants.textPrimary,
          ),
        ),
        const SizedBox(height: AppConstants.spacingM),
        Wrap(
          spacing: AppConstants.spacingS,
          runSpacing: AppConstants.spacingS,
          children: _getSkillSuggestions().map((suggestion) {
            return ActionChip(
              label: Text(suggestion),
              onPressed: () {
                _formKey.currentState?.fields['name']?.didChange(suggestion);
              },
              backgroundColor: AppConstants.backgroundColor,
              labelStyle: TextStyle(
                color: AppConstants.textPrimary,
                fontWeight: FontWeight.w500,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppConstants.radiusM),
                side: BorderSide(
                  color: AppConstants.borderColor,
                  width: 1,
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildProficiencySection(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Proficiency Level',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppConstants.textPrimary,
          ),
        ),
        const SizedBox(height: AppConstants.spacingM),
        
        // Proficiency display
        Container(
          padding: const EdgeInsets.all(AppConstants.spacingM),
          decoration: BoxDecoration(
            color: AppConstants.backgroundColor,
            borderRadius: BorderRadius.circular(AppConstants.radiusM),
            border: Border.all(
              color: AppConstants.borderColor,
              width: 1,
            ),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _getProficiencyText(_proficiencyLevel),
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppConstants.textPrimary,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppConstants.spacingM,
                      vertical: AppConstants.spacingS,
                    ),
                    decoration: BoxDecoration(
                      color: AppConstants.primaryColor,
                      borderRadius: BorderRadius.circular(AppConstants.radiusM),
                    ),
                    child: Text(
                      '$_proficiencyLevel/5',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppConstants.spacingM),
              
              // Stars
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    child: Icon(
                      index < _proficiencyLevel
                          ? Icons.star
                          : Icons.star_border,
                      size: 32,
                      color: index < _proficiencyLevel
                          ? AppConstants.primaryColor
                          : AppConstants.borderColor,
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
        
        const SizedBox(height: AppConstants.spacingM),
        
        // Slider
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: AppConstants.primaryColor,
            inactiveTrackColor: AppConstants.borderColor,
            thumbColor: AppConstants.primaryColor,
            overlayColor: AppConstants.primaryColor.withOpacity(0.2),
            valueIndicatorColor: AppConstants.primaryColor,
            valueIndicatorTextStyle: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          child: Slider(
            value: _proficiencyLevel.toDouble(),
            min: 1,
            max: 5,
            divisions: 4,
            onChanged: (value) {
              setState(() {
                _proficiencyLevel = value.round();
              });
            },
          ),
        ),
        
        // Labels
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Beginner',
              style: theme.textTheme.bodySmall?.copyWith(
                color: AppConstants.textSecondary,
              ),
            ),
            Text(
              'Expert',
              style: theme.textTheme.bodySmall?.copyWith(
                color: AppConstants.textSecondary,
              ),
            ),
          ],
        ),
      ],
    );
  }

  List<String> _getSkillSuggestions() {
    final selectedCategory = _formKey.currentState?.value['category'] ?? 'Technical Skills';
    return _skillSuggestions[selectedCategory] ?? [];
  }

  String _getProficiencyText(int level) {
    switch (level) {
      case 1:
        return 'Beginner';
      case 2:
        return 'Elementary';
      case 3:
        return 'Intermediate';
      case 4:
        return 'Advanced';
      case 5:
        return 'Expert';
      default:
        return 'Intermediate';
    }
  }
} 