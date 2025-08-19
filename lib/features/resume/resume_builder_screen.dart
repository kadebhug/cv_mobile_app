import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import '../../core/constants/app_constants.dart';
import 'sections/sections_exports.dart';
import '../../shared/models/models_exports.dart' as models;
import 'bloc/resume_creation_bloc.dart';
import 'bloc/resume_creation_event.dart';
import '../../shared/repositories/resume_repository.dart';
import '../../shared/repositories/resume_repository_impl.dart';
import '../../shared/services/validation_service.dart';
import '../../core/database/database.dart' as db;

enum ResumeMode { creating, editing }
enum OnboardingStep { templateSelection, personalDetails, professionalSummary, employmentHistory, education, skills, websitesSocials }

class ResumeBuilderScreen extends StatelessWidget {
  final ResumeMode mode;
  final Map<String, dynamic>? existingResume;

  const ResumeBuilderScreen({
    super.key,
    this.mode = ResumeMode.creating,
    this.existingResume,
  });

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<db.ResumeDatabase>(
          create: (context) => db.ResumeDatabase(),
        ),
        RepositoryProvider<ResumeRepository>(
          create: (context) => ResumeRepositoryImpl(
            context.read<db.ResumeDatabase>(),
          ),
        ),
      ],
      child: BlocProvider(
        create: (context) {
          final bloc = ResumeCreationBloc(
            resumeRepository: context.read<ResumeRepository>(),
            validationService: ValidationService(),
          );
          
          // Initialize or load existing resume
          if (mode == ResumeMode.editing && existingResume != null) {
            bloc.add(LoadExistingResume(resumeId: existingResume!['id']));
          } else {
            bloc.add(InitializeResumeCreation(template: 'professional'));
          }
          
          return bloc;
        },
        child: _ResumeBuilderScreenContent(
          mode: mode,
          existingResume: existingResume,
        ),
      ),
    );
  }
}

class _ResumeBuilderScreenContent extends StatefulWidget {
  final ResumeMode mode;
  final Map<String, dynamic>? existingResume;

  const _ResumeBuilderScreenContent({
    required this.mode,
    this.existingResume,
  });

  @override
  State<_ResumeBuilderScreenContent> createState() => _ResumeBuilderScreenState();
}

class _ResumeBuilderScreenState extends State<_ResumeBuilderScreenContent> {
  final _formKey = GlobalKey<FormState>();
  
  // Current mode (can change from creating to editing)
  late ResumeMode _currentMode;
  
  // Onboarding state
  OnboardingStep _currentStep = OnboardingStep.templateSelection;
  double _progress = 0.14; // 1/7 steps = ~14%
  
  // Template selection
  String _selectedTemplate = 'professional';
  
  // Editing state
  final Map<String, bool> _expandedSections = {
    'templateSelection': false,
    'personalDetails': false,
    'professionalSummary': false,
    'employmentHistory': false,
    'education': false,
    'skills': false,
    'websitesSocials': false,
    'hobbies': false,
    'courses': false,
    'languages': false,
    'references': false,
    'custom': false,
  };

  // Resume data
  final Map<String, dynamic> _resumeData = {};
  
  // Generate or use existing resume ID
  late final String _resumeId;

  @override
  void initState() {
    super.initState();
    _currentMode = widget.mode;
    
    // Initialize resume ID
    if (widget.mode == ResumeMode.editing && widget.existingResume != null) {
      _resumeData.addAll(widget.existingResume!);
      _resumeId = widget.existingResume!['id'] ?? const Uuid().v4();
      // If editing, start with personal details instead of template selection
      _currentStep = OnboardingStep.personalDetails;
    } else {
      _resumeId = const Uuid().v4();
      _resumeData['id'] = _resumeId;
    }
    
    _updateProgress();
  }

  void _updateProgress() {
    if (_currentMode == ResumeMode.creating) {
      _progress = (_currentStep.index + 1) / OnboardingStep.values.length;
    }
  }

  void _onTemplateSelected(String templateId) {
    setState(() {
      _selectedTemplate = templateId;
    });
    // Store the selected template in resume data
    _resumeData['template'] = templateId;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: _currentMode == ResumeMode.creating 
          ? _buildOnboardingBody() 
          : _buildEditingBody(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    String title;
    if (_currentMode == ResumeMode.creating) {
      switch (_currentStep) {
        case OnboardingStep.templateSelection:
          title = 'Choose Template';
          break;
        case OnboardingStep.personalDetails:
          title = 'Personal Details';
          break;
        case OnboardingStep.professionalSummary:
          title = 'Professional Summary';
          break;
        case OnboardingStep.employmentHistory:
          title = 'Employment History';
          break;
        case OnboardingStep.education:
          title = 'Education';
          break;
        case OnboardingStep.skills:
          title = 'Skills';
          break;
        case OnboardingStep.websitesSocials:
          title = 'Websites & Socials';
          break;
      }
    } else {
      title = 'Edit Resume';
    }

    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.black),
        onPressed: () => Navigator.of(context).pop(),
      ),
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
      ),
      centerTitle: true,
    );
  }

  Widget _buildOnboardingBody() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildProgressSection(),
          const SizedBox(height: 30),
          _buildCurrentOnboardingStep(),
          const SizedBox(height: 40),
          _buildNavigationButtons(),
        ],
      ),
    );
  }

  Widget _buildEditingBody() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildEditingHeader(),
          const SizedBox(height: 24),
          _buildAllSections(),
          const SizedBox(height: 40),
          _buildAddSectionButton(),
        ],
      ),
    );
  }

  Widget _buildProgressSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(
              Icons.check_circle,
              color: Colors.green,
              size: 16,
            ),
            const SizedBox(width: 8),
            const Text(
              'Autosaved',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
            const Spacer(),
            Text(
              '${(_progress * 100).toInt()}%',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: _progress,
          backgroundColor: Colors.grey[200],
          valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF8B5CF6)),
        ),
        const SizedBox(height: 8),
        Text(
          'Step ${_currentStep.index + 1} of ${OnboardingStep.values.length}',
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }

  Widget _buildCurrentOnboardingStep() {
    switch (_currentStep) {
      case OnboardingStep.templateSelection:
        return TemplateSelectionSection(
          onTemplateSelected: _onTemplateSelected,
          selectedTemplate: _selectedTemplate,
        );
      case OnboardingStep.personalDetails:
        return PersonalDetailsSection(
          formKey: _formKey,
          resumeId: _resumeId,
          initialPhotoPath: _resumeData['photoPath'],
          onPhotoChanged: _onPhotoChanged,
        );
      case OnboardingStep.professionalSummary:
        return ProfessionalSummarySection();
      case OnboardingStep.employmentHistory:
        return EmploymentHistorySection();
      case OnboardingStep.education:
        return EducationSection();
      case OnboardingStep.skills:
        return SkillsSection();
      case OnboardingStep.websitesSocials:
        return WebsitesSocialsSection();
    }
  }

  Widget _buildEditingHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Resume Sections',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Expand sections to edit your resume content',
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }

  Widget _buildAllSections() {
    return Column(
      children: [
        _buildCollapsibleSection(
          'Template Selection',
          'templateSelection',
          Icons.brush,
          TemplatePreviewSection(
            selectedTemplate: _selectedTemplate,
            onChangeTemplate: _showTemplateSelectionDialog,
          ),
        ),
        const SizedBox(height: 16),
        _buildCollapsibleSection(
          'Personal Details',
          'personalDetails',
          Icons.person,
          PersonalDetailsSection(
            formKey: _formKey,
            resumeId: _resumeId,
            initialPhotoPath: _resumeData['photoPath'],
            onPhotoChanged: _onPhotoChanged,
          ),
        ),
        const SizedBox(height: 16),
        _buildCollapsibleSection(
          'Professional Summary',
          'professionalSummary',
          Icons.description,
          ProfessionalSummarySection(),
        ),
        const SizedBox(height: 16),
        _buildCollapsibleSection(
          'Employment History',
          'employmentHistory',
          Icons.work,
          EmploymentHistorySection(),
        ),
        const SizedBox(height: 16),
        _buildCollapsibleSection(
          'Education',
          'education',
          Icons.school,
          EducationSection(),
        ),
        const SizedBox(height: 16),
        _buildCollapsibleSection(
          'Skills',
          'skills',
          Icons.psychology,
          SkillsSection(),
        ),
        const SizedBox(height: 16),
        _buildCollapsibleSection(
          'Projects',
          'projects',
          Icons.folder,
          const ProjectsSection(),
        ),
        const SizedBox(height: 16),
        _buildCollapsibleSection(
          'Certifications',
          'certifications',
          Icons.verified,
          const CertificationsSection(),
        ),
        const SizedBox(height: 16),
        _buildCollapsibleSection(
          'Websites & Socials',
          'websitesSocials',
          Icons.link,
          WebsitesSocialsSection(),
        ),
        const SizedBox(height: 16),
        _buildCollapsibleSection(
          'Hobbies',
          'hobbies',
          Icons.sports_esports,
          HobbiesSection(),
        ),
        const SizedBox(height: 16),
        _buildCollapsibleSection(
          'Courses',
          'courses',
          Icons.menu_book,
          CoursesSection(),
        ),
        const SizedBox(height: 16),
        _buildCollapsibleSection(
          'Languages',
          'languages',
          Icons.language,
          LanguagesSection(),
        ),
        const SizedBox(height: 16),
        _buildCollapsibleSection(
          'References',
          'references',
          Icons.people,
          ReferencesSection(),
        ),
        const SizedBox(height: 16),
        _buildCollapsibleSection(
          'Custom Section',
          'custom',
          Icons.add_circle_outline,
          const CustomSectionWidget(),
        ),
      ],
    );
  }

  void _showTemplateSelectionDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            constraints: const BoxConstraints(maxHeight: 600),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: const BoxDecoration(
                    color: Color(0xFF8B5CF6),
                    borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.brush,
                        color: Colors.white,
                        size: 24,
                      ),
                      SizedBox(width: 12),
                      Text(
                        'Change Template',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                Flexible(
                  child: TemplateSelectionSection(
                    selectedTemplate: _selectedTemplate,
                    onTemplateSelected: (templateId) {
                      setState(() {
                        _selectedTemplate = templateId;
                        _resumeData['template'] = templateId;
                      });
                      Navigator.of(context).pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Template changed to ${_getTemplateName(templateId)}'),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  String _getTemplateName(String templateId) {
    final template = models.ResumeTemplate.getById(templateId);
    return template?.name ?? 'Professional';
  }

  Widget _buildCollapsibleSection(
    String title,
    String sectionKey,
    IconData icon,
    Widget content,
  ) {
    final isExpanded = _expandedSections[sectionKey] ?? false;
    
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          InkWell(
            onTap: () {
              setState(() {
                _expandedSections[sectionKey] = !isExpanded;
              });
            },
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Container(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(
                    icon,
                    color: const Color(0xFF8B5CF6),
                    size: 20,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  Icon(
                    isExpanded ? Icons.expand_less : Icons.expand_more,
                    color: Colors.grey[600],
                  ),
                ],
              ),
            ),
          ),
          if (isExpanded) ...[
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.all(16),
              child: content,
            ),
          ],
        ],
      ),
    );
  }





  String _getNextSectionName() {
    switch (_currentStep) {
      case OnboardingStep.templateSelection:
        return 'Personal Details';
      case OnboardingStep.personalDetails:
        return 'Professional Summary';
      case OnboardingStep.professionalSummary:
        return 'Employment History';
      case OnboardingStep.employmentHistory:
        return 'Education';
      case OnboardingStep.education:
        return 'Skills';
      case OnboardingStep.skills:
        return 'Websites & Socials';
      case OnboardingStep.websitesSocials:
        return 'Complete Resume';
    }
  }

  String _getPreviousSectionName() {
    switch (_currentStep) {
      case OnboardingStep.templateSelection:
        return 'Back';
      case OnboardingStep.personalDetails:
        return 'Template Selection';
      case OnboardingStep.professionalSummary:
        return 'Personal Details';
      case OnboardingStep.employmentHistory:
        return 'Professional Summary';
      case OnboardingStep.education:
        return 'Employment History';
      case OnboardingStep.skills:
        return 'Education';
      case OnboardingStep.websitesSocials:
        return 'Skills';
    }
  }

  Widget _buildNavigationButtons() {
    return Column(
      children: [
        // Previous button (only show if not on first step)
        if (_currentStep != OnboardingStep.templateSelection) ...[
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFF8B5CF6)),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: _handlePreviousStep,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppConstants.spacingM,
                    vertical: AppConstants.spacingM,
                  ),
                  child: Center(
                    child: Text(
                      'GO TO ${_getPreviousSectionName().toUpperCase()}',
                      style: const TextStyle(
                        color: Color(0xFF8B5CF6),
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
        // Next button
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: AppConstants.primaryGradient,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Container(
            margin: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Theme.of(context).colorScheme.surface,
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(10),
                onTap: _handleNextStep,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppConstants.spacingM,
                    vertical: AppConstants.spacingM,
                  ),
                  child: Center(
                    child: Text(
                      _currentStep == OnboardingStep.websitesSocials 
                          ? 'COMPLETE RESUME' 
                          : 'GO TO ${_getNextSectionName().toUpperCase()}',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurface,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAddSectionButton() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF8B5CF6)),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            // Show section selection dialog
          },
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.spacingM,
              vertical: AppConstants.spacingM,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.add_circle_outline,
                  color: Color(0xFF8B5CF6),
                ),
                const SizedBox(width: 8),
                Text(
                  'ADD SECTION',
                  style: TextStyle(
                    color: const Color(0xFF8B5CF6),
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _onPhotoChanged(String? photoPath) {
    setState(() {
      if (photoPath != null) {
        _resumeData['photoPath'] = photoPath;
      } else {
        _resumeData.remove('photoPath');
      }
    });
  }

  void _handleNextStep() {
    // Only validate if the current step has a form that needs validation
    bool shouldProceed = true;
    
    if (_currentStep == OnboardingStep.templateSelection) {
      // Template selection needs a template to be selected
      shouldProceed = _selectedTemplate.isNotEmpty;
      if (!shouldProceed) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please select a template before proceeding'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    } else if (_currentStep == OnboardingStep.personalDetails) {
      // Personal details has a form that needs validation
      shouldProceed = _formKey.currentState?.validate() ?? false;
    }
    // Other steps don't have forms that need validation, so proceed directly
    
    if (shouldProceed) {
      if (_currentStep == OnboardingStep.websitesSocials) {
        // Complete onboarding and switch to editing mode
        setState(() {
          _currentMode = ResumeMode.editing;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Resume created successfully! You can now edit all sections.'),
            duration: Duration(seconds: 3),
          ),
        );
      } else {
        // Move to next onboarding step
        setState(() {
          _currentStep = OnboardingStep.values[_currentStep.index + 1];
          _updateProgress();
        });
      }
    }
  }

  void _handlePreviousStep() {
    if (_currentStep != OnboardingStep.templateSelection) {
      setState(() {
        _currentStep = OnboardingStep.values[_currentStep.index - 1];
        _updateProgress();
      });
    }
  }
}
