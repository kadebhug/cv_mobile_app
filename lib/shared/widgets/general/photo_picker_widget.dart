import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../services/file_storage_service.dart';

/// A reusable widget for picking and displaying photos
class PhotoPickerWidget extends StatefulWidget {
  final String resumeId;
  final String? initialPhotoPath;
  final Function(String? photoPath) onPhotoChanged;
  final double size;
  final bool allowCropping;

  const PhotoPickerWidget({
    super.key,
    required this.resumeId,
    this.initialPhotoPath,
    required this.onPhotoChanged,
    this.size = 120,
    this.allowCropping = true,
  });

  @override
  State<PhotoPickerWidget> createState() => _PhotoPickerWidgetState();
}

class _PhotoPickerWidgetState extends State<PhotoPickerWidget> {
  final FileStorageService _fileStorageService = FileStorageService();
  String? _currentPhotoPath;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _currentPhotoPath = widget.initialPhotoPath;
  }

  Future<void> _pickImage(ImageSource source) async {
    setState(() {
      _isLoading = true;
    });

    try {
      final photoPath = await _fileStorageService.pickAndCropImage(
        resumeId: widget.resumeId,
        source: source,
        allowCropping: widget.allowCropping,
      );

      if (photoPath != null) {
        // Delete old photo if it exists
        if (_currentPhotoPath != null) {
          await _fileStorageService.deleteImage(_currentPhotoPath);
        }

        setState(() {
          _currentPhotoPath = photoPath;
        });
        widget.onPhotoChanged(photoPath);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to pick image: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _removePhoto() async {
    if (_currentPhotoPath != null) {
      await _fileStorageService.deleteImage(_currentPhotoPath);
      setState(() {
        _currentPhotoPath = null;
      });
      widget.onPhotoChanged(null);
    }
  }

  void _showImageSourceDialog() {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Gallery'),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.gallery);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_camera),
                title: const Text('Camera'),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.camera);
                },
              ),
              if (_currentPhotoPath != null)
                ListTile(
                  leading: const Icon(Icons.delete, color: Colors.red),
                  title: const Text('Remove Photo'),
                  onTap: () {
                    Navigator.pop(context);
                    _removePhoto();
                  },
                ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _isLoading ? null : _showImageSourceDialog,
      child: Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: Theme.of(context).dividerColor,
            width: 2,
          ),
        ),
        child: _isLoading
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : _currentPhotoPath != null
                ? ClipOval(
                    child: Image.file(
                      File(_currentPhotoPath!),
                      width: widget.size,
                      height: widget.size,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return _buildPlaceholder();
                      },
                    ),
                  )
                : _buildPlaceholder(),
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      width: widget.size,
      height: widget.size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Theme.of(context).colorScheme.surface,
      ),
      child: Icon(
        Icons.add_a_photo,
        size: widget.size * 0.4,
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
      ),
    );
  }
}