import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:printing/printing.dart';
import 'package:pdf/pdf.dart';
import 'package:drift/drift.dart' as drift;
import 'dart:typed_data';

import '../../../../core/database/database.dart' as db;
import '../../../../shared/models/resume_models.dart';
import '../../../../shared/services/pdf_service.dart';
import '../../../../shared/services/template_engine.dart';
import '../../../../shared/services/resume_dao.dart';
import '../../../../shared/services/skills_service.dart';
import '../../../../shared/services/hobbies_service.dart';
import '../../../../shared/services/sample_data_service.dart';

class ResumePreviewPage extends StatefulWidget {
  final String resumeId;
  
  const ResumePreviewPage({super.key, required this.resumeId});

  @override
  State<ResumePreviewPage> createState() => _ResumePreviewPageState();
}

class _ResumePreviewPageState extends State<ResumePreviewPage> {
  ResumeData? _resumeData;
  String _selectedTemplate = 'classic';
  bool _isLoading = true;
  String? _error;
  bool _isUsingPlaceholderData = false;

  @override
  void initState() {
    super.initState();
    PDFService.initialize();
    _loadResumeData();
  }

  Future<void> _loadResumeData() async {
    try {
      setState(() {
        _isLoading = true;
        _error = null;
        _isUsingPlaceholderData = false;
      });

      final database = context.read<db.ResumeDatabase>();

      final resumeService = ResumeService(database);
      
      // Load resume
      final resume = await resumeService.resumeDao.getResumeById(widget.resumeId);
      
      if (resume == null) {
        // No resume found, use placeholder data
        _usePlaceholderData();
        return;
      }

      // Set the template from the resume
      _selectedTemplate = resume.template;

      // Load all sections
      final personalInfoData = await resumeService.personalInfoDao.getPersonalInfoByResumeId(widget.resumeId);
      final personalInfo = personalInfoData != null ? PersonalInfo(
        id: personalInfoData.id,
        resumeId: personalInfoData.resumeId,
        firstName: personalInfoData.firstName,
        lastName: personalInfoData.lastName,
        jobTitle: null, // jobTitle is not stored in the database
        email: personalInfoData.email,
        phone: personalInfoData.phone,
        address: personalInfoData.address,
        city: personalInfoData.city,
        state: personalInfoData.state,
        zipCode: personalInfoData.zipCode,
        country: personalInfoData.country,
        summary: personalInfoData.summary,
        photoPath: personalInfoData.photoPath,
        linkedinUrl: personalInfoData.linkedinUrl,
        websiteUrl: personalInfoData.websiteUrl,
      ) : null;

      final experiencesStream = resumeService.experienceDao.getExperiencesByResumeId(widget.resumeId);
      final experiencesData = await experiencesStream.first;
      final experiences = experiencesData.map((exp) => Experience(
        id: exp.id,
        resumeId: exp.resumeId,
        companyName: exp.companyName,
        jobTitle: exp.jobTitle,
        location: exp.location,
        startDate: exp.startDate,
        endDate: exp.endDate,
        isCurrent: exp.isCurrent,
        description: exp.description,
        orderIndex: exp.orderIndex,
      )).toList();

      final educationStream = resumeService.educationDao.getEducationByResumeId(widget.resumeId);
      final educationData = await educationStream.first;
      final education = educationData.map((edu) => Education(
        id: edu.id,
        resumeId: edu.resumeId,
        schoolName: edu.schoolName,
        degree: edu.degree,
        fieldOfStudy: edu.fieldOfStudy,
        location: edu.location,
        startDate: edu.startDate,
        endDate: edu.endDate,
        isCurrent: edu.isCurrent,
        gpa: edu.gpa,
        honors: edu.honors,
        orderIndex: edu.orderIndex,
      )).toList();

      final projectsStream = resumeService.projectsDao.getProjectsByResumeId(widget.resumeId);
      final projectsData = await projectsStream.first;
      final projects = projectsData.map((proj) => Project(
        id: proj.id,
        resumeId: proj.resumeId,
        name: proj.name,
        description: proj.description,
        technologies: proj.technologies,
        url: proj.url,
        startDate: proj.startDate,
        endDate: proj.endDate,
        isCurrent: proj.isCurrent,
        orderIndex: proj.orderIndex,
      )).toList();

      final certificationsStream = resumeService.certificationsDao.getCertificationsByResumeId(widget.resumeId);
      final certificationsData = await certificationsStream.first;
      final certifications = certificationsData.map((cert) => Certification(
        id: cert.id,
        resumeId: cert.resumeId,
        name: cert.name,
        issuingOrganization: cert.issuingOrganization,
        issueDate: cert.issueDate,
        expiryDate: cert.expiryDate,
        credentialId: cert.credentialId,
        url: cert.url,
        orderIndex: cert.orderIndex,
      )).toList();

      final languagesStream = resumeService.languagesDao.getLanguagesByResumeId(widget.resumeId);
      final languagesData = await languagesStream.first;
      final languages = languagesData.map((lang) => Language(
        id: lang.id,
        resumeId: lang.resumeId,
        name: lang.name,
        proficiency: lang.proficiency,
        orderIndex: lang.orderIndex,
      )).toList();

      final customSectionsStream = resumeService.customSectionsDao.getCustomSectionsByResumeId(widget.resumeId);
      final customSectionsData = await customSectionsStream.first;
      final customSections = customSectionsData.map((section) => CustomSection(
        id: section.id,
        resumeId: section.resumeId,
        title: section.title,
        content: section.content,
        orderIndex: section.orderIndex,
      )).toList();

      // Load skills and hobbies using their respective services
      final skillsService = SkillsService(database);
      final skillsStream = skillsService.getSkillsStream(widget.resumeId);
      final skills = await skillsStream.first;

      final hobbiesService = HobbiesService(database);
      final hobbiesStream = hobbiesService.getHobbiesStream(widget.resumeId);
      final hobbies = await hobbiesStream.first;

      // Check if we have any meaningful data
      final hasData = personalInfo != null || 
                     experiences.isNotEmpty || 
                     education.isNotEmpty || 
                     skills.isNotEmpty || 
                     projects.isNotEmpty || 
                     certifications.isNotEmpty || 
                     languages.isNotEmpty || 
                     hobbies.isNotEmpty || 
                     customSections.isNotEmpty;

      if (!hasData) {
        // No meaningful data found, use placeholder data
        _usePlaceholderData();
        return;
      }

      // Create ResumeData object with user data
      final resumeData = ResumeData(
        personalInfo: personalInfo,
        experiences: experiences,
        education: education,
        skills: skills,
        projects: projects,
        certifications: certifications,
        languages: languages,
        hobbies: hobbies,
        customSections: customSections,
      );

      setState(() {
        _resumeData = resumeData;
        _isLoading = false;
        _isUsingPlaceholderData = false;
      });

    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error loading resume: $e')),
      );
    }
  }

  void _usePlaceholderData() {
    // Use sample data from SampleDataService
    final placeholderData = SampleDataService.getSampleResumeData();
    
    setState(() {
      _resumeData = placeholderData;
      _isLoading = false;
      _isUsingPlaceholderData = true;
    });

    // Show a snackbar to inform the user
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Using sample data for preview. Add your own information to see your personalized resume.'),
        duration: const Duration(seconds: 4),
        action: SnackBarAction(
          label: 'Dismiss',
          onPressed: () {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Resume Preview'),
        ),
        body: const Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (_error != null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Resume Preview'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline,
                size: 64,
                color: theme.colorScheme.error,
              ),
              const SizedBox(height: 16),
              Text(
                'Error loading resume',
                style: theme.textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(
                _error!,
                style: theme.textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _loadResumeData,
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    if (_resumeData == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Resume Preview'),
        ),
        body: const Center(
          child: Text('No resume data available'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Text(_resumeData!.personalInfo?.fullName ?? 'Resume Preview'),
            if (_isUsingPlaceholderData) ...[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.orange.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.orange),
                ),
                child: const Text(
                  'Sample',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.orange,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ],
        ),
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () => _showTemplateSelector(),
            icon: const Icon(Icons.palette),
            tooltip: 'Change Template',
          ),
          IconButton(
            onPressed: () => _shareResume(),
            icon: const Icon(Icons.share),
            tooltip: 'Share Resume',
          ),
          IconButton(
            onPressed: () => _downloadResume(),
            icon: const Icon(Icons.download),
            tooltip: 'Download Resume',
          ),
        ],
      ),
      body: Column(
        children: [
          // Template Selector
          _buildTemplateSelector(),
          
          // Placeholder data notice
          if (_isUsingPlaceholderData) _buildPlaceholderNotice(),
          
          // PDF Preview
          Expanded(
            child: _buildPDFPreview(),
          ),
        ],
      ),
    );
  }

  Widget _buildPlaceholderNotice() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.orange.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.orange.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Icon(
            Icons.info_outline,
            color: Colors.orange.shade700,
            size: 20,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'This preview shows sample data. Add your own information in the edit sections to see your personalized resume.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.orange.shade700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTemplateSelector() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Template',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 80,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: TemplateFactory.getAvailableTemplates()
                    .map((templateId) => _buildTemplateCard(templateId))
                    .toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTemplateCard(String templateId) {
    final template = TemplateFactory.getTemplate(templateId);
    final isSelected = _selectedTemplate == templateId;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedTemplate = templateId;
        });
        _saveTemplateSelection(templateId);
      },
      child: Container(
        width: 120,
        height: 60,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? Theme.of(context).primaryColor : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
          color: isSelected ? Theme.of(context).primaryColor.withValues(alpha: 0.1) : Colors.white,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              _getTemplateIcon(templateId),
              color: isSelected ? Theme.of(context).primaryColor : Colors.grey.shade600,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              template.templateName,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected ? Theme.of(context).primaryColor : Colors.grey.shade700,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  IconData _getTemplateIcon(String templateId) {
    switch (templateId) {
      case 'classic':
        return Icons.description;
      case 'modern':
        return Icons.design_services;
      case 'minimal':
        return Icons.minimize;
      case 'creative':
        return Icons.palette;
      case 'chronological':
        return Icons.schedule;
      case 'professional_sidebar':
        return Icons.view_sidebar;
      case 'timeline_sidebar':
        return Icons.timeline;
      case 'architect':
        return Icons.architecture;
      default:
        return Icons.description;
    }
  }

  Widget _buildPDFPreview() {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: PdfPreview(
        build: (format) => _generatePDF(),
        canChangePageFormat: false,
        canDebug: false,
        initialPageFormat: PdfPageFormat.a4,
        pdfFileName: 'resume_${DateTime.now().millisecondsSinceEpoch}.pdf',
      ),
    );
  }

  Future<Uint8List> _generatePDF() async {
    if (_resumeData == null) {
      throw Exception('No resume data available');
    }
    return await PDFService.generateResumePDF(_resumeData!, _selectedTemplate);
  }

  Future<void> _showTemplateSelector() async {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Select Template'),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: TemplateFactory.getAvailableTemplates().length,
              itemBuilder: (context, index) {
                final templateId = TemplateFactory.getAvailableTemplates()[index];
                final template = TemplateFactory.getTemplate(templateId);
                final isSelected = _selectedTemplate == templateId;

                return ListTile(
                  leading: Icon(_getTemplateIcon(templateId)),
                  title: Text(template.templateName),
                  subtitle: Text(template.description),
                  trailing: isSelected ? const Icon(Icons.check, color: Colors.green) : null,
                  onTap: () {
                    setState(() {
                      _selectedTemplate = templateId;
                    });
                    _saveTemplateSelection(templateId);
                    Navigator.of(context).pop();
                  },
                );
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _shareResume() async {
    if (_isUsingPlaceholderData) {
      _showPlaceholderDataWarning('share');
      return;
    }
    
    try {
      final pdfData = await _generatePDF();
      await Printing.sharePdf(
        bytes: pdfData,
        filename: 'resume_${DateTime.now().millisecondsSinceEpoch}.pdf',
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to share resume: $e')),
      );
    }
  }

  Future<void> _downloadResume() async {
    if (_isUsingPlaceholderData) {
      _showPlaceholderDataWarning('download');
      return;
    }
    
    try {
      final pdfData = await _generatePDF();
      await Printing.layoutPdf(
        onLayout: (format) async => pdfData,
        name: 'resume_${DateTime.now().millisecondsSinceEpoch}.pdf',
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to download resume: $e')),
      );
    }
  }

  void _showPlaceholderDataWarning(String action) {
    showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Sample Data Warning'),
          content: Text(
            'You are trying to $action a resume with sample data. This is not recommended for actual use. Please add your own information first.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                // Proceed with the action anyway
                if (action == 'share') {
                  _shareResumeWithPlaceholderData();
                } else if (action == 'download') {
                  _downloadResumeWithPlaceholderData();
                }
              },
              child: const Text('Continue Anyway'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _shareResumeWithPlaceholderData() async {
    try {
      final pdfData = await _generatePDF();
      await Printing.sharePdf(
        bytes: pdfData,
        filename: 'sample_resume_${DateTime.now().millisecondsSinceEpoch}.pdf',
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to share resume: $e')),
      );
    }
  }

  Future<void> _downloadResumeWithPlaceholderData() async {
    try {
      final pdfData = await _generatePDF();
      await Printing.layoutPdf(
        onLayout: (format) async => pdfData,
        name: 'sample_resume_${DateTime.now().millisecondsSinceEpoch}.pdf',
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to download resume: $e')),
      );
    }
  }

  Future<void> _saveTemplateSelection(String templateId) async {
    try {
      final database = context.read<db.ResumeDatabase>();
      final resumeService = ResumeService(database);
      final resume = await resumeService.resumeDao.getResumeById(widget.resumeId);
      if (resume == null) return;

      // Update the resume with the new template
      await resumeService.resumeDao.updateResume(
        db.ResumesCompanion(
          id: drift.Value(resume.id),
          title: drift.Value(resume.title),
          template: drift.Value(templateId),
          createdAt: drift.Value(resume.createdAt),
          updatedAt: drift.Value(DateTime.now()),
          isActive: drift.Value(resume.isActive),
        ),
      );
    } catch (e) {
      // Silently fail - template selection is not critical
      print('Failed to save template selection: $e');
    }
  }
}