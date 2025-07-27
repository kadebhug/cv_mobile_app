# Placeholder Data Implementation for Resume Preview

## Overview

The resume preview page now includes intelligent placeholder data functionality that automatically displays sample resume content when no user data is available. This ensures users can always see how their resume will look, even before adding their own information.

## Features

### 1. Automatic Placeholder Data Detection
- **No Resume Found**: When a resume ID doesn't exist in the database, the system automatically uses placeholder data
- **Empty Resume**: When a resume exists but has no meaningful content (no personal info, experiences, education, etc.), placeholder data is used
- **Graceful Fallback**: Instead of showing errors, users see a complete sample resume

### 2. Visual Indicators
- **Sample Badge**: A "Sample" badge appears in the app bar when placeholder data is being used
- **Info Notice**: An orange notice bar appears below the template selector explaining that sample data is being shown
- **User Guidance**: Clear messaging encourages users to add their own information

### 3. Safety Warnings
- **Share/Download Protection**: When users try to share or download a resume with placeholder data, they receive a warning dialog
- **Optional Override**: Users can still proceed with sharing/downloading if they choose to
- **File Naming**: Placeholder data files are prefixed with "sample_" to clearly identify them

## Implementation Details

### Core Logic (`resume_preview_page.dart`)

```dart
// Check if resume exists
if (resume == null) {
  _usePlaceholderData();
  return;
}

// Check if resume has meaningful data
final hasData = personalInfo != null || 
               experiences.isNotEmpty || 
               education.isNotEmpty || 
               skills.isNotEmpty || 
               // ... other sections

if (!hasData) {
  _usePlaceholderData();
  return;
}
```

### Placeholder Data Source (`sample_data_service.dart`)

The system uses comprehensive sample data that includes:
- **Personal Information**: John Doe, Senior Mobile Developer
- **Work Experience**: 3 realistic job experiences with detailed descriptions
- **Education**: University degree and certification
- **Skills**: 15+ skills across multiple categories (Mobile Development, Programming Languages, etc.)
- **Projects**: 3 detailed project descriptions
- **Certifications**: Professional certifications
- **Languages**: Multiple language proficiencies
- **Hobbies**: Personal interests and activities
- **Custom Sections**: Awards and volunteer experience

### Multiple Sample Types

The system provides different types of sample data:
- **Full Sample**: Comprehensive resume with all sections
- **Minimal Sample**: Basic resume with essential sections only
- **Entry Level**: Sample data appropriate for recent graduates

## User Experience

### When No Data Exists
1. User navigates to resume preview
2. System detects no user data
3. Placeholder data is automatically loaded
4. Visual indicators show sample data is being used
5. User sees a complete, professional-looking resume
6. Clear messaging guides user to add their own information

### When User Adds Data
1. User adds their personal information
2. System detects meaningful data exists
3. Placeholder data is replaced with user data
4. Visual indicators disappear
5. User sees their personalized resume

## Benefits

1. **Better Onboarding**: New users can immediately see the app's capabilities
2. **Template Testing**: Users can test different templates with realistic data
3. **No Empty States**: Eliminates confusing empty resume previews
4. **Professional Appearance**: Sample data demonstrates professional resume formatting
5. **User Guidance**: Clear messaging helps users understand what to do next

## Technical Considerations

### Performance
- Placeholder data is loaded synchronously for immediate display
- No database queries needed when using placeholder data
- Minimal memory footprint

### Data Integrity
- Placeholder data is clearly marked and separated from user data
- No risk of placeholder data being saved to user's actual resume
- Clear file naming prevents confusion

### Accessibility
- Visual indicators are color-coded and include text labels
- Screen reader friendly messaging
- Clear action buttons and warnings

## Future Enhancements

1. **Customizable Placeholder Data**: Allow users to choose different sample careers
2. **Industry-Specific Samples**: Provide samples for different industries
3. **Localization**: Sample data in multiple languages
4. **Dynamic Content**: Generate placeholder data based on user's selected job title
5. **Tutorial Integration**: Use placeholder data as part of onboarding tutorial 