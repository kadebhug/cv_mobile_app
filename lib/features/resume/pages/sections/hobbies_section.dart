import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:reorderable_grid_view/reorderable_grid_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:async';
import '../../../../shared/models/resume_models.dart';
import '../../../../shared/services/hobbies_service.dart';
import '../../../../core/database/database.dart' as db;
import '../../../../core/constants/app_constants.dart';

class HobbiesSection extends StatefulWidget {
  final List<Hobby> hobbies;
  final String resumeId;
  final Function(List<Hobby>) onSave;

  const HobbiesSection({
    super.key,
    required this.hobbies,
    required this.resumeId,
    required this.onSave,
  });

  @override
  State<HobbiesSection> createState() => _HobbiesSectionState();
}

class _HobbiesSectionState extends State<HobbiesSection>
    with TickerProviderStateMixin {
  late List<Hobby> _hobbies;
  late HobbiesService _hobbiesService;
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  StreamSubscription<List<Hobby>>? _hobbiesSubscription;

  @override
  void initState() {
    super.initState();

    print('HobbiesSection: initState - hobbies: ${widget.hobbies}');
    _hobbies = List.from(widget.hobbies);
    
    // Initialize animations
    _fadeController = AnimationController(
      duration: AppConstants.animationNormal,
      vsync: this,
    );
    _slideController = AnimationController(
      duration: AppConstants.animationNormal,
      vsync: this,
    );
    
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));
    
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));
    
    // Start animations
    _fadeController.forward();
    _slideController.forward();
    
    // Safely get database with null check
    final database = context.read<db.ResumeDatabase>();
    if (database != null) {
      _hobbiesService = HobbiesService(database);
      _loadHobbiesFromDatabase();
    } else {
      print('HobbiesSection: Database is null, cannot initialize hobbies service');
      _hobbies = [];
    }
  }

  @override
  void dispose() {
    _hobbiesSubscription?.cancel();
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  Future<void> _loadHobbiesFromDatabase() async {
    try {
      print('HobbiesSection: Loading hobbies for resume: ${widget.resumeId}');
      
      // Cancel any existing subscription
      _hobbiesSubscription?.cancel();
      
      final hobbiesStream = _hobbiesService.getHobbiesStream(widget.resumeId);
      
      _hobbiesSubscription = hobbiesStream.listen((hobbies) {
        print('HobbiesSection: Hobbies stream update: ${hobbies.length} hobbies');
        if (mounted) {
          setState(() {
            _hobbies = hobbies;
          });
        }
      }, onError: (error) {
        print('HobbiesSection: Error in hobbies stream: $error');
        if (mounted) {
          setState(() {
            _hobbies = [];
          });
          _showErrorSnackBar('Error loading hobbies: $error');
        }
      });
    } catch (e) {
      print('HobbiesSection: Error loading hobbies: $e');
      if (mounted) {
        setState(() {
          _hobbies = [];
        });
        _showErrorSnackBar('Error loading hobbies: $e');
      }
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppConstants.errorColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusM),
        ),
      ),
    );
  }

  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppConstants.successColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusM),
        ),
      ),
    );
  }

  void _addHobby() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => HobbyForm(
        hobby: null,
        resumeId: widget.resumeId,
        onSave: (hobby) async {
          try {
            final newHobby = hobby.copyWith(
              orderIndex: _hobbies.length,
            );
            await _hobbiesService.saveHobby(newHobby);
            Navigator.pop(context);
            _showSuccessSnackBar('Hobby added successfully!');
          } catch (e) {
            _showErrorSnackBar('Error adding hobby: $e');
          }
        },
      ),
    );
  }

  void _editHobby(Hobby hobby) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => HobbyForm(
        hobby: hobby,
        resumeId: widget.resumeId,
        onSave: (updatedHobby) async {
          try {
            await _hobbiesService.saveHobby(updatedHobby);
            Navigator.pop(context);
            _showSuccessSnackBar('Hobby updated successfully!');
          } catch (e) {
            _showErrorSnackBar('Error updating hobby: $e');
          }
        },
      ),
    );
  }

  Future<void> _deleteHobby(Hobby hobby) async {
    try {
      await _hobbiesService.deleteHobby(hobby.id);
      _showSuccessSnackBar('Hobby deleted successfully!');
    } catch (e) {
      _showErrorSnackBar('Error deleting hobby: $e');
    }
  }

  Future<void> _duplicateHobby(Hobby hobby) async {
    try {
      final newHobby = hobby.copyWith(
        id: '',
        orderIndex: _hobbies.length,
      );
      await _hobbiesService.saveHobby(newHobby);
      _showSuccessSnackBar('Hobby duplicated successfully!');
    } catch (e) {
      _showErrorSnackBar('Error duplicating hobby: $e');
    }
  }

  Future<void> _reorderHobbies(int oldIndex, int newIndex) async {
    try {
      if (oldIndex < newIndex) {
        newIndex -= 1;
      }
      final hobby = _hobbies.removeAt(oldIndex);
      _hobbies.insert(newIndex, hobby);
      
      // Update order indices
      for (int i = 0; i < _hobbies.length; i++) {
        final updatedHobby = _hobbies[i].copyWith(orderIndex: i);
        await _hobbiesService.saveHobby(updatedHobby);
      }
      
      setState(() {});
      _showSuccessSnackBar('Hobbies reordered successfully!');
    } catch (e) {
      _showErrorSnackBar('Error reordering hobbies: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Hobbies & Interests',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                IconButton(
                  onPressed: _addHobby,
                  icon: const Icon(Icons.add_circle_outline),
                  tooltip: 'Add Hobby',
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            if (_hobbies.isEmpty)
              _buildEmptyState()
            else
              _buildHobbiesList(),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.3),
        borderRadius: BorderRadius.circular(AppConstants.radiusL),
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
        ),
      ),
      child: Column(
        children: [
          Icon(
            Icons.sports_esports_outlined,
            size: 48,
            color: Theme.of(context).colorScheme.outline,
          ),
          const SizedBox(height: 16),
          Text(
            'No hobbies added yet',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Add your hobbies and interests to showcase your personality',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: _addHobby,
            icon: const Icon(Icons.add),
            label: const Text('Add Your First Hobby'),
          ),
        ],
      ),
    );
  }

  Widget _buildHobbiesList() {
    return ReorderableGridView.count(
      crossAxisCount: 2,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.2,
      children: _hobbies.asMap().entries.map((entry) {
        final index = entry.key;
        final hobby = entry.value;
        return _buildHobbyCard(hobby, index);
      }).toList(),
      onReorder: _reorderHobbies,
    );
  }

  Widget _buildHobbyCard(Hobby hobby, int index) {
    return Slidable(
      key: ValueKey(hobby.id),
      endActionPane: ActionPane(
        motion: const ScrollMotion(),
        children: [
          SlidableAction(
            onPressed: (_) => _editHobby(hobby),
            backgroundColor: AppConstants.primaryColor,
            foregroundColor: Colors.white,
            icon: Icons.edit,
            label: 'Edit',
            borderRadius: BorderRadius.horizontal(
              left: Radius.circular(AppConstants.radiusM),
            ),
          ),
          SlidableAction(
            onPressed: (_) => _duplicateHobby(hobby),
            backgroundColor: AppConstants.secondaryColor,
            foregroundColor: Colors.white,
            icon: Icons.copy,
            label: 'Copy',
          ),
          SlidableAction(
            onPressed: (_) => _deleteHobby(hobby),
            backgroundColor: AppConstants.errorColor,
            foregroundColor: Colors.white,
            icon: Icons.delete,
            label: 'Delete',
            borderRadius: BorderRadius.horizontal(
              right: Radius.circular(AppConstants.radiusM),
            ),
          ),
        ],
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(AppConstants.radiusL),
          border: Border.all(
            color: Theme.of(context).colorScheme.outline.withOpacity(0.1),
          ),
          boxShadow: [
            BoxShadow(
              color: Theme.of(context).colorScheme.shadow.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    _getHobbyIcon(hobby.category),
                    color: AppConstants.primaryColor,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      hobby.name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppConstants.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppConstants.radiusS),
                ),
                child: Text(
                  hobby.category,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppConstants.primaryColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              if (hobby.description.isNotEmpty)
                Expanded(
                  child: Text(
                    hobby.description,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getHobbyIcon(String category) {
    switch (category) {
      case 'Sports & Fitness':
        return Icons.sports_soccer;
      case 'Arts & Creative':
        return Icons.palette;
      case 'Technology':
        return Icons.computer;
      case 'Travel & Adventure':
        return Icons.flight;
      case 'Reading & Learning':
        return Icons.book;
      case 'Music & Entertainment':
        return Icons.music_note;
      case 'Cooking & Food':
        return Icons.restaurant;
      case 'Gaming':
        return Icons.sports_esports;
      case 'Photography':
        return Icons.camera_alt;
      case 'Volunteering':
        return Icons.volunteer_activism;
      case 'Collecting':
        return Icons.collections;
      default:
        return Icons.favorite;
    }
  }
}

class HobbyForm extends StatefulWidget {
  final Hobby? hobby;
  final String resumeId;
  final Future<void> Function(Hobby) onSave;

  const HobbyForm({
    super.key,
    this.hobby,
    required this.resumeId,
    required this.onSave,
  });

  @override
  State<HobbyForm> createState() => _HobbyFormState();
}

class _HobbyFormState extends State<HobbyForm>
    with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormBuilderState>();
  late AnimationController _slideController;
  late Animation<Offset> _slideAnimation;

  static const List<String> _categories = HobbiesService.hobbyCategories;

  @override
  void initState() {
    super.initState();
    _slideController = AnimationController(
      duration: AppConstants.animationNormal,
      vsync: this,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));
    _slideController.forward();
  }

  @override
  void dispose() {
    _slideController.dispose();
    super.dispose();
  }

  void _saveForm() {
    if (_formKey.currentState?.saveAndValidate() ?? false) {
      final formData = _formKey.currentState!.value;
      final hobby = Hobby(
        id: widget.hobby?.id ?? '',
        resumeId: widget.resumeId,
        name: formData['name'] ?? '',
        description: formData['description'] ?? '',
        category: formData['category'] ?? 'Other',
        orderIndex: widget.hobby?.orderIndex ?? 0,
      );
      widget.onSave(hobby);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _slideAnimation,
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(AppConstants.radiusXL),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Handle bar
              Container(
                margin: const EdgeInsets.only(top: 12, bottom: 16),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.outline.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              
              // Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.hobby == null ? 'Add Hobby' : 'Edit Hobby',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 16),
              
              // Form
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: FormBuilder(
                    key: _formKey,
                    initialValue: {
                      'name': widget.hobby?.name ?? '',
                      'description': widget.hobby?.description ?? '',
                      'category': widget.hobby?.category ?? 'Other',
                    },
                    child: Column(
                      children: [
                        FormBuilderTextField(
                          name: 'name',
                          decoration: const InputDecoration(
                            labelText: 'Hobby Name',
                            hintText: 'e.g., Photography, Running, Cooking',
                            prefixIcon: Icon(Icons.favorite),
                          ),
                          validator: FormBuilderValidators.compose([
                            FormBuilderValidators.required(),
                            FormBuilderValidators.maxLength(50),
                          ]),
                        ),
                        
                        const SizedBox(height: 16),
                        
                        FormBuilderDropdown<String>(
                          name: 'category',
                          decoration: const InputDecoration(
                            labelText: 'Category',
                            prefixIcon: Icon(Icons.category),
                          ),
                          items: _categories.map((category) {
                            return DropdownMenuItem(
                              value: category,
                              child: Text(category),
                            );
                          }).toList(),
                          validator: FormBuilderValidators.required(),
                        ),
                        
                        const SizedBox(height: 16),
                        
                        FormBuilderTextField(
                          name: 'description',
                          decoration: const InputDecoration(
                            labelText: 'Description (Optional)',
                            hintText: 'Brief description of your hobby...',
                            prefixIcon: Icon(Icons.description),
                          ),
                          maxLines: 3,
                          validator: FormBuilderValidators.compose([
                            FormBuilderValidators.maxLength(200),
                          ]),
                        ),
                        
                        const SizedBox(height: 32),
                        
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _saveForm,
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(AppConstants.radiusM),
                              ),
                            ),
                            child: Text(
                              widget.hobby == null ? 'Add Hobby' : 'Update Hobby',
                              style: const TextStyle(fontSize: 16),
                            ),
                          ),
                        ),
                        
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
} 