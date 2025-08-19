import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;
import 'package:uuid/uuid.dart';
import 'package:permission_handler/permission_handler.dart';

/// Service for handling file storage operations, particularly for photo management
class FileStorageService {
  static const int _maxImageSizeBytes = 5 * 1024 * 1024; // 5MB
  static const int _compressionQuality = 85;
  static const List<String> _allowedImageExtensions = ['.jpg', '.jpeg', '.png'];
  
  final ImagePicker _imagePicker = ImagePicker();
  final Uuid _uuid = const Uuid();

  /// Get the application documents directory for storing resume files
  Future<Directory> getApplicationDirectory() async {
    return await getApplicationDocumentsDirectory();
  }

  /// Get the directory for storing resume-specific files
  Future<Directory> getResumeDirectory(String resumeId) async {
    final appDir = await getApplicationDirectory();
    final resumeDir = Directory(path.join(appDir.path, 'resumes', resumeId));
    
    if (!await resumeDir.exists()) {
      await resumeDir.create(recursive: true);
    }
    
    return resumeDir;
  }

  /// Get the directory for storing photos
  Future<Directory> getPhotosDirectory(String resumeId) async {
    final resumeDir = await getResumeDirectory(resumeId);
    final photosDir = Directory(path.join(resumeDir.path, 'photos'));
    
    if (!await photosDir.exists()) {
      await photosDir.create(recursive: true);
    }
    
    return photosDir;
  }

  /// Check and request necessary permissions for image operations
  Future<bool> checkPermissions({required ImageSource source}) async {
    try {
      if (source == ImageSource.camera) {
        final cameraStatus = await Permission.camera.status;
        if (cameraStatus.isDenied) {
          final result = await Permission.camera.request();
          return result.isGranted;
        }
        return cameraStatus.isGranted;
      } else {
        // For gallery access on Android 13+ (API 33+)
        if (Platform.isAndroid) {
          final photosStatus = await Permission.photos.status;
          if (photosStatus.isDenied) {
            final result = await Permission.photos.request();
            return result.isGranted;
          }
          return photosStatus.isGranted;
        }
        return true; // iOS doesn't require explicit permission for gallery
      }
    } catch (e) {
      return false;
    }
  }

  /// Pick an image from gallery or camera
  Future<XFile?> pickImage({ImageSource source = ImageSource.gallery}) async {
    try {
      // Check permissions first
      final hasPermission = await checkPermissions(source: source);
      if (!hasPermission) {
        throw FileStorageException(
          source == ImageSource.camera
              ? 'Camera permission is required to take photos.'
              : 'Photo library permission is required to select images.',
          code: 'PERMISSION_DENIED',
        );
      }

      final XFile? image = await _imagePicker.pickImage(
        source: source,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: _compressionQuality,
      );
      
      if (image != null) {
        // Validate image
        final isValid = await _validateImage(image);
        if (!isValid) {
          throw FileStorageException(
            'Invalid image file. Please select a JPG or PNG image under 5MB.',
            code: 'INVALID_IMAGE',
          );
        }
      }
      
      return image;
    } catch (e) {
      if (e is FileStorageException) rethrow;
      throw FileStorageException('Failed to pick image: ${e.toString()}');
    }
  }

  /// Crop an image using the image cropper
  Future<CroppedFile?> cropImage(String imagePath) async {
    try {
      final croppedFile = await ImageCropper().cropImage(
        sourcePath: imagePath,
        aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: 'Crop Photo',
            toolbarColor: Colors.blue,
            toolbarWidgetColor: Colors.white,
            initAspectRatio: CropAspectRatioPreset.square,
            lockAspectRatio: false,
          ),
          IOSUiSettings(
            title: 'Crop Photo',
            aspectRatioLockEnabled: false,
            resetAspectRatioEnabled: true,
          ),
        ],
      );
      
      return croppedFile;
    } catch (e) {
      throw FileStorageException('Failed to crop image: ${e.toString()}');
    }
  }

  /// Pick and crop an image in one operation
  Future<String?> pickAndCropImage({
    required String resumeId,
    ImageSource source = ImageSource.gallery,
    bool allowCropping = true,
  }) async {
    try {
      // Pick image
      final pickedImage = await pickImage(source: source);
      if (pickedImage == null) return null;

      String finalImagePath = pickedImage.path;

      // Crop image if allowed
      if (allowCropping) {
        final croppedImage = await cropImage(pickedImage.path);
        if (croppedImage != null) {
          finalImagePath = croppedImage.path;
        }
      }

      // Save the final image
      final savedPath = await saveImage(
        XFile(finalImagePath),
        resumeId,
      );

      return savedPath;
    } catch (e) {
      if (e is FileStorageException) rethrow;
      throw FileStorageException('Failed to pick and crop image: ${e.toString()}');
    }
  }

  /// Save an image file to the resume's photo directory
  Future<String> saveImage(XFile imageFile, String resumeId) async {
    try {
      if (resumeId.trim().isEmpty) {
        throw FileStorageException(
          'Resume ID cannot be empty',
          code: 'INVALID_RESUME_ID',
        );
      }

      final photosDir = await getPhotosDirectory(resumeId);
      final fileName = '${_uuid.v4()}.jpg';
      final filePath = path.join(photosDir.path, fileName);
      
      // Read image bytes
      final imageBytes = await imageFile.readAsBytes();
      
      // Validate image bytes
      if (imageBytes.isEmpty) {
        throw FileStorageException(
          'Image file is empty or corrupted',
          code: 'EMPTY_IMAGE',
        );
      }
      
      // Compress if needed
      final compressedBytes = await _compressImageIfNeeded(imageBytes);
      
      // Save to file
      final file = File(filePath);
      await file.writeAsBytes(compressedBytes);
      
      return filePath;
    } catch (e) {
      if (e is FileStorageException) rethrow;
      throw FileStorageException('Failed to save image: ${e.toString()}');
    }
  }

  /// Save image bytes directly to the resume's photo directory
  Future<String> saveImageBytes(Uint8List imageBytes, String resumeId) async {
    try {
      if (resumeId.trim().isEmpty) {
        throw FileStorageException(
          'Resume ID cannot be empty',
          code: 'INVALID_RESUME_ID',
        );
      }

      if (imageBytes.isEmpty) {
        throw FileStorageException(
          'Image data cannot be empty',
          code: 'EMPTY_IMAGE_DATA',
        );
      }

      final photosDir = await getPhotosDirectory(resumeId);
      final fileName = '${_uuid.v4()}.jpg';
      final filePath = path.join(photosDir.path, fileName);
      
      // Compress if needed
      final compressedBytes = await _compressImageIfNeeded(imageBytes);
      
      // Save to file
      final file = File(filePath);
      await file.writeAsBytes(compressedBytes);
      
      return filePath;
    } catch (e) {
      if (e is FileStorageException) rethrow;
      throw FileStorageException('Failed to save image bytes: ${e.toString()}');
    }
  }

  /// Load image bytes from file path
  Future<Uint8List?> loadImage(String? imagePath) async {
    if (imagePath == null || imagePath.isEmpty) {
      return null;
    }
    
    try {
      final file = File(imagePath);
      if (await file.exists()) {
        return await file.readAsBytes();
      }
      return null;
    } catch (e) {
      throw FileStorageException('Failed to load image: ${e.toString()}');
    }
  }

  /// Delete an image file
  Future<void> deleteImage(String? imagePath) async {
    if (imagePath == null || imagePath.isEmpty) {
      return;
    }
    
    try {
      final file = File(imagePath);
      if (await file.exists()) {
        await file.delete();
      }
    } catch (e) {
      throw FileStorageException('Failed to delete image: ${e.toString()}');
    }
  }

  /// Replace an existing image with a new one
  Future<String> replaceImage(String? oldImagePath, XFile newImageFile, String resumeId) async {
    try {
      // Delete old image if it exists
      if (oldImagePath != null) {
        await deleteImage(oldImagePath);
      }
      
      // Save new image
      return await saveImage(newImageFile, resumeId);
    } catch (e) {
      throw FileStorageException('Failed to replace image: ${e.toString()}');
    }
  }

  /// Check if an image file exists
  Future<bool> imageExists(String? imagePath) async {
    if (imagePath == null || imagePath.isEmpty) {
      return false;
    }
    
    try {
      final file = File(imagePath);
      return await file.exists();
    } catch (e) {
      return false;
    }
  }

  /// Get the size of an image file in bytes
  Future<int> getImageSize(String imagePath) async {
    try {
      final file = File(imagePath);
      if (await file.exists()) {
        return await file.length();
      }
      return 0;
    } catch (e) {
      throw FileStorageException('Failed to get image size: ${e.toString()}');
    }
  }

  /// Get image metadata including size and dimensions
  Future<ImageMetadata?> getImageMetadata(String imagePath) async {
    try {
      final file = File(imagePath);
      if (!await file.exists()) {
        return null;
      }

      final fileSize = await file.length();
      final fileName = path.basename(imagePath);
      final extension = path.extension(imagePath).toLowerCase();

      return ImageMetadata(
        path: imagePath,
        fileName: fileName,
        extension: extension,
        sizeBytes: fileSize,
        sizeFormatted: _formatFileSize(fileSize),
      );
    } catch (e) {
      throw FileStorageException('Failed to get image metadata: ${e.toString()}');
    }
  }

  /// Format file size in human-readable format
  String _formatFileSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    if (bytes < 1024 * 1024 * 1024) return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
  }

  /// Clean up orphaned images for a resume
  Future<void> cleanupOrphanedImages(String resumeId, List<String> validImagePaths) async {
    try {
      final photosDir = await getPhotosDirectory(resumeId);
      
      if (await photosDir.exists()) {
        final files = await photosDir.list().toList();
        
        for (final file in files) {
          if (file is File) {
            final filePath = file.path;
            if (!validImagePaths.contains(filePath)) {
              await file.delete();
            }
          }
        }
      }
    } catch (e) {
      throw FileStorageException('Failed to cleanup orphaned images: ${e.toString()}');
    }
  }

  /// Delete all files for a resume
  Future<void> deleteResumeFiles(String resumeId) async {
    try {
      final resumeDir = await getResumeDirectory(resumeId);
      
      if (await resumeDir.exists()) {
        await resumeDir.delete(recursive: true);
      }
    } catch (e) {
      throw FileStorageException('Failed to delete resume files: ${e.toString()}');
    }
  }

  // Private helper methods

  /// Validate image file
  Future<bool> _validateImage(XFile image) async {
    try {
      // Check if file exists
      final file = File(image.path);
      if (!await file.exists()) {
        return false;
      }

      // Check file extension
      final extension = path.extension(image.path).toLowerCase();
      if (!_allowedImageExtensions.contains(extension)) {
        return false;
      }
      
      // Check file size
      final fileSize = await image.length();
      if (fileSize > _maxImageSizeBytes) {
        return false;
      }

      // Check if file is not empty
      if (fileSize == 0) {
        return false;
      }

      // Basic validation - try to read a few bytes to ensure it's not corrupted
      try {
        final bytes = await image.readAsBytes();
        if (bytes.isEmpty) {
          return false;
        }
      } catch (e) {
        return false;
      }
      
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Compress image if it exceeds size limits
  Future<Uint8List> _compressImageIfNeeded(Uint8List imageBytes) async {
    try {
      // If image is already small enough, return as is
      if (imageBytes.length <= _maxImageSizeBytes) {
        return imageBytes;
      }
      
      // Create a temporary file for compression
      final tempDir = await getTemporaryDirectory();
      final tempFile = File(path.join(tempDir.path, '${_uuid.v4()}.jpg'));
      await tempFile.writeAsBytes(imageBytes);
      
      // Compress the image
      final compressedBytes = await FlutterImageCompress.compressWithFile(
        tempFile.path,
        quality: _compressionQuality,
        minWidth: 512,
        minHeight: 512,
      );
      
      // Clean up temporary file
      if (await tempFile.exists()) {
        await tempFile.delete();
      }
      
      return compressedBytes ?? imageBytes;
    } catch (e) {
      // If compression fails, return original bytes
      return imageBytes;
    }
  }
}

/// Image metadata information
class ImageMetadata {
  final String path;
  final String fileName;
  final String extension;
  final int sizeBytes;
  final String sizeFormatted;

  const ImageMetadata({
    required this.path,
    required this.fileName,
    required this.extension,
    required this.sizeBytes,
    required this.sizeFormatted,
  });

  @override
  String toString() {
    return 'ImageMetadata(fileName: $fileName, size: $sizeFormatted, extension: $extension)';
  }
}

/// Custom exception for file storage operations
class FileStorageException implements Exception {
  final String message;
  final String? code;
  final dynamic originalError;

  const FileStorageException(
    this.message, {
    this.code,
    this.originalError,
  });

  @override
  String toString() {
    return 'FileStorageException: $message';
  }
}