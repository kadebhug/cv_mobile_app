import 'package:cv_app/core/constants/app_constants.dart';
import 'package:flutter/material.dart';

class PersonalDetailsSection extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  final Function() onPhotoUpload;

  const PersonalDetailsSection({
    super.key,
    required this.formKey,
    required this.onPhotoUpload,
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
  final _cityStateController = TextEditingController();
  final _countryController = TextEditingController();
  
  // Additional details controllers
  final _postalCodeController = TextEditingController();
  final _dateOfBirthController = TextEditingController();
  final _placeOfBirthController = TextEditingController();
  final _nationalityController = TextEditingController();
  
  bool _showAdditionalDetails = false;
  bool _hasDriversLicense = false;

  @override
  void dispose() {
    _jobTitleController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _cityStateController.dispose();
    _countryController.dispose();
    _postalCodeController.dispose();
    _dateOfBirthController.dispose();
    _placeOfBirthController.dispose();
    _nationalityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
          _buildCityStateField(),
          const SizedBox(height: 16),
          _buildCountryField(),
          const SizedBox(height: 24),
          _buildAdditionalDetailsSection(),
        ],
      ),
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
              'Optional',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Theme.of(context).colorScheme.outline),
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(8),
                      onTap: widget.onPhotoUpload,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.upload,
                              size: 16,
                              color: Colors.grey,
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              'Upload',
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        const Spacer(),
        _buildProfilePlaceholder(),
      ],
    );
  }

  Widget _buildProfilePlaceholder() {
    return Container(
      width: 100,
      height: 100,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: AppConstants.primaryGradient,
        border: Border.all(color: Colors.black, width: 2),
      ),
      child: const Center(
        child: Icon(
          Icons.person,
          size: 30,
          color: Colors.black54,
        ),
      ),
    );
  }

  Widget _buildJobTitleField() {
    return _buildTextField(
      label: 'Job Title',
      controller: _jobTitleController,
      validator: (value) {
        // if (value == null || value.isEmpty) {
        //   return 'Please enter your job title';
        // }
        return null;
      },
    );
  }

  Widget _buildNameFields() {
    return Row(
      children: [
        Expanded(
          child: _buildTextField(
            label: 'First Name',
            controller: _firstNameController,
            validator: (value) {
              // if (value == null || value.isEmpty) {
              //   return 'Please enter your first name';
              // }
              return null;
            },
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildTextField(
            label: 'Last Name',
            controller: _lastNameController,
            validator: (value) {
              // if (value == null || value.isEmpty) {
              //   return 'Please enter your last name';
              // }
              return null;
            },
          ),
        ),
      ],
    );
  }

  Widget _buildEmailField() {
    return _buildTextField(
      label: 'Email',
      controller: _emailController,
      keyboardType: TextInputType.emailAddress,
      validator: (value) {
        // if (value == null || value.isEmpty) {
        //   return 'Please enter your email';
        // }
        // if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
        //   return 'Please enter a valid email';
        // }
        return null;
      },
    );
  }

  Widget _buildPhoneField() {
    return _buildTextField(
      label: 'Phone',
      controller: _phoneController,
      keyboardType: TextInputType.phone,
      validator: (value) {
        // if (value == null || value.isEmpty) {
        //   return 'Please enter your phone number';
        // }
        return null;
      },
    );
  }

  Widget _buildAddressField() {
    return _buildTextField(
      label: 'Address',
      controller: _addressController,
      validator: (value) {
        // if (value == null || value.isEmpty) {
        //   return 'Please enter your address';
        // }
        return null;
      },
    );
  }

  Widget _buildCityStateField() {
    return _buildTextField(
      label: 'City/State',
      controller: _cityStateController,
      validator: (value) {
        // if (value == null || value.isEmpty) {
        //   return 'Please enter your city and state';
        // }
        return null;
      },
    );
  }

  Widget _buildCountryField() {
    return _buildTextField(
      label: 'Country',
      controller: _countryController,
      validator: (value) {
        // if (value == null || value.isEmpty) {
        //   return 'Please enter your country';
        // }
        return null;
      },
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
      controller: _postalCodeController,
      keyboardType: TextInputType.number,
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
      controller: _dateOfBirthController,
      keyboardType: TextInputType.datetime,
    );
  }

  Widget _buildPlaceOfBirthField() {
    return _buildTextField(
      label: 'Place of Birth',
      controller: _placeOfBirthController,
    );
  }

  Widget _buildNationalityField() {
    return _buildTextField(
      label: 'Nationality',
      controller: _nationalityController,
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          validator: validator,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.grey[100],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
          ),
          style: const TextStyle(
            fontSize: 16,
            color: Colors.black,
          ),
        ),
      ],
    );
  }
} 