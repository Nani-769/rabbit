import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class PaymentWidget extends StatefulWidget {
  final Function(Map<String, dynamic>) onPaymentChanged;
  final Map<String, dynamic> initialData;
  final double totalAmount;

  const PaymentWidget({
    Key? key,
    required this.onPaymentChanged,
    required this.initialData,
    required this.totalAmount,
  }) : super(key: key);

  @override
  State<PaymentWidget> createState() => _PaymentWidgetState();
}

class _PaymentWidgetState extends State<PaymentWidget> {
  String _selectedPaymentMethod = 'card';
  bool _savePaymentMethod = false;
  bool _isProcessing = false;

  // Card form controllers
  final TextEditingController _cardNumberController = TextEditingController();
  final TextEditingController _expiryController = TextEditingController();
  final TextEditingController _cvvController = TextEditingController();
  final TextEditingController _cardHolderController = TextEditingController();

  // UPI controller
  final TextEditingController _upiController = TextEditingController();

  // Net banking
  String _selectedBank = '';

  final List<Map<String, dynamic>> _paymentMethods = [
    {
      'id': 'card',
      'title': 'Credit/Debit Card',
      'subtitle': 'Visa, Mastercard, American Express',
      'icon': 'credit_card',
      'popular': true,
    },
    {
      'id': 'upi',
      'title': 'UPI',
      'subtitle': 'Pay using any UPI app',
      'icon': 'account_balance_wallet',
      'popular': true,
    },
    {
      'id': 'netbanking',
      'title': 'Net Banking',
      'subtitle': 'Pay directly from your bank',
      'icon': 'account_balance',
      'popular': false,
    },
    {
      'id': 'wallet',
      'title': 'Digital Wallet',
      'subtitle': 'PayPal, Apple Pay, Google Pay',
      'icon': 'wallet',
      'popular': false,
    },
  ];

  final List<Map<String, String>> _banks = [
    {'name': 'State Bank of India', 'code': 'SBI'},
    {'name': 'HDFC Bank', 'code': 'HDFC'},
    {'name': 'ICICI Bank', 'code': 'ICICI'},
    {'name': 'Axis Bank', 'code': 'AXIS'},
    {'name': 'Punjab National Bank', 'code': 'PNB'},
    {'name': 'Bank of Baroda', 'code': 'BOB'},
    {'name': 'Canara Bank', 'code': 'CANARA'},
    {'name': 'Union Bank of India', 'code': 'UNION'},
  ];

  @override
  void initState() {
    super.initState();
    _selectedPaymentMethod = widget.initialData['paymentMethod'] ?? 'card';
    _savePaymentMethod = widget.initialData['savePaymentMethod'] ?? false;
    _updateParent();
  }

  void _updateParent() {
    final data = {
      'paymentMethod': _selectedPaymentMethod,
      'savePaymentMethod': _savePaymentMethod,
      'isValid': _validatePaymentMethod(),
      'cardNumber': _cardNumberController.text,
      'expiryDate': _expiryController.text,
      'cvv': _cvvController.text,
      'cardHolder': _cardHolderController.text,
      'upiId': _upiController.text,
      'selectedBank': _selectedBank,
    };
    widget.onPaymentChanged(data);
  }

  bool _validatePaymentMethod() {
    switch (_selectedPaymentMethod) {
      case 'card':
        return _cardNumberController.text.length >= 16 &&
            _expiryController.text.length >= 5 &&
            _cvvController.text.length >= 3 &&
            _cardHolderController.text.isNotEmpty;
      case 'upi':
        return _upiController.text.isNotEmpty &&
            _upiController.text.contains('@');
      case 'netbanking':
        return _selectedBank.isNotEmpty;
      case 'wallet':
        return true; // Wallet validation handled externally
      default:
        return false;
    }
  }

  String _formatCardNumber(String value) {
    value = value.replaceAll(' ', '');
    String formatted = '';
    for (int i = 0; i < value.length; i++) {
      if (i > 0 && i % 4 == 0) {
        formatted += ' ';
      }
      formatted += value[i];
    }
    return formatted;
  }

  String _formatExpiry(String value) {
    value = value.replaceAll('/', '');
    if (value.length >= 2) {
      return '${value.substring(0, 2)}/${value.substring(2)}';
    }
    return value;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Payment Method',
            style: AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            'Choose your preferred payment method',
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
            ),
          ),
          SizedBox(height: 3.h),

          // Payment method selection
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _paymentMethods.length,
            separatorBuilder: (context, index) => SizedBox(height: 2.h),
            itemBuilder: (context, index) {
              final method = _paymentMethods[index];
              final isSelected = _selectedPaymentMethod == method['id'];

              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedPaymentMethod = method['id'];
                  });
                  _updateParent();
                },
                child: Container(
                  padding: EdgeInsets.all(4.w),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppTheme.lightTheme.colorScheme.primaryContainer
                        : AppTheme.lightTheme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected
                          ? AppTheme.lightTheme.colorScheme.primary
                          : AppTheme.lightTheme.colorScheme.outline
                              .withValues(alpha: 0.3),
                      width: isSelected ? 2 : 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(2.w),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppTheme.lightTheme.colorScheme.primary
                              : AppTheme.lightTheme.colorScheme
                                  .surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: CustomIconWidget(
                          iconName: method['icon'],
                          color: isSelected
                              ? Colors.white
                              : AppTheme
                                  .lightTheme.colorScheme.onSurfaceVariant,
                          size: 20,
                        ),
                      ),
                      SizedBox(width: 3.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    method['title'],
                                    style: AppTheme
                                        .lightTheme.textTheme.titleMedium
                                        ?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: isSelected
                                          ? AppTheme
                                              .lightTheme.colorScheme.primary
                                          : null,
                                    ),
                                  ),
                                ),
                                if (method['popular'] == true)
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 2.w, vertical: 0.5.h),
                                    decoration: BoxDecoration(
                                      color: AppTheme.warningLight,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      'Popular',
                                      style: AppTheme
                                          .lightTheme.textTheme.labelSmall
                                          ?.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            SizedBox(height: 0.5.h),
                            Text(
                              method['subtitle'],
                              style: AppTheme.lightTheme.textTheme.bodySmall
                                  ?.copyWith(
                                color: AppTheme
                                    .lightTheme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 3.w),
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isSelected
                              ? AppTheme.lightTheme.colorScheme.primary
                              : Colors.transparent,
                          border: Border.all(
                            color: isSelected
                                ? AppTheme.lightTheme.colorScheme.primary
                                : AppTheme.lightTheme.colorScheme.outline,
                            width: 2,
                          ),
                        ),
                        child: isSelected
                            ? CustomIconWidget(
                                iconName: 'check',
                                color: Colors.white,
                                size: 16,
                              )
                            : null,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),

          SizedBox(height: 4.h),

          // Payment method specific forms
          _buildPaymentForm(),

          SizedBox(height: 3.h),

          // Save payment method
          if (_selectedPaymentMethod == 'card' ||
              _selectedPaymentMethod == 'upi') ...[
            Row(
              children: [
                Checkbox(
                  value: _savePaymentMethod,
                  onChanged: (value) {
                    setState(() {
                      _savePaymentMethod = value ?? false;
                    });
                    _updateParent();
                  },
                ),
                SizedBox(width: 2.w),
                Expanded(
                  child: Text(
                    'Save this payment method for future bookings',
                    style: AppTheme.lightTheme.textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
            SizedBox(height: 3.h),
          ],

          // Security info
          Container(
            padding: EdgeInsets.all(3.w),
            decoration: BoxDecoration(
              color: AppTheme.lightTheme.colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                CustomIconWidget(
                  iconName: 'security',
                  color: AppTheme.lightTheme.colorScheme.primary,
                  size: 16,
                ),
                SizedBox(width: 3.w),
                Expanded(
                  child: Text(
                    'Your payment information is encrypted and secure. We use industry-standard SSL encryption.',
                    style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                      color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentForm() {
    switch (_selectedPaymentMethod) {
      case 'card':
        return _buildCardForm();
      case 'upi':
        return _buildUPIForm();
      case 'netbanking':
        return _buildNetBankingForm();
      case 'wallet':
        return _buildWalletForm();
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildCardForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Card Details',
          style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 2.h),

        // Card Number
        TextFormField(
          controller: _cardNumberController,
          keyboardType: TextInputType.number,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(16),
            TextInputFormatter.withFunction((oldValue, newValue) {
              return TextEditingValue(
                text: _formatCardNumber(newValue.text),
                selection: TextSelection.collapsed(
                  offset: _formatCardNumber(newValue.text).length,
                ),
              );
            }),
          ],
          onChanged: (value) => _updateParent(),
          decoration: const InputDecoration(
            labelText: 'Card Number',
            hintText: '1234 5678 9012 3456',
            prefixIcon: Icon(Icons.credit_card),
          ),
        ),
        SizedBox(height: 2.h),

        // Expiry and CVV
        Row(
          children: [
            Expanded(
              child: TextFormField(
                controller: _expiryController,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(4),
                  TextInputFormatter.withFunction((oldValue, newValue) {
                    return TextEditingValue(
                      text: _formatExpiry(newValue.text),
                      selection: TextSelection.collapsed(
                        offset: _formatExpiry(newValue.text).length,
                      ),
                    );
                  }),
                ],
                onChanged: (value) => _updateParent(),
                decoration: const InputDecoration(
                  labelText: 'Expiry Date',
                  hintText: 'MM/YY',
                ),
              ),
            ),
            SizedBox(width: 4.w),
            Expanded(
              child: TextFormField(
                controller: _cvvController,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(4),
                ],
                onChanged: (value) => _updateParent(),
                decoration: const InputDecoration(
                  labelText: 'CVV',
                  hintText: '123',
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 2.h),

        // Cardholder Name
        TextFormField(
          controller: _cardHolderController,
          textCapitalization: TextCapitalization.words,
          onChanged: (value) => _updateParent(),
          decoration: const InputDecoration(
            labelText: 'Cardholder Name',
            hintText: 'John Doe',
            prefixIcon: Icon(Icons.person),
          ),
        ),
      ],
    );
  }

  Widget _buildUPIForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'UPI Details',
          style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 2.h),

        TextFormField(
          controller: _upiController,
          keyboardType: TextInputType.emailAddress,
          onChanged: (value) => _updateParent(),
          decoration: const InputDecoration(
            labelText: 'UPI ID',
            hintText: 'yourname@paytm',
            prefixIcon: Icon(Icons.account_balance_wallet),
          ),
        ),
        SizedBox(height: 2.h),

        // Popular UPI apps
        Text(
          'Popular UPI Apps',
          style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 1.h),

        Wrap(
          spacing: 2.w,
          runSpacing: 1.h,
          children: [
            _buildUPIAppChip('Google Pay', 'googlepay@okaxis'),
            _buildUPIAppChip('PhonePe', 'phonepe@ybl'),
            _buildUPIAppChip('Paytm', 'paytm@paytm'),
            _buildUPIAppChip('BHIM', 'bhim@upi'),
          ],
        ),
      ],
    );
  }

  Widget _buildUPIAppChip(String name, String suffix) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _upiController.text = 'user@${suffix.split('@')[1]}';
        });
        _updateParent();
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
        decoration: BoxDecoration(
          color: AppTheme.lightTheme.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color:
                AppTheme.lightTheme.colorScheme.outline.withValues(alpha: 0.3),
          ),
        ),
        child: Text(
          name,
          style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildNetBankingForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select Your Bank',
          style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 2.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
          decoration: BoxDecoration(
            border: Border.all(
              color: AppTheme.lightTheme.colorScheme.outline
                  .withValues(alpha: 0.3),
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _selectedBank.isEmpty ? null : _selectedBank,
              hint: const Text('Choose your bank'),
              isExpanded: true,
              items: _banks.map((bank) {
                return DropdownMenuItem<String>(
                  value: bank['code'],
                  child: Text(bank['name']!),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedBank = value ?? '';
                });
                _updateParent();
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildWalletForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Digital Wallet Options',
          style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 2.h),
        Container(
          padding: EdgeInsets.all(4.w),
          decoration: BoxDecoration(
            color: AppTheme.lightTheme.colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              CustomIconWidget(
                iconName: 'wallet',
                color: AppTheme.lightTheme.colorScheme.primary,
                size: 48,
              ),
              SizedBox(height: 2.h),
              Text(
                'You will be redirected to complete the payment using your preferred digital wallet.',
                textAlign: TextAlign.center,
                style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _cardNumberController.dispose();
    _expiryController.dispose();
    _cvvController.dispose();
    _cardHolderController.dispose();
    _upiController.dispose();
    super.dispose();
  }
}
