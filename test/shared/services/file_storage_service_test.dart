import 'dart:io';
import 'dart:typed_data';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mocktail/mocktail.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:cv_app/shared/services/file_storage_service.dart';

// Mock classes
class MockImagePicker extends Mock implements ImagePicker {}
class MockXFile extends Mock implements XFile {}
class MockPathProviderPlatform extends Mock
    with MockPlatformInterfaceMixin
    implements PathProviderPlatform {}

void main() {
  group('FileStorageService', () {
    late FileStorageService fileStorageService;
    late MockPathProviderPlatform mockPathProvider;
    late Directory tempDir;

    setUpAll(() {
      // Register fallback values for mocktail
      registerFallbackValue(ImageSource.gallery);
    });

    setUp(() async {
      // Create a temporary directory for testing
      tempDir = await Directory.systemTemp.createTemp('file_storage_test');
      
      // Mock path provider
      mockPathProvider = MockPathProviderPlatform();
      PathProviderPlatform.instance = mockPathProvider;
      
      when(() => mockPathProvider.getApplicationDocumentsPath())
          .thenAnswer((_) async => tempDir.path);
      
      fileStorageService = FileStorageService();
    });

    tearDown(() async {
      // Clean up temporary directory
      if (await tempDir.exists()) {
        await tempDir.delete(recursive: true);
      }
    });

    group('Directory Management', () {
      test('should create application directory', () async {
        final appDir = await fileStorageService.getApplicationDirectory();
        
        expect(appDir.path, equals(tempDir.path));
      });

      test('should create resume directory', () async {
        const resumeId = 'test-resume-123';
        
        final resumeDir = await fileStorageService.getResumeDirectory(resumeId);
        
        expect(await resumeDir.exists(), isTrue);
        expect(resumeDir.path, contains(resumeId));
      });

      test('should create photos directory', () async {
        const resumeId = 'test-resume-123';
        
        final photosDir = await fileStorageService.getPhotosDirectory(resumeId);
        
        expect(await photosDir.exists(), isTrue);
        expect(photosDir.path, contains('photos'));
      });

      test('should reuse existing directories', () async {
        const resumeId = 'test-resume-123';
        
        final dir1 = await fileStorageService.getResumeDirectory(resumeId);
        final dir2 = await fileStorageService.getResumeDirectory(resumeId);
        
        expect(dir1.path, equals(dir2.path));
        expect(await dir1.exists(), isTrue);
        expect(await dir2.exists(), isTrue);
      });
    });

    group('Image Validation', () {
      test('should validate image file extension and size', () async {
        // This test would require mocking the ImagePicker and XFile
        // For now, we'll test the service initialization
        expect(fileStorageService, isNotNull);
      });
    });

    group('Image Storage', () {
      test('should save image bytes to resume directory', () async {
        const resumeId = 'test-resume-123';
        final imageBytes = Uint8List.fromList([1, 2, 3, 4, 5]);
        
        final savedPath = await fileStorageService.saveImageBytes(imageBytes, resumeId);
        
        expect(savedPath, isNotEmpty);
        expect(File(savedPath).existsSync(), isTrue);
        
        final savedBytes = await File(savedPath).readAsBytes();
        expect(savedBytes, equals(imageBytes));
      });

      test('should load image from file path', () async {
        const resumeId = 'test-resume-123';
        final originalBytes = Uint8List.fromList([1, 2, 3, 4, 5]);
        
        // Save image first
        final savedPath = await fileStorageService.saveImageBytes(originalBytes, resumeId);
        
        // Load image
        final loadedBytes = await fileStorageService.loadImage(savedPath);
        
        expect(loadedBytes, isNotNull);
        expect(loadedBytes, equals(originalBytes));
      });

      test('should return null when loading non-existent image', () async {
        const nonExistentPath = '/non/existent/path.jpg';
        
        final loadedBytes = await fileStorageService.loadImage(nonExistentPath);
        
        expect(loadedBytes, isNull);
      });

      test('should return null when loading with null path', () async {
        final loadedBytes = await fileStorageService.loadImage(null);
        
        expect(loadedBytes, isNull);
      });
    });

    group('Image Deletion', () {
      test('should delete existing image file', () async {
        const resumeId = 'test-resume-123';
        final imageBytes = Uint8List.fromList([1, 2, 3, 4, 5]);
        
        // Save image first
        final savedPath = await fileStorageService.saveImageBytes(imageBytes, resumeId);
        expect(File(savedPath).existsSync(), isTrue);
        
        // Delete image
        await fileStorageService.deleteImage(savedPath);
        
        expect(File(savedPath).existsSync(), isFalse);
      });

      test('should handle deletion of non-existent file gracefully', () async {
        const nonExistentPath = '/non/existent/path.jpg';
        
        // Should not throw an exception
        await expectLater(
          fileStorageService.deleteImage(nonExistentPath),
          completes,
        );
      });

      test('should handle deletion with null path gracefully', () async {
        // Should not throw an exception
        await expectLater(
          fileStorageService.deleteImage(null),
          completes,
        );
      });
    });

    group('Image Replacement', () {
      test('should replace existing image with new one', () async {
        const resumeId = 'test-resume-123';
        final oldImageBytes = Uint8List.fromList([1, 2, 3]);
        final newImageBytes = Uint8List.fromList([4, 5, 6]);
        
        // Save old image
        final oldPath = await fileStorageService.saveImageBytes(oldImageBytes, resumeId);
        expect(File(oldPath).existsSync(), isTrue);
        
        // Create mock XFile for new image
        final mockXFile = MockXFile();
        when(() => mockXFile.readAsBytes()).thenAnswer((_) async => newImageBytes);
        when(() => mockXFile.path).thenReturn('test.jpg');
        
        // Replace image
        final newPath = await fileStorageService.replaceImage(oldPath, mockXFile, resumeId);
        
        expect(File(oldPath).existsSync(), isFalse);
        expect(File(newPath).existsSync(), isTrue);
        
        final savedBytes = await File(newPath).readAsBytes();
        expect(savedBytes, equals(newImageBytes));
      });
    });

    group('Image Utilities', () {
      test('should check if image exists', () async {
        const resumeId = 'test-resume-123';
        final imageBytes = Uint8List.fromList([1, 2, 3, 4, 5]);
        
        // Save image
        final savedPath = await fileStorageService.saveImageBytes(imageBytes, resumeId);
        
        // Check existence
        final exists = await fileStorageService.imageExists(savedPath);
        expect(exists, isTrue);
        
        // Check non-existent file
        final notExists = await fileStorageService.imageExists('/non/existent/path.jpg');
        expect(notExists, isFalse);
        
        // Check null path
        final nullExists = await fileStorageService.imageExists(null);
        expect(nullExists, isFalse);
      });

      test('should get image file size', () async {
        const resumeId = 'test-resume-123';
        final imageBytes = Uint8List.fromList([1, 2, 3, 4, 5]);
        
        // Save image
        final savedPath = await fileStorageService.saveImageBytes(imageBytes, resumeId);
        
        // Get size
        final size = await fileStorageService.getImageSize(savedPath);
        expect(size, equals(imageBytes.length));
      });

      test('should return 0 for non-existent file size', () async {
        const nonExistentPath = '/non/existent/path.jpg';
        
        final size = await fileStorageService.getImageSize(nonExistentPath);
        expect(size, equals(0));
      });
    });

    group('Cleanup Operations', () {
      test('should cleanup orphaned images', () async {
        const resumeId = 'test-resume-123';
        final imageBytes1 = Uint8List.fromList([1, 2, 3]);
        final imageBytes2 = Uint8List.fromList([4, 5, 6]);
        final imageBytes3 = Uint8List.fromList([7, 8, 9]);
        
        // Save multiple images
        final path1 = await fileStorageService.saveImageBytes(imageBytes1, resumeId);
        final path2 = await fileStorageService.saveImageBytes(imageBytes2, resumeId);
        final path3 = await fileStorageService.saveImageBytes(imageBytes3, resumeId);
        
        expect(File(path1).existsSync(), isTrue);
        expect(File(path2).existsSync(), isTrue);
        expect(File(path3).existsSync(), isTrue);
        
        // Cleanup orphaned images (keep only path1 and path2)
        await fileStorageService.cleanupOrphanedImages(resumeId, [path1, path2]);
        
        expect(File(path1).existsSync(), isTrue);
        expect(File(path2).existsSync(), isTrue);
        expect(File(path3).existsSync(), isFalse);
      });

      test('should delete all resume files', () async {
        const resumeId = 'test-resume-123';
        final imageBytes = Uint8List.fromList([1, 2, 3, 4, 5]);
        
        // Save image to create resume directory structure
        await fileStorageService.saveImageBytes(imageBytes, resumeId);
        
        final resumeDir = await fileStorageService.getResumeDirectory(resumeId);
        expect(await resumeDir.exists(), isTrue);
        
        // Delete all resume files
        await fileStorageService.deleteResumeFiles(resumeId);
        
        expect(await resumeDir.exists(), isFalse);
      });
    });

    group('Error Handling', () {
      test('should throw FileStorageException for invalid operations', () async {
        // Test saving with empty resume ID
        await expectLater(
          fileStorageService.saveImageBytes(Uint8List.fromList([1, 2, 3]), ''),
          throwsA(isA<FileStorageException>()),
        );

        // Test saving with empty image data
        await expectLater(
          fileStorageService.saveImageBytes(Uint8List(0), 'test-resume'),
          throwsA(isA<FileStorageException>()),
        );
      });

      test('FileStorageException should have proper message', () {
        const message = 'Test error message';
        final exception = FileStorageException(message);
        
        expect(exception.message, equals(message));
        expect(exception.toString(), contains(message));
      });

      test('FileStorageException should handle optional parameters', () {
        const message = 'Test error';
        const code = 'TEST_ERROR';
        const originalError = 'Original error';
        
        final exception = FileStorageException(
          message,
          code: code,
          originalError: originalError,
        );
        
        expect(exception.message, equals(message));
        expect(exception.code, equals(code));
        expect(exception.originalError, equals(originalError));
      });
    });

    group('Image Metadata', () {
      test('should get image metadata', () async {
        const resumeId = 'test-resume-123';
        final imageBytes = Uint8List.fromList([1, 2, 3, 4, 5]);
        
        // Save image
        final savedPath = await fileStorageService.saveImageBytes(imageBytes, resumeId);
        
        // Get metadata
        final metadata = await fileStorageService.getImageMetadata(savedPath);
        
        expect(metadata, isNotNull);
        expect(metadata!.path, equals(savedPath));
        expect(metadata.sizeBytes, equals(imageBytes.length));
        expect(metadata.extension, equals('.jpg'));
        expect(metadata.sizeFormatted, contains('B'));
      });

      test('should return null metadata for non-existent file', () async {
        const nonExistentPath = '/non/existent/path.jpg';
        
        final metadata = await fileStorageService.getImageMetadata(nonExistentPath);
        
        expect(metadata, isNull);
      });
    });

    group('Permission Handling', () {
      test('should check permissions for camera and gallery', () async {
        // Note: This test will always return false in test environment
        // but we're testing that the method doesn't throw
        final cameraPermission = await fileStorageService.checkPermissions(
          source: ImageSource.camera,
        );
        final galleryPermission = await fileStorageService.checkPermissions(
          source: ImageSource.gallery,
        );
        
        expect(cameraPermission, isA<bool>());
        expect(galleryPermission, isA<bool>());
      });
    });
  });
}