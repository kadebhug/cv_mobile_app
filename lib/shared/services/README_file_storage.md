# FileStorageService Documentation

## Overview

The `FileStorageService` provides comprehensive photo management functionality for the Resume Builder app. It handles image picking, cropping, compression, validation, and storage operations with proper error handling and permission management.

## Features

- **Image Picking**: Pick images from gallery or camera with permission handling
- **Image Cropping**: Crop images with customizable aspect ratios
- **Image Compression**: Automatic compression for large images
- **Image Validation**: Validate file types, sizes, and integrity
- **Local Storage**: Organized file storage per resume
- **Photo Management**: Replace, delete, and cleanup operations
- **Metadata**: Get image information and file sizes
- **Error Handling**: Comprehensive error handling with custom exceptions

## Usage

### Basic Setup

```dart
import 'package:cv_app/shared/services/file_storage_service.dart';

final fileStorageService = FileStorageService();
```

### Pick and Save Image

```dart
// Pick image from gallery
final pickedImage = await fileStorageService.pickImage(
  source: ImageSource.gallery,
);

if (pickedImage != null) {
  // Save to resume directory
  final savedPath = await fileStorageService.saveImage(
    pickedImage,
    'resume-id-123',
  );
  print('Image saved to: $savedPath');
}
```

### Pick, Crop, and Save in One Operation

```dart
final photoPath = await fileStorageService.pickAndCropImage(
  resumeId: 'resume-id-123',
  source: ImageSource.gallery,
  allowCropping: true,
);

if (photoPath != null) {
  print('Photo saved and ready to use: $photoPath');
}
```

### Load and Display Image

```dart
final imageBytes = await fileStorageService.loadImage(photoPath);
if (imageBytes != null) {
  // Display image
  Image.memory(imageBytes);
}
```

### Replace Existing Photo

```dart
final newImage = await fileStorageService.pickImage();
if (newImage != null) {
  final newPath = await fileStorageService.replaceImage(
    oldPhotoPath,
    newImage,
    'resume-id-123',
  );
}
```

### Get Image Metadata

```dart
final metadata = await fileStorageService.getImageMetadata(photoPath);
if (metadata != null) {
  print('File: ${metadata.fileName}');
  print('Size: ${metadata.sizeFormatted}');
  print('Extension: ${metadata.extension}');
}
```

### Permission Handling

```dart
final hasPermission = await fileStorageService.checkPermissions(
  source: ImageSource.camera,
);

if (!hasPermission) {
  // Handle permission denied
  print('Camera permission required');
}
```

### Cleanup Operations

```dart
// Delete specific image
await fileStorageService.deleteImage(photoPath);

// Cleanup orphaned images
await fileStorageService.cleanupOrphanedImages(
  'resume-id-123',
  [validPhotoPath1, validPhotoPath2],
);

// Delete all files for a resume
await fileStorageService.deleteResumeFiles('resume-id-123');
```

## Directory Structure

The service organizes files in the following structure:

```
Application Documents/
└── resumes/
    └── [resume-id]/
        └── photos/
            ├── [uuid1].jpg
            ├── [uuid2].jpg
            └── ...
```

## Configuration

### Image Constraints

- **Maximum file size**: 5MB
- **Allowed formats**: JPG, JPEG, PNG
- **Compression quality**: 85%
- **Maximum dimensions**: 1024x1024 pixels

### Cropping Settings

- **Default aspect ratio**: 1:1 (square)
- **Aspect ratio lock**: Disabled (user can change)
- **Reset option**: Available on iOS

## Error Handling

The service uses `FileStorageException` for all errors:

```dart
try {
  final photoPath = await fileStorageService.pickAndCropImage(
    resumeId: 'resume-id-123',
  );
} catch (e) {
  if (e is FileStorageException) {
    print('Error code: ${e.code}');
    print('Error message: ${e.message}');
    
    // Handle specific error types
    switch (e.code) {
      case 'PERMISSION_DENIED':
        // Show permission dialog
        break;
      case 'INVALID_IMAGE':
        // Show format error
        break;
      case 'EMPTY_IMAGE':
        // Show corruption error
        break;
    }
  }
}
```

### Common Error Codes

- `PERMISSION_DENIED`: Camera or photo library permission denied
- `INVALID_IMAGE`: Invalid file format or size
- `EMPTY_IMAGE`: Empty or corrupted image file
- `INVALID_RESUME_ID`: Empty or invalid resume ID
- `EMPTY_IMAGE_DATA`: Empty image data provided

## Integration with UI

### Using PhotoPickerWidget

```dart
PhotoPickerWidget(
  resumeId: 'resume-id-123',
  initialPhotoPath: currentPhotoPath,
  onPhotoChanged: (newPhotoPath) {
    setState(() {
      currentPhotoPath = newPhotoPath;
    });
  },
  size: 120,
  allowCropping: true,
)
```

### Custom Implementation

```dart
class CustomPhotoSection extends StatefulWidget {
  @override
  _CustomPhotoSectionState createState() => _CustomPhotoSectionState();
}

class _CustomPhotoSectionState extends State<CustomPhotoSection> {
  final FileStorageService _fileService = FileStorageService();
  String? _photoPath;

  Future<void> _pickPhoto() async {
    try {
      final photoPath = await _fileService.pickAndCropImage(
        resumeId: widget.resumeId,
      );
      
      if (photoPath != null) {
        setState(() {
          _photoPath = photoPath;
        });
      }
    } catch (e) {
      // Handle error
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to pick photo: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (_photoPath != null)
          Image.file(File(_photoPath!))
        else
          const Text('No photo selected'),
        ElevatedButton(
          onPressed: _pickPhoto,
          child: const Text('Pick Photo'),
        ),
      ],
    );
  }
}
```

## Testing

The service includes comprehensive tests covering:

- Directory management
- Image storage and retrieval
- Image deletion and replacement
- Error handling
- Metadata operations
- Cleanup operations

Run tests with:

```bash
flutter test test/shared/services/file_storage_service_test.dart
```

## Dependencies

- `image_picker`: Image selection from gallery/camera
- `image_cropper`: Image cropping functionality
- `flutter_image_compress`: Image compression
- `path_provider`: File system access
- `permission_handler`: Runtime permissions
- `uuid`: Unique file naming

## Best Practices

1. **Always handle exceptions** when using file operations
2. **Check permissions** before attempting to pick images
3. **Validate resume IDs** before saving images
4. **Cleanup orphaned images** periodically
5. **Use the PhotoPickerWidget** for consistent UI
6. **Test on both platforms** (Android/iOS) for permission handling
7. **Consider file sizes** when dealing with multiple images

## Platform Considerations

### Android
- Requires `CAMERA` permission for camera access
- Requires `READ_EXTERNAL_STORAGE` or `READ_MEDIA_IMAGES` for gallery access (API 33+)
- File paths are in app-specific directories

### iOS
- Camera access requires `NSCameraUsageDescription` in Info.plist
- Photo library access requires `NSPhotoLibraryUsageDescription`
- Files are stored in app sandbox