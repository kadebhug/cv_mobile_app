# Resume Models

This directory contains all the data models for the resume builder application. All models are separated into individual files for better organization and maintainability.

## Model Structure

### Core Models
- `resume.dart` - Main resume entity
- `personal_info.dart` - Personal information section
- `experience.dart` - Work experience entries
- `education.dart` - Education history
- `skill.dart` - Skills and competencies
- `project.dart` - Project portfolio
- `certification.dart` - Professional certifications
- `language.dart` - Language proficiencies
- `hobby.dart` - Personal interests and hobbies
- `custom_section.dart` - Custom resume sections
- `reference.dart` - Professional references
- `course.dart` - Additional courses and training
- `website_social.dart` - Website and social media links

### Composite Models
- `complete_resume.dart` - Complete resume with all sections
- `resume_data.dart` - Data structure for template engine

### Database Integration
- `companions.dart` - Drift companion classes for database operations

## Features

All models include:
- **Equatable** for proper equality comparison
- **copyWith** methods for immutable updates
- **fromMap/toMap** for serialization
- **toString** for debugging
- **Computed properties** where applicable

## Usage

Import all models:
```dart
import 'package:cv_app/shared/models/models_exports.dart';
```

Or import individual models:
```dart
import 'package:cv_app/shared/models/resume.dart';
import 'package:cv_app/shared/models/personal_info.dart';
```

## Database Integration

The models work with Drift database through companion classes:
```dart
import 'package:cv_app/shared/models/companions.dart';

// Use companion classes for database operations
final resumeCompanion = ResumeCompanion(
  id: const Value('unique-id'),
  title: const Value('My Resume'),
  template: const Value('professional'),
);
```

## Benefits of Separation

1. **Better Organization** - Each model has its own file
2. **Easier Maintenance** - Changes to one model don't affect others
3. **Improved Testing** - Can test individual models in isolation
4. **Better IDE Support** - Autocomplete and navigation work better
5. **Reduced Conflicts** - Multiple developers can work on different models
6. **Clearer Dependencies** - Import only what you need 