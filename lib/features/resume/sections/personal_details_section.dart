import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import '../../../shared/widgets/general/photo_picker_widget.dart';
import '../../../shared/models/personal_info.dart';
import '../../../shared/services/validation_service.dart';
import '../bloc/resume_creation_bloc.dart';
import '../bloc/resume_creation_event.dart';
import '../bloc/resume_creation_state.dart';

class PersonalDetailsSection extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  final String? resumeId;
  final String? initialPhotoPath;
  final Function(String? photoPath)? onPhotoChanged;

  const PersonalDetailsSection({
    super.key,
    required this.formKey,
    this.resumeId,
    this.initialPhotoPath,
    this.onPhotoChanged,
  });

  @override
  State<PersonalDetailsSection> createState() => _PersonalDetailsSectionState();
}

class _PersonalDetailsSectionState extends State<PersonalDetailsSection> {
  final _jobTitleController = TextEditingController();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _cityController = TextEditingController();
  final _stateController = TextEditingController();
  final _zipCodeController = TextEditingController();
  final _countryController = TextEditingController();
  final _summaryController = TextEditingController();
  final _linkedinUrlController = TextEditingController();
  final _websiteUrlController = TextEditingController();
  
  // Additional details controllers
  final _postalCodeController = TextEditingController();
  final _dateOfBirthController = TextEditingController();
  final _placeOfBirthController = TextEditingController();
  final _nationalityController = TextEditingController();
  
  bool _showAdditionalDetails = false;
  bool _hasDriversLicense = false;
  
  // Generate a resume ID if not provided
  late final String _resumeId;
  
  // Validation service
  final ValidationService _validationService = ValidationService();
  
  // Field validation errors
  final Map<String, List<String>> _fieldErrors = {};
  
  // Current photo path
  String? _currentPhotoPath;

  @override
  void initState() {
    super.initState();
    _resumeId = widget.resumeId ?? const Uuid().v4();
    _currentPhotoPath = widget.initialPhotoPath;
    
    // Add listeners for real-time validation
    _addValidationListeners();
  }
  
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Load existing data after the widget is built and context is available
    _loadExistingData();
  }

  void _addValidationListeners() {
    // Add listeners for real-time validation
    _firstNameController.addListener(() => _validateField('firstName', _firstNameController.text));
    _lastNameController.addListener(() => _validateField('lastName', _lastNameController.text));
    _emailController.addListener(() => _validateField('email', _emailController.text));
    _phoneController.addListener(() => _validateField('phone', _phoneController.text));
    _addressController.addListener(() => _validateField('address', _addressController.text));
    _cityController.addListener(() => _validateField('city', _cityController.text));
    _stateController.addListener(() => _validateField('state', _stateController.text));
    _zipCodeController.addListener(() => _validateField('zipCode', _zipCodeController.text));
    _countryController.addListener(() => _validateField('country', _countryController.text));
    _summaryController.addListener(() => _validateField('summary', _summaryController.text));
    _linkedinUrlController.addListener(() => _validateField('linkedinUrl', _linkedinUrlController.text));
    _websiteUrlController.addListener(() => _validateField('websiteUrl', _websiteUrlController.text));
    
    // Add listeners for auto-save
    _firstNameController.addListener(_scheduleAutoSave);
    _lastNameController.addListener(_scheduleAutoSave);
    _emailController.addListener(_scheduleAutoSave);
    _phoneController.addListener(_scheduleAutoSave);
    _addressController.addListener(_scheduleAutoSave);
    _cityController.addListener(_scheduleAutoSave);
    _stateController.addListener(_scheduleAutoSave);
    _zipCodeController.addListener(_scheduleAutoSave);
    _countryController.addListener(_scheduleAutoSave);
    _summaryController.addListener(_scheduleAutoSave);
    _jobTitleController.addListener(_scheduleAutoSave);
    _linkedinUrlController.addListener(_scheduleAutoSave);
    _websiteUrlController.addListener(_scheduleAutoSave);
  }
  
  void _loadExistingData() {
    // Load existing personal info from BLoC state
    final bloc = context.read<ResumeCreationBloc>();
    final state = bloc.state;
    
    if (state is ResumeCreationLoaded && state.completeResume.personalInfo != null) {
      final personalInfo = state.completeResume.personalInfo!;
      
      _jobTitleController.text = personalInfo.jobTitle ?? '';
      _firstNameController.text = personalInfo.firstName;
      _lastNameController.text = personalInfo.lastName;
      _emailController.text = personalInfo.email;
      _phoneController.text = personalInfo.phone;
      _addressController.text = personalInfo.address;
      _cityController.text = personalInfo.city;
      _stateController.text = personalInfo.state;
      _zipCodeController.text = personalInfo.zipCode;
      _countryController.text = personalInfo.country;
      _summaryController.text = personalInfo.summary;
      _linkedinUrlController.text = personalInfo.linkedinUrl ?? '';
      _websiteUrlController.text = personalInfo.websiteUrl ?? '';
      _currentPhotoPath = personalInfo.photoPath;
    }
  }
  
  void _validateField(String fieldName, String value) {
    // Create a temporary PersonalInfo object for validation
    final personalInfo = _createPersonalInfoFromForm();
    final validationResult = _validationService.validatePersonalInfo(personalInfo);
    
    setState(() {
      if (validationResult.hasFieldError(fieldName)) {
        _fieldErrors[fieldName] = validationResult.getFieldErrors(fieldName);
      } else {
        _fieldErrors.remove(fieldName);
      }
    });
  }
  
  void _scheduleAutoSave() {
    // Update the BLoC with current form data
    final personalInfo = _createPersonalInfoFromForm();
    context.read<ResumeCreationBloc>().add(UpdatePersonalInfo(personalInfo: personalInfo));
  }
  
  PersonalInfo _createPersonalInfoFromForm() {
    return PersonalInfo(
      id: const Uuid().v4(),
      resumeId: _resumeId,
      firstName: _firstNameController.text.trim(),
      lastName: _lastNameController.text.trim(),
      jobTitle: _jobTitleController.text.trim().isEmpty ? null : _jobTitleController.text.trim(),
      email: _emailController.text.trim(),
      phone: _phoneController.text.trim(),
      address: _addressController.text.trim(),
      city: _cityController.text.trim(),
      state: _stateController.text.trim(),
      zipCode: _zipCodeController.text.trim(),
      country: _countryController.text.trim(),
      summary: _summaryController.text.trim(),
      photoPath: _currentPhotoPath,
      linkedinUrl: _linkedinUrlController.text.trim().isEmpty ? null : _linkedinUrlController.text.trim(),
      websiteUrl: _websiteUrlController.text.trim().isEmpty ? null : _websiteUrlController.text.trim(),
    );
  }

  @override
  void dispose() {
    _jobTitleController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _zipCodeController.dispose();
    _countryController.dispose();
    _summaryController.dispose();
    _linkedinUrlController.dispose();
    _websiteUrlController.dispose();
    _postalCodeController.dispose();
    _dateOfBirthController.dispose();
    _placeOfBirthController.dispose();
    _nationalityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ResumeCreationBloc, ResumeCreationState>(
      builder: (context, state) {
        return Form(
          key: widget.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle(),
              const SizedBox(height: 24),
              _buildPhotoSection(),
              const SizedBox(height: 24),
              _buildJobTitleField(),
              const SizedBox(height: 16),
              _buildNameFields(),
              const SizedBox(height: 16),
              _buildEmailField(),
              const SizedBox(height: 16),
              _buildPhoneField(),
              const SizedBox(height: 16),
              _buildAddressField(),
              const SizedBox(height: 16),
              _buildCityStateFields(),
              const SizedBox(height: 16),
              _buildZipCodeField(),
              const SizedBox(height: 16),
              _buildCountryField(),
              const SizedBox(height: 16),
              _buildSummaryField(),
              const SizedBox(height: 16),
              _buildLinkedInField(),
              const SizedBox(height: 16),
              _buildWebsiteField(),
              const SizedBox(height: 24),
              _buildAdditionalDetailsSection(),
              if (state is ResumeCreationValidationError) ...[
                const SizedBox(height: 16),
                _buildValidationErrorsCard(state.validationErrors),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildSectionTitle() {
    return const Text(
      'Personal Information',
      style: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
    );
  }

  Widget _buildPhotoSection() {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Add Photo',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Optional - Tap photo to change',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
          ],
        ),
        const Spacer(),
        PhotoPickerWidget(
          resumeId: _resumeId,
          initialPhotoPath: _currentPhotoPath,
          onPhotoChanged: (photoPath) {
            setState(() {
              _currentPhotoPath = photoPath;
            });
            
            // Update the BLoC with the new photo path
            _scheduleAutoSave();
            
            // Call the parent callback if provided
            if (widget.onPhotoChanged != null) {
              widget.onPhotoChanged!(photoPath);
            }
          },
          size: 100,
          allowCropping: true,
        ),
      ],
    );
  }

  Widget _buildJobTitleField() {
    return _buildTextField(
      label: 'Job Title',
      fieldName: 'jobTitle',
      controller: _jobTitleController,
      hintText: 'e.g. Software Engineer, Marketing Manager',
      maxLength: 100,
      required: false,
    );
  }

  Widget _buildNameFields() {
    return Row(
      children: [
        Expanded(
          child: _buildTextField(
            label: 'First Name',
            fieldName: 'firstName',
            controller: _firstNameController,
            hintText: 'John',
            maxLength: 50,
            required: true,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildTextField(
            label: 'Last Name',
            fieldName: 'lastName',
            controller: _lastNameController,
            hintText: 'Doe',
            maxLength: 50,
            required: true,
          ),
        ),
      ],
    );
  }

  Widget _buildEmailField() {
    return _buildTextField(
      label: 'Email',
      fieldName: 'email',
      controller: _emailController,
      keyboardType: TextInputType.emailAddress,
      hintText: 'john.doe@example.com',
      required: true,
    );
  }

  Widget _buildPhoneField() {
    return _buildTextField(
      label: 'Phone',
      fieldName: 'phone',
      controller: _phoneController,
      keyboardType: TextInputType.phone,
      hintText: '+1 (555) 123-4567',
      required: true,
    );
  }

  Widget _buildAddressField() {
    return _buildTextField(
      label: 'Address',
      fieldName: 'address',
      controller: _addressController,
      hintText: '123 Main Street',
      maxLength: 100,
      required: true,
    );
  }

  Widget _buildCityStateFields() {
    return Row(
      children: [
        Expanded(
          child: _buildTextField(
            label: 'City',
            fieldName: 'city',
            controller: _cityController,
            hintText: 'New York',
            maxLength: 50,
            required: true,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildTextField(
            label: 'State',
            fieldName: 'state',
            controller: _stateController,
            hintText: 'NY',
            maxLength: 50,
            required: true,
          ),
        ),
      ],
    );
  }
  
  Widget _buildZipCodeField() {
    return _buildTextField(
      label: 'ZIP Code',
      fieldName: 'zipCode',
      controller: _zipCodeController,
      keyboardType: TextInputType.text,
      hintText: '10001',
      maxLength: 10,
      required: true,
    );
  }

  Widget _buildCountryField() {
    return _buildTextField(
      label: 'Country',
      fieldName: 'country',
      controller: _countryController,
      hintText: 'United States',
      maxLength: 50,
      required: true,
    );
  }
  
  Widget _buildSummaryField() {
    return _buildTextField(
      label: 'Professional Summary',
      fieldName: 'summary',
      controller: _summaryController,
      hintText: 'Write a brief summary of your professional background and key achievements...',
      maxLength: 500,
      maxLines: 4,
      required: true,
    );
  }
  
  Widget _buildLinkedInField() {
    return _buildTextField(
      label: 'LinkedIn URL',
      fieldName: 'linkedinUrl',
      controller: _linkedinUrlController,
      keyboardType: TextInputType.url,
      hintText: 'https://linkedin.com/in/yourprofile',
      required: false,
    );
  }
  
  Widget _buildWebsiteField() {
    return _buildTextField(
      label: 'Website URL',
      fieldName: 'websiteUrl',
      controller: _websiteUrlController,
      keyboardType: TextInputType.url,
      hintText: 'https://yourwebsite.com',
      required: false,
    );
  }

  Widget _buildAdditionalDetailsSection() {
    return Column(
      children: [
        InkWell(
          onTap: () {
            setState(() {
              _showAdditionalDetails = !_showAdditionalDetails;
            });
          },
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey[300]!),
            ),
            child: Row(
              children: [
                Icon(
                  _showAdditionalDetails ? Icons.expand_less : Icons.expand_more,
                  color: Colors.grey[600],
                ),
                const SizedBox(width: 8),
                Text(
                  'Add more details',
                  style: TextStyle(
                    color: Colors.grey[700],
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
        if (_showAdditionalDetails) ...[
          const SizedBox(height: 16),
          _buildPostalCodeField(),
          const SizedBox(height: 16),
          _buildDriversLicenseToggle(),
          const SizedBox(height: 16),
          _buildDateOfBirthField(),
          const SizedBox(height: 16),
          _buildPlaceOfBirthField(),
          const SizedBox(height: 16),
          _buildNationalityField(),
        ],
      ],
    );
  }

  Widget _buildPostalCodeField() {
    return _buildTextField(
      label: 'Postal Code',
      fieldName: 'postalCode',
      controller: _postalCodeController,
      keyboardType: TextInputType.number,
      required: false,
    );
  }

  Widget _buildDriversLicenseToggle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Drivers License',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Switch(
                value: _hasDriversLicense,
                onChanged: (value) {
                  setState(() {
                    _hasDriversLicense = value;
                  });
                },
                activeColor: const Color(0xFF8B5CF6),
              ),
              const SizedBox(width: 8),
              Text(
                _hasDriversLicense ? 'Yes' : 'No',
                style: TextStyle(
                  color: _hasDriversLicense ? Colors.green : Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDateOfBirthField() {
    return _buildTextField(
      label: 'Date of Birth',
      fieldName: 'dateOfBirth',
      controller: _dateOfBirthController,
      keyboardType: TextInputType.datetime,
      required: false,
    );
  }

  Widget _buildPlaceOfBirthField() {
    return _buildTextField(
      label: 'Place of Birth',
      fieldName: 'placeOfBirth',
      controller: _placeOfBirthController,
      required: false,
    );
  }

  Widget _buildNationalityField() {
    return _buildTextField(
      label: 'Nationality',
      fieldName: 'nationality',
      controller: _nationalityController,
      hintText: 'American',
      required: false,
    );
  }
  
  Widget _buildValidationErrorsCard(Map<String, List<String>> validationErrors) {
    final personalInfoErrors = validationErrors.entries
        .where((entry) => !entry.key.contains('_'))
        .toList();
    
    if (personalInfoErrors.isEmpty) return const SizedBox.shrink();
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.red[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.red[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.error_outline,
                color: Colors.red[700],
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'Please fix the following errors:',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.red[700],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ...personalInfoErrors.expand((entry) => 
            entry.value.map((error) => Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(
                '• $error',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.red[600],
                ),
              ),
            ))
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    required String fieldName,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
    int? maxLength,
    int maxLines = 1,
    String? hintText,
    bool required = false,
  }) {
    final hasError = _fieldErrors.containsKey(fieldName);
    final errors = _fieldErrors[fieldName] ?? [];
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            if (required) ...[
              const SizedBox(width: 4),
              const Text(
                '*',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.red,
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          maxLength: maxLength,
          maxLines: maxLines,
          validator: validator,
          decoration: InputDecoration(
            filled: true,
            fillColor: hasError ? Colors.red[50] : Colors.grey[100],
            hintText: hintText,
            hintStyle: TextStyle(
              color: Colors.grey[500],
              fontSize: 16,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: hasError 
                  ? const BorderSide(color: Colors.red, width: 1)
                  : BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: hasError 
                  ? const BorderSide(color: Colors.red, width: 1)
                  : BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: hasError ? Colors.red : const Color(0xFF8B5CF6),
                width: 2,
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            counterText: maxLength != null ? null : '',
          ),
          style: const TextStyle(
            fontSize: 16,
            color: Colors.black,
          ),
        ),
        if (hasError) ...[
          const SizedBox(height: 4),
          ...errors.map((error) => Padding(
            padding: const EdgeInsets.only(bottom: 2),
            child: Text(
              error,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.red,
              ),
            ),
          )),
        ],
        if (maxLength != null && !hasError) ...[
          const SizedBox(height: 4),
          Text(
            '${controller.text.length}/$maxLength characters',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
            ),
          ),
        ],
      ],
    );
  }
} 