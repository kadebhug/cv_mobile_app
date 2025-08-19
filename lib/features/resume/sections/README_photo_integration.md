# Photo Integration in Personal Details Section

## Overview

The `PersonalDetailsSection` has been enhanced with the `PhotoPickerWidget` to provide seamless photo management functionality for resume profile pictures.

## Integration Details

### Changes Made

1. **PhotoPickerWidget Integration**: Replaced the basic photo upload button with the comprehensive `PhotoPickerWidget`
2. **Resume ID Management**: Added automatic resume ID generation and management
3. **Photo State Management**: Added callback handling for photo changes
4. **Improved UX**: Users can now tap the photo to change it, with visual feedback

### API Changes

#### Before
```dart
PersonalDetailsSection(
  formKey: formKey,
  onPhotoUpload: _uploadPhoto, // Simple callback
)
```

#### After
```dart
PersonalDetailsSection(
  formKey: formKey,
  resumeId: _resumeId,                    // Required for file storage
  initialPhotoPath: _resumeData['photoPath'], // Optional existing photo
  onPhotoChanged: _onPhotoChanged,        // Callback with photo path
)
```

### Features Added

- **Photo Picking**: Gallery and camera access with permission handling
- **Photo Cropping**: Built-in cropping functionality with 1:1 aspect ratio
- **Photo Compression**: Automatic compression for large images
- **Photo Validation**: File type and size validation
- **Photo Management**: Replace and delete existing photos
- **Error Handling**: User-friendly error messages for failed operations

### Usage Example

```dart
class ResumeBuilderScreen extends StatefulWidget {
  // ... existing code

  void _onPhotoChanged(String? photoPath) {
    setState(() {
      if (photoPath != null) {
        _resumeData['photoPath'] = photoPath;
      } else {
        _resumeData.remove('photoPath');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return PersonalDetailsSection(
      formKey: _formKey,
      resumeId: _resumeId,
      initialPhotoPath: _resumeData['photoPath'],
      onPhotoChanged: _onPhotoChanged,
    );
  }
}
```

### File Storage Structure

Photos are stored in an organized directory structure:

```
Application Documents/
└── resumes/
    └── [resume-id]/
        └── photos/
            ├── [uuid1].jpg
            ├── [uuid2].jpg
            └── ...
```

### User Experience

1. **Initial State**: Shows placeholder with "Add Photo" text
2. **Tap to Add**: Tapping the placeholder opens source selection (Gallery/Camera)
3. **Photo Display**: Selected photo is displayed in a circular frame
4. **Tap to Change**: Tapping existing photo allows replacement or removal
5. **Cropping**: Automatic cropping interface for better framing
6. **Feedback**: Loading states and error messages for better UX

### Error Handling

The integration handles various error scenarios:

- **Permission Denied**: Clear messages for camera/gallery permissions
- **Invalid Files**: Validation for file types and sizes
- **Storage Errors**: Graceful handling of file system errors
- **Network Issues**: Proper error states for failed operations

### Testing

Comprehensive tests cover:

- Widget rendering and layout
- PhotoPickerWidget integration
- Photo change callbacks
- Resume ID generation
- Error scenarios
- User interactions

Run tests with:
```bash
flutter test test/features/resume/sections/personal_details_section_test.dart
```

### Dependencies

The integration relies on:

- `PhotoPickerWidget`: Custom photo management widget
- `FileStorageService`: Backend file operations
- `uuid`: Unique ID generation
- `image_picker`: Image selection
- `image_cropper`: Image editing
- `flutter_image_compress`: Image optimization

### Future Enhancements

Potential improvements:

1. **Multiple Photos**: Support for multiple profile photos
2. **Photo Filters**: Basic image filters and adjustments
3. **Cloud Storage**: Optional cloud backup for photos
4. **Photo Templates**: Pre-defined photo frames and styles
5. **Batch Operations**: Bulk photo management features