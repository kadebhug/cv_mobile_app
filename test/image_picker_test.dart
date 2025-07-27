import 'package:flutter_test/flutter_test.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  group('Image Picker Tests', () {
    test('Permission handler is available', () {
      expect(Permission.camera, isNotNull);
      expect(Permission.photos, isNotNull);
      expect(Permission.storage, isNotNull);
    });

    test('Image picker is available', () {
      expect(ImagePicker(), isNotNull);
    });

    test('Image source constants are available', () {
      expect(ImageSource.camera, isNotNull);
      expect(ImageSource.gallery, isNotNull);
    });
  });
} 