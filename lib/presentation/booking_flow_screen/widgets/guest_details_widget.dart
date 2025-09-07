import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class GuestDetailsWidget extends StatefulWidget {
  final Function(Map<String, dynamic>) onDetailsChanged;
  final Map<String, dynamic> initialData;

  const GuestDetailsWidget({
    Key? key,
    required this.onDetailsChanged,
    required this.initialData,
  }) : super(key: key);

  @override
  State<GuestDetailsWidget> createState() => _GuestDetailsWidgetState();
}

class _GuestDetailsWidgetState extends State<GuestDetailsWidget> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _firstNameController;
  late TextEditingController _lastNameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _specialRequestsController;

  Map<String, String> _errors = {};
  bool _isValidating = false;

  @override
  void initState() {
    super.initState();
    _firstNameController =
        TextEditingController(text: widget.initialData['firstName'] ?? '');
    _lastNameController =
        TextEditingController(text: widget.initialData['lastName'] ?? '');
    _emailController =
        TextEditingController(text: widget.initialData['email'] ?? '');
    _phoneController =
        TextEditingController(text: widget.initialData['phone'] ?? '');
    _specialRequestsController = TextEditingController(
        text: widget.initialData['specialRequests'] ?? '');

    // Add listeners to update parent
    _firstNameController.addListener(_updateParent);
    _lastNameController.addListener(_updateParent);
    _emailController.addListener(_updateParent);
    _phoneController.addListener(_updateParent);
    _specialRequestsController.addListener(_updateParent);
  }

  void _updateParent() {
    final data = {
      'firstName': _firstNameController.text,
      'lastName': _lastNameController.text,
      'email': _emailController.text,
      'phone': _phoneController.text,
      'specialRequests': _specialRequestsController.text,
      'isValid': _validateForm(),
    };
    widget.onDetailsChanged(data);
  }

  bool _validateForm() {
    return _firstNameController.text.isNotEmpty &&
        _lastNameController.text.isNotEmpty &&
        _emailController.text.isNotEmpty &&
        _isValidEmail(_emailController.text) &&
        _phoneController.text.isNotEmpty &&
        _phoneController.text.length >= 10;
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  void _validateField(String field, String value) {
    setState(() {
      _errors.remove(field);

      switch (field) {
        case 'firstName':
          if (value.isEmpty) _errors[field] = 'First name is required';
          break;
        case 'lastName':
          if (value.isEmpty) _errors[field] = 'Last name is required';
          break;
        case 'email':
          if (value.isEmpty) {
            _errors[field] = 'Email is required';
          } else if (!_isValidEmail(value)) {
            _errors[field] = 'Please enter a valid email';
          }
          break;
        case 'phone':
          if (value.isEmpty) {
            _errors[field] = 'Phone number is required';
          } else if (value.length < 10) {
            _errors[field] = 'Phone number must be at least 10 digits';
          }
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4.w),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Guest Details',
              style: AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 2.h),

            // First Name
            _buildInputField(
              controller: _firstNameController,
              label: 'First Name',
              hint: 'Enter your first name',
              field: 'firstName',
              keyboardType: TextInputType.name,
              textCapitalization: TextCapitalization.words,
            ),
            SizedBox(height: 2.h),

            // Last Name
            _buildInputField(
              controller: _lastNameController,
              label: 'Last Name',
              hint: 'Enter your last name',
              field: 'lastName',
              keyboardType: TextInputType.name,
              textCapitalization: TextCapitalization.words,
            ),
            SizedBox(height: 2.h),

            // Email
            _buildInputField(
              controller: _emailController,
              label: 'Email Address',
              hint: 'Enter your email address',
              field: 'email',
              keyboardType: TextInputType.emailAddress,
            ),
            SizedBox(height: 2.h),

            // Phone
            _buildInputField(
              controller: _phoneController,
              label: 'Phone Number',
              hint: 'Enter your phone number',
              field: 'phone',
              keyboardType: TextInputType.phone,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            ),
            SizedBox(height: 2.h),

            // Special Requests
            _buildInputField(
              controller: _specialRequestsController,
              label: 'Special Requests (Optional)',
              hint: 'Any special requests or preferences',
              field: 'specialRequests',
              maxLines: 3,
              isRequired: false,
            ),

            SizedBox(height: 2.h),

            // Important Note
            Container(
              padding: EdgeInsets.all(3.w),
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppTheme.lightTheme.colorScheme.primary
                      .withValues(alpha: 0.3),
                ),
              ),
              child: Row(
                children: [
                  CustomIconWidget(
                    iconName: 'info',
                    color: AppTheme.lightTheme.colorScheme.primary,
                    size: 20,
                  ),
                  SizedBox(width: 3.w),
                  Expanded(
                    child: Text(
                      'Please ensure all details match your government ID for a smooth check-in process.',
                      style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.lightTheme.colorScheme.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required String field,
    TextInputType keyboardType = TextInputType.text,
    TextCapitalization textCapitalization = TextCapitalization.none,
    List<TextInputFormatter>? inputFormatters,
    int maxLines = 1,
    bool isRequired = true,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            text: label,
            style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w500,
            ),
            children: isRequired
                ? [
                    TextSpan(
                      text: ' *',
                      style: TextStyle(
                        color: AppTheme.lightTheme.colorScheme.error,
                      ),
                    ),
                  ]
                : null,
          ),
        ),
        SizedBox(height: 1.h),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          textCapitalization: textCapitalization,
          inputFormatters: inputFormatters,
          maxLines: maxLines,
          onChanged: (value) => _validateField(field, value),
          decoration: InputDecoration(
            hintText: hint,
            errorText: _errors[field],
            suffixIcon: isRequired &&
                    controller.text.isNotEmpty &&
                    !_errors.containsKey(field)
                ? CustomIconWidget(
                    iconName: 'check_circle',
                    color: AppTheme.successLight,
                    size: 20,
                  )
                : null,
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _specialRequestsController.dispose();
    super.dispose();
  }
}
