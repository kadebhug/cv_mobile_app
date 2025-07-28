import 'package:flutter/material.dart';
import 'package:printing/printing.dart';
import 'package:pdf/pdf.dart';
import 'dart:typed_data';

// Import your resume templates and services
import '../../../shared/models/resume_models.dart';
import '../../../shared/services/pdf_service.dart';
import '../../../shared/services/template_engine.dart';

class TemplatePreviewScreen extends StatefulWidget {
  final ResumeData resumeData;

  const TemplatePreviewScreen({
    super.key,
    required this.resumeData,
  });

  @override
  State<TemplatePreviewScreen> createState() => _TemplatePreviewScreenState();
}

class _TemplatePreviewScreenState extends State<TemplatePreviewScreen> {
  String selectedTemplate = 'classic';
  bool isGenerating = false;

  @override
  void initState() {
    super.initState();
    // Initialize the template system
    PDFService.initialize();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Resume Templates'),
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () => _shareResume(),
          ),
          IconButton(
            icon: const Icon(Icons.download),
            onPressed: () => _downloadResume(),
          ),
        ],
      ),
      body: Column(
        children: [
          // Template Selector
          _buildTemplateSelector(),
          
          // PDF Preview
          Expanded(
            child: _buildPDFPreview(),
          ),
        ],
      ),
    );
  }

  Widget _buildTemplateSelector() {
    return Container(
      height: 120,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Choose Template',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: TemplateFactory.getAvailableTemplates()
                  .map((templateId) => _buildTemplateCard(templateId))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTemplateCard(String templateId) {
    final template = TemplateFactory.getTemplate(templateId);
    final isSelected = selectedTemplate == templateId;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedTemplate = templateId;
        });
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
          color: isSelected ? Theme.of(context).primaryColor.withOpacity(0.1) : Colors.white,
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
        actions: [
          // Custom action to switch templates quickly
          PdfPreviewAction(
            icon: const Icon(Icons.palette),
            onPressed: (context, build, pageFormat) async {
              // Show template selector dialog
              await _showTemplateDialog();
            },
          ),
        ],
      ),
    );
  }

  Future<Uint8List> _generatePDF() async {
    return await PDFService.generateResumePDF(widget.resumeData, selectedTemplate);
  }

  Future<void> _shareResume() async {
    setState(() {
      isGenerating = true;
    });

    try {
      final pdfData = await _generatePDF();
      await Printing.sharePdf(
        bytes: pdfData,
        filename: 'resume_${DateTime.now().millisecondsSinceEpoch}.pdf',
      );
    } catch (e) {
      _showErrorDialog('Failed to share resume: $e');
    } finally {
      setState(() {
        isGenerating = false;
      });
    }
  }

  Future<void> _downloadResume() async {
    setState(() {
      isGenerating = true;
    });

    try {
      final pdfData = await _generatePDF();
      await Printing.layoutPdf(
        onLayout: (format) async => pdfData,
        name: 'resume_${DateTime.now().millisecondsSinceEpoch}.pdf',
      );
    } catch (e) {
      _showErrorDialog('Failed to download resume: $e');
    } finally {
      setState(() {
        isGenerating = false;
      });
    }
  }

  Future<void> _showTemplateDialog() async {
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
                final isSelected = selectedTemplate == templateId;

                return ListTile(
                  leading: Icon(_getTemplateIcon(templateId)),
                  title: Text(template.templateName),
                  subtitle: Text(template.description),
                  trailing: isSelected ? const Icon(Icons.check, color: Colors.green) : null,
                  onTap: () {
                    setState(() {
                      selectedTemplate = templateId;
                    });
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

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Error'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}

// Widget for template gallery (choosing templates before editing)
class TemplateGalleryScreen extends StatelessWidget {
  final Function(String templateId) onTemplateSelected;

  const TemplateGalleryScreen({
    Key? key,
    required this.onTemplateSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Choose Template'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.75,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: TemplateFactory.getAvailableTemplates().length,
          itemBuilder: (context, index) {
            final templateId = TemplateFactory.getAvailableTemplates()[index];
            final template = TemplateFactory.getTemplate(templateId);
            
            return _buildTemplatePreviewCard(
              context,
              templateId,
              template.templateName,
            );
          },
        ),
      ),
    );
  }

  Widget _buildTemplatePreviewCard(
    BuildContext context,
    String templateId,
    String templateName,
  ) {
    return GestureDetector(
      onTap: () => onTemplateSelected(templateId),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            // Template preview thumbnail
            Expanded(
              flex: 3,
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                  color: _getTemplateColor(templateId),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      _getTemplateIcon(templateId),
                      size: 48,
                      color: Colors.white,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Preview',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Template info
            Expanded(
              flex: 1,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      templateName,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _getTemplateDescription(templateId),
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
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
      default:
        return Icons.description;
    }
  }

  Color _getTemplateColor(String templateId) {
    switch (templateId) {
      case 'classic':
        return Colors.blueGrey;
      case 'modern':
        return Colors.blue;
      case 'minimal':
        return Colors.grey;
      case 'creative':
        return Colors.purple;
      case 'chronological':
        return Colors.indigo;
      case 'professional_sidebar':
        return Colors.teal;
      case 'timeline_sidebar':
        return Colors.deepPurple;
      default:
        return Colors.blueGrey;
    }
  }

  String _getTemplateDescription(String templateId) {
    switch (templateId) {
      case 'classic':
        return 'Traditional & Professional';
      case 'modern':
        return 'Creative & Contemporary';
      case 'minimal':
        return 'Clean & Simple';
      case 'creative':
        return 'Artistic & Unique';
      case 'chronological':
        return 'Traditional Chronological';
      case 'professional_sidebar':
        return 'Modern Sidebar Layout';
      case 'timeline_sidebar':
        return 'Timeline with Sidebar';
      default:
        return 'Professional Template';
    }
  }
}

// Integration with your existing app structure
class ResumeService {
  // Method to integrate with your Bloc/repository pattern
  static Future<String> exportResumeToPDF({
    required ResumeData resumeData,
    required String templateId,
    required String fileName,
  }) async {
    try {
      final pdfData = await PDFService.generateResumePDF(resumeData, templateId);
      
      // Save to device storage or upload to cloud
      // Implementation depends on your storage strategy
      
      return fileName;
    } catch (e) {
      throw Exception('Failed to export resume: $e');
    }
  }
  
  // Method to get template preview thumbnail
  static Future<Uint8List> getTemplatePreview({
    required String templateId,
    ResumeData? sampleData,
  }) async {
    final data = sampleData ?? PDFService.getSampleResumeData();
    return await PDFService.generateResumePDF(data, templateId);
  }
} 