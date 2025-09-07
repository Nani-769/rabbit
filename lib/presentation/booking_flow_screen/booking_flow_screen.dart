import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/addons_widget.dart';
import './widgets/guest_details_widget.dart';
import './widgets/payment_widget.dart';
import './widgets/price_breakdown_widget.dart';
import './widgets/progress_indicator_widget.dart';

class BookingFlowScreen extends StatefulWidget {
  const BookingFlowScreen({Key? key}) : super(key: key);

  @override
  State<BookingFlowScreen> createState() => _BookingFlowScreenState();
}

class _BookingFlowScreenState extends State<BookingFlowScreen> with TickerProviderStateMixin {
  final PageController _pageController = PageController();
  final ScrollController _scrollController = ScrollController();
  
  int _currentStep = 0;
  bool _isPriceBreakdownExpanded = false;
  bool _isProcessingPayment = false;
  bool _keyboardVisible = false;

  final List<String> _steps = [
    'Guest Details',
    'Add-ons',
    'Payment',
    'Confirmation',
  ];

  // Booking data
  Map<String, dynamic> _guestDetails = {};
  Map<String, dynamic> _addonsData = {};
  Map<String, dynamic> _paymentData = {};
  
  // Mock property data
  final Map<String, dynamic> _propertyData = {
    'name': 'Cozy Downtown Hostel',
    'location': 'Manhattan, New York',
    'roomType': 'Private Room with Shared Bath',
    'checkIn': DateTime.now().add(const Duration(days: 3)),
    'checkOut': DateTime.now().add(const Duration(days: 5)),
    'guests': 2,
    'nights': 2,
    'basePrice': 120.0,
    'image': 'https://images.unsplash.com/photo-1566073771259-6a8506099945?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80',
  };

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkKeyboardVisibility();
    });
  }

  void _checkKeyboardVisibility() {
    final mediaQuery = MediaQuery.of(context);
    setState(() {
      _keyboardVisible = mediaQuery.viewInsets.bottom > 0;
    });
  }

  void _onGuestDetailsChanged(Map<String, dynamic> data) {
    setState(() {
      _guestDetails = data;
    });
  }

  void _onAddonsChanged(Map<String, dynamic> data) {
    setState(() {
      _addonsData = data;
    });
  }

  void _onPaymentChanged(Map<String, dynamic> data) {
    setState(() {
      _paymentData = data;
    });
  }

  void _onPriceBreakdownExpandChanged(bool expanded) {
    setState(() {
      _isPriceBreakdownExpanded = expanded;
    });
  }

  bool _canProceedToNextStep() {
    switch (_currentStep) {
      case 0:
        return _guestDetails['isValid'] == true;
      case 1:
        return true; // Add-ons are optional
      case 2:
        return _paymentData['isValid'] == true;
      default:
        return false;
    }
  }

  void _nextStep() {
    if (_currentStep < _steps.length - 1 && _canProceedToNextStep()) {
      setState(() {
        _currentStep++;
      });
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      
      // Scroll to top when moving to next step
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      setState(() {
        _currentStep--;
      });
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      
      // Scroll to top when moving to previous step
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  Future<void> _processPayment() async {
    setState(() {
      _isProcessingPayment = true;
    });

    // Simulate payment processing
    await Future.delayed(const Duration(seconds: 3));

    // Mock payment success (90% success rate)
    final isSuccess = DateTime.now().millisecond % 10 != 0;

    if (isSuccess) {
      setState(() {
        _isProcessingPayment = false;
        _currentStep = 3; // Move to confirmation
      });
      _pageController.animateToPage(
        3,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      setState(() {
        _isProcessingPayment = false;
      });
      _showPaymentErrorDialog();
    }
  }

  void _showPaymentErrorDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            CustomIconWidget(
              iconName: 'error',
              color: AppTheme.lightTheme.colorScheme.error,
              size: 24,
            ),
            SizedBox(width: 3.w),
            const Text('Payment Failed'),
          ],
        ),
        content: const Text(
          'We encountered an issue processing your payment. Please check your payment details and try again.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Try Again'),
          ),
        ],
      ),
    );
  }

  void _dismissKeyboard() {
    FocusScope.of(context).unfocus();
  }

  double _calculateTotalAmount() {
    final basePrice = _propertyData['basePrice'] as double;
    final nights = _propertyData['nights'] as int;
    final roomTotal = basePrice * nights;
    
    final addonsTotal = (_addonsData['totalAddonsPrice'] ?? 0.0) as double;
    final subtotal = roomTotal + addonsTotal;
    final taxesAndFees = subtotal * 0.12;
    
    final couponDiscount = _addonsData['isCouponApplied'] == true
        ? subtotal * (((_addonsData['couponDiscount'] ?? 0.0) as double) / 100)
        : 0.0;
    
    return subtotal + taxesAndFees - couponDiscount;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(_steps[_currentStep]),
        leading: IconButton(
          onPressed: _currentStep > 0 ? _previousStep : () => Navigator.pop(context),
          icon: CustomIconWidget(
            iconName: 'arrow_back',
            color: AppTheme.lightTheme.colorScheme.onSurface,
            size: 24,
          ),
        ),
        actions: [
          if (_keyboardVisible)
            TextButton(
              onPressed: _dismissKeyboard,
              child: const Text('Done'),
            ),
        ],
      ),
      body: Column(
        children: [
          // Progress Indicator
          ProgressIndicatorWidget(
            currentStep: _currentStep,
            steps: _steps,
          ),

          // Property Summary Card
          if (_currentStep < 3) _buildPropertySummaryCard(),

          // Main Content
          Expanded(
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildGuestDetailsStep(),
                _buildAddonsStep(),
                _buildPaymentStep(),
                _buildConfirmationStep(),
              ],
            ),
          ),

          // Bottom Navigation
          if (_currentStep < 3) _buildBottomNavigation(),
        ],
      ),
    );
  }

  Widget _buildPropertySummaryCard() {
    return Container(
      margin: EdgeInsets.all(4.w),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppTheme.lightTheme.colorScheme.shadow,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: CustomImageWidget(
              imageUrl: _propertyData['image'],
              width: 20.w,
              height: 20.w,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 4.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _propertyData['name'],
                  style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 0.5.h),
                Row(
                  children: [
                    CustomIconWidget(
                      iconName: 'location_on',
                      color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                      size: 14,
                    ),
                    SizedBox(width: 1.w),
                    Expanded(
                      child: Text(
                        _propertyData['location'],
                        style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                          color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 1.h),
                Text(
                  '${_propertyData['nights']} nights • ${_propertyData['guests']} guests',
                  style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                    color: AppTheme.lightTheme.colorScheme.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGuestDetailsStep() {
    return SingleChildScrollView(
      controller: _scrollController,
      child: GuestDetailsWidget(
        onDetailsChanged: _onGuestDetailsChanged,
        initialData: _guestDetails,
      ),
    );
  }

  Widget _buildAddonsStep() {
    return SingleChildScrollView(
      controller: _scrollController,
      child: AddonsWidget(
        onAddonsChanged: _onAddonsChanged,
        initialData: _addonsData,
      ),
    );
  }

  Widget _buildPaymentStep() {
    return SingleChildScrollView(
      controller: _scrollController,
      child: Column(
        children: [
          PaymentWidget(
            onPaymentChanged: _onPaymentChanged,
            initialData: _paymentData,
            totalAmount: _calculateTotalAmount(),
          ),
          SizedBox(height: 10.h), // Extra space for bottom navigation
        ],
      ),
    );
  }

  Widget _buildConfirmationStep() {
    return SingleChildScrollView(
      child: Container(
        padding: EdgeInsets.all(4.w),
        child: Column(
          children: [
            SizedBox(height: 4.h),
            
            // Success Icon
            Container(
              width: 25.w,
              height: 25.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppTheme.successLight.withValues(alpha: 0.1),
              ),
              child: Center(
                child: CustomIconWidget(
                  iconName: 'check_circle',
                  color: AppTheme.successLight,
                  size: 15.w,
                ),
              ),
            ),
            
            SizedBox(height: 3.h),
            
            Text(
              'Booking Confirmed!',
              style: AppTheme.lightTheme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppTheme.successLight,
              ),
              textAlign: TextAlign.center,
            ),
            
            SizedBox(height: 1.h),
            
            Text(
              'Your reservation has been successfully confirmed. You will receive a confirmation email shortly.',
              style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            
            SizedBox(height: 4.h),
            
            // Booking Details Card
            Container(
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.colorScheme.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppTheme.successLight.withValues(alpha: 0.3),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Booking Details',
                    style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  
                  _buildConfirmationRow('Booking ID', '#RB${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}'),
                  _buildConfirmationRow('Property', _propertyData['name']),
                  _buildConfirmationRow('Guest Name', '${_guestDetails['firstName'] ?? ''} ${_guestDetails['lastName'] ?? ''}'),
                  _buildConfirmationRow('Check-in', '${_propertyData['checkIn']?.day}/${_propertyData['checkIn']?.month}/${_propertyData['checkIn']?.year}'),
                  _buildConfirmationRow('Check-out', '${_propertyData['checkOut']?.day}/${_propertyData['checkOut']?.month}/${_propertyData['checkOut']?.year}'),
                  _buildConfirmationRow('Total Amount', '\$${_calculateTotalAmount().toStringAsFixed(2)}'),
                ],
              ),
            ),
            
            SizedBox(height: 4.h),
            
            // Action Buttons
            Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamedAndRemoveUntil(
                        context,
                        '/trips-screen',
                        (route) => false,
                      );
                    },
                    child: const Text('View My Bookings'),
                  ),
                ),
                SizedBox(height: 2.h),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pushNamedAndRemoveUntil(
                        context,
                        '/home-search-screen',
                        (route) => false,
                      );
                    },
                    child: const Text('Book Another Stay'),
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 4.h),
          ],
        ),
      ),
    );
  }

  Widget _buildConfirmationRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 1.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 30.w,
            child: Text(
              label,
              style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigation() {
    final totalAmount = _calculateTotalAmount();
    
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: AppTheme.lightTheme.colorScheme.shadow,
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Price Breakdown
            PriceBreakdownWidget(
              bookingData: {
                'basePrice': _propertyData['basePrice'],
                'nights': _propertyData['nights'],
                'selectedAddons': _addonsData['selectedAddons'] ?? [],
                'isCouponApplied': _addonsData['isCouponApplied'] ?? false,
                'couponDiscount': _addonsData['couponDiscount'] ?? 0.0,
              },
              isExpanded: _isPriceBreakdownExpanded,
              onExpandChanged: _onPriceBreakdownExpandChanged,
            ),
            
            SizedBox(height: 2.h),
            
            // Action Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isProcessingPayment
                    ? null
                    : (_currentStep == 2 ? _processPayment : (_canProceedToNextStep() ? _nextStep : null)),
                child: _isProcessingPayment
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          ),
                          SizedBox(width: 3.w),
                          const Text('Processing Payment...'),
                        ],
                      )
                    : Text(
                        _currentStep == 2 
                            ? 'Pay \$${totalAmount.toStringAsFixed(2)}'
                            : 'Continue',
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }
}