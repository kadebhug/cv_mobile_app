class ResumeTemplate {
  final String id;
  final String name;
  final String description;
  final String category;
  final String bestFor;
  final List<String> features;
  final Map<String, dynamic> styling;
  final String previewImagePath;

  const ResumeTemplate({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.bestFor,
    required this.features,
    required this.styling,
    required this.previewImagePath,
  });

  // Predefined templates
  static const List<ResumeTemplate> availableTemplates = [
    ResumeTemplate(
      id: 'professional',
      name: 'Professional',
      description: 'Clean, traditional layout perfect for corporate environments',
      category: 'corporate',
      bestFor: 'Corporate jobs, finance, consulting',
      features: [
        'Traditional format',
        'Easy to scan',
        'Professional appearance',
        'ATS-friendly',
        'Conservative design',
      ],
      styling: {
        'primaryColor': 0xFF2196F3, // Blue
        'secondaryColor': 0xFF1976D2,
        'fontFamily': 'Roboto',
        'layout': 'chronological',
      },
      previewImagePath: 'assets/images/templates/professional_preview.png',
    ),
    ResumeTemplate(
      id: 'modern',
      name: 'Modern',
      description: 'Contemporary design with visual elements for creative industries',
      category: 'creative',
      bestFor: 'Creative & tech, design, marketing',
      features: [
        'Visual appeal',
        'Creative layout',
        'Stand out',
        'Modern typography',
        'Color accents',
      ],
      styling: {
        'primaryColor': 0xFF9C27B0, // Purple
        'secondaryColor': 0xFF7B1FA2,
        'fontFamily': 'Inter',
        'layout': 'hybrid',
      },
      previewImagePath: 'assets/images/templates/modern_preview.png',
    ),
    ResumeTemplate(
      id: 'minimalist',
      name: 'Minimalist',
      description: 'Simple, clean design that focuses on content',
      category: 'minimal',
      bestFor: 'Conservative industries, academia, government',
      features: [
        'Clean design',
        'Easy to read',
        'Content-focused',
        'Minimal distractions',
        'Professional simplicity',
      ],
      styling: {
        'primaryColor': 0xFF757575, // Grey
        'secondaryColor': 0xFF616161,
        'fontFamily': 'Open Sans',
        'layout': 'functional',
      },
      previewImagePath: 'assets/images/templates/minimalist_preview.png',
    ),
    ResumeTemplate(
      id: 'executive',
      name: 'Executive',
      description: 'Sophisticated design emphasizing leadership and achievements',
      category: 'executive',
      bestFor: 'Senior executives, C-level, board members',
      features: [
        'Executive focus',
        'Leadership emphasis',
        'Strategic positioning',
        'Premium appearance',
        'Results-oriented',
      ],
      styling: {
        'primaryColor': 0xFF3F51B5, // Indigo
        'secondaryColor': 0xFF303F9F,
        'fontFamily': 'Playfair Display',
        'layout': 'combination',
      },
      previewImagePath: 'assets/images/templates/executive_preview.png',
    ),
    ResumeTemplate(
      id: 'creative',
      name: 'Creative',
      description: 'Bold, artistic layout for portfolios and creative roles',
      category: 'artistic',
      bestFor: 'Design & arts, portfolios, creative agencies',
      features: [
        'Artistic design',
        'Portfolio-style',
        'Creative impact',
        'Visual hierarchy',
        'Unique layout',
      ],
      styling: {
        'primaryColor': 0xFFFF9800, // Orange
        'secondaryColor': 0xFFF57C00,
        'fontFamily': 'Montserrat',
        'layout': 'creative',
      },
      previewImagePath: 'assets/images/templates/creative_preview.png',
    ),
    ResumeTemplate(
      id: 'academic',
      name: 'Academic',
      description: 'Structured format ideal for research and academic positions',
      category: 'academic',
      bestFor: 'Research & academia, publications, grants',
      features: [
        'Research-focused',
        'Publication emphasis',
        'Academic structure',
        'Citation-friendly',
        'Scholarly appearance',
      ],
      styling: {
        'primaryColor': 0xFF4CAF50, // Green
        'secondaryColor': 0xFF388E3C,
        'fontFamily': 'Times New Roman',
        'layout': 'functional',
      },
      previewImagePath: 'assets/images/templates/academic_preview.png',
    ),
  ];

  // Get template by ID
  static ResumeTemplate? getById(String id) {
    try {
      return availableTemplates.firstWhere((template) => template.id == id);
    } catch (e) {
      return null;
    }
  }

  // Get templates by category
  static List<ResumeTemplate> getByCategory(String category) {
    return availableTemplates.where((template) => template.category == category).toList();
  }

  // Get all categories
  static List<String> getCategories() {
    return availableTemplates.map((template) => template.category).toSet().toList();
  }

  // Convert to Map for storage
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'category': category,
      'bestFor': bestFor,
      'features': features,
      'styling': styling,
      'previewImagePath': previewImagePath,
    };
  }

  // Create from Map
  factory ResumeTemplate.fromMap(Map<String, dynamic> map) {
    return ResumeTemplate(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      category: map['category'] ?? '',
      bestFor: map['bestFor'] ?? '',
      features: List<String>.from(map['features'] ?? []),
      styling: Map<String, dynamic>.from(map['styling'] ?? {}),
      previewImagePath: map['previewImagePath'] ?? '',
    );
  }

  @override
  String toString() {
    return 'ResumeTemplate(id: $id, name: $name, category: $category)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ResumeTemplate && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
