import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';
import 'package:drift/drift.dart' hide Column;
import '../../../../core/constants/route_constants.dart';
import '../../../../shared/models/resume_models.dart' as models;
import '../../../../shared/services/resume_dao.dart';
import '../../../../core/database/database.dart' as db;

class ResumeCreatePage extends StatefulWidget {
  const ResumeCreatePage({super.key});

  @override
  State<ResumeCreatePage> createState() => _ResumeCreatePageState();
}

class _ResumeCreatePageState extends State<ResumeCreatePage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  String _selectedTemplate = 'chronological';
  bool _isCreating = false;

  final List<Map<String, dynamic>> templates = [
    {
      'id': 'chronological',
      'name': 'Chronological',
      'description': 'Traditional format with work experience listed in reverse chronological order. Perfect for candidates with a strong work history.',
      'icon': Icons.timeline,
      'color': Colors.blue,
      'features': ['Professional appearance', 'Easy to scan', 'Highlights career progression'],
      'bestFor': 'Experienced professionals',
    },
    {
      'id': 'functional',
      'name': 'Functional',
      'description': 'Focuses on skills and achievements rather than work history. Ideal for career changers or those with employment gaps.',
      'icon': Icons.psychology,
      'color': Colors.green,
      'features': ['Emphasizes skills', 'Hides employment gaps', 'Flexible format'],
      'bestFor': 'Career changers',
    },
    {
      'id': 'combination',
      'name': 'Combination',
      'description': 'Combines chronological and functional formats. Shows both skills and work history in a balanced way.',
      'icon': Icons.merge_type,
      'color': Colors.purple,
      'features': ['Balanced approach', 'Comprehensive view', 'Versatile format'],
      'bestFor': 'Mid-career professionals',
    },
    {
      'id': 'modern',
      'name': 'Modern',
      'description': 'Clean, contemporary design with visual elements. Stands out in creative and tech industries.',
      'icon': Icons.design_services,
      'color': Colors.orange,
      'features': ['Visual appeal', 'Creative layout', 'Industry-specific'],
      'bestFor': 'Creative professionals',
    },
    {
      'id': 'minimalist',
      'name': 'Minimalist',
      'description': 'Simple, clean design that focuses on content. Perfect for conservative industries.',
      'icon': Icons.format_align_left,
      'color': Colors.grey,
      'features': ['Clean design', 'Easy to read', 'Professional look'],
      'bestFor': 'Conservative industries',
    },
    {
      'id': 'executive',
      'name': 'Executive',
      'description': 'Sophisticated design for senior-level positions. Emphasizes leadership and strategic achievements.',
      'icon': Icons.work,
      'color': Colors.indigo,
      'features': ['Executive focus', 'Leadership emphasis', 'Strategic positioning'],
      'bestFor': 'Senior executives',
    },
  ];

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  Future<void> _createResume() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isCreating = true;
    });

    try {
      final resumeId = const Uuid().v4();
      print('ResumeCreatePage: Creating resume with ID: $resumeId');
      
      final resume = models.Resume(
        id: resumeId,
        title: _titleController.text.trim(),
        template: _selectedTemplate,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        isActive: true,
      );

      // Save to database
      final database = context.read<db.ResumeDatabase>();
      final resumeService = ResumeService(database);
      print('ResumeCreatePage: Saving resume to database...');
      
      final result = await resumeService.resumeDao.createResume(
        db.ResumesCompanion.insert(
          id: resumeId,
          title: resume.title,
          template: resume.template,
          createdAt: resume.createdAt,
          updatedAt: resume.updatedAt,
          isActive: Value(resume.isActive),
        ),
      );
      
      print('ResumeCreatePage: Resume saved successfully with result: $result');
      
      // Verify the resume was created by trying to retrieve it
      final createdResume = await resumeService.resumeDao.getResumeById(resumeId);
      print('ResumeCreatePage: Retrieved created resume: ${createdResume?.title}');

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Resume created successfully!'),
            backgroundColor: Colors.green,
          ),
        );
        
        // Navigate to edit page
        print('ResumeCreatePage: Navigating to edit page with ID: $resumeId');
        context.push(RouteConstants.resumeEditWithId(resumeId));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error creating resume: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isCreating = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create New Resume'),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16),
          children: [
            // Resume Title
            Text(
              'Resume Title',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _titleController,
              decoration: InputDecoration(
                hintText: 'e.g., Software Engineer Resume',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                prefixIcon: const Icon(Icons.title),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter a resume title';
                }
                return null;
              },
            ),
            const SizedBox(height: 24),

            // Template Selection
            Text(
              'Choose Template',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Select a template that best fits your industry and experience level',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface.withOpacity(0.6),
              ),
            ),
            const SizedBox(height: 16),

            // Template Grid
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.8,
              ),
              itemCount: templates.length,
              itemBuilder: (context, index) {
                final template = templates[index];
                final isSelected = _selectedTemplate == template['id'];
                
                return Card(
                  elevation: isSelected ? 4 : 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: isSelected
                        ? BorderSide(
                            color: template['color'],
                            width: 2,
                          )
                        : BorderSide.none,
                  ),
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        _selectedTemplate = template['id'];
                      });
                    },
                    borderRadius: BorderRadius.circular(12),
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: template['color'].withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              template['icon'],
                              size: 32,
                              color: template['color'],
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            template['name'],
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            template['description'],
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurface.withOpacity(0.6),
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                          ),
                          if (isSelected) ...[
                            const SizedBox(height: 8),
                            Icon(
                              Icons.check_circle,
                              color: template['color'],
                              size: 20,
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 32),

            // Create Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton.icon(
                onPressed: _isCreating ? null : _createResume,
                icon: _isCreating
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.add),
                label: Text(_isCreating ? 'Creating...' : 'Create Resume'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.colorScheme.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
          ),
        ),
      ),
    );
  }
}
