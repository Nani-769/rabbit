import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class AddonsWidget extends StatefulWidget {
  final Function(Map<String, dynamic>) onAddonsChanged;
  final Map<String, dynamic> initialData;

  const AddonsWidget({
    Key? key,
    required this.onAddonsChanged,
    required this.initialData,
  }) : super(key: key);

  @override
  State<AddonsWidget> createState() => _AddonsWidgetState();
}

class _AddonsWidgetState extends State<AddonsWidget> {
  final TextEditingController _couponController = TextEditingController();

  List<Map<String, dynamic>> _selectedAddons = [];
  String _couponCode = '';
  bool _isCouponApplied = false;
  String _couponMessage = '';
  bool _isApplyingCoupon = false;
  double _couponDiscount = 0.0;

  final List<Map<String, dynamic>> _availableAddons = [
    {
      'id': 'breakfast',
      'title': 'Complimentary Breakfast',
      'description': 'Start your day with a delicious continental breakfast',
      'price': 15.0,
      'icon': 'restaurant',
      'popular': true,
    },
    {
      'id': 'wifi',
      'title': 'High-Speed WiFi',
      'description': 'Premium internet access throughout your stay',
      'price': 5.0,
      'icon': 'wifi',
      'popular': false,
    },
    {
      'id': 'parking',
      'title': 'Parking Space',
      'description': 'Secure parking spot for your vehicle',
      'price': 10.0,
      'icon': 'local_parking',
      'popular': true,
    },
    {
      'id': 'late_checkout',
      'title': 'Late Check-out',
      'description': 'Extend your stay until 2 PM (subject to availability)',
      'price': 20.0,
      'icon': 'schedule',
      'popular': false,
    },
    {
      'id': 'airport_transfer',
      'title': 'Airport Transfer',
      'description': 'Convenient pickup and drop-off service',
      'price': 35.0,
      'icon': 'flight',
      'popular': true,
    },
    {
      'id': 'spa_access',
      'title': 'Spa & Wellness Access',
      'description': 'Access to spa facilities and wellness center',
      'price': 25.0,
      'icon': 'spa',
      'popular': false,
    },
  ];

  @override
  void initState() {
    super.initState();
    _selectedAddons = List<Map<String, dynamic>>.from(
        widget.initialData['selectedAddons'] ?? []);
    _couponCode = widget.initialData['couponCode'] ?? '';
    _isCouponApplied = widget.initialData['isCouponApplied'] ?? false;
    _couponDiscount = widget.initialData['couponDiscount'] ?? 0.0;
    _couponController.text = _couponCode;
    _updateParent();
  }

  void _updateParent() {
    final data = {
      'selectedAddons': _selectedAddons,
      'couponCode': _couponCode,
      'isCouponApplied': _isCouponApplied,
      'couponDiscount': _couponDiscount,
      'totalAddonsPrice': _calculateTotalAddonsPrice(),
    };
    widget.onAddonsChanged(data);
  }

  double _calculateTotalAddonsPrice() {
    return _selectedAddons.fold(
        0.0, (sum, addon) => sum + (addon['price'] as double));
  }

  void _toggleAddon(Map<String, dynamic> addon) {
    setState(() {
      final existingIndex =
          _selectedAddons.indexWhere((item) => item['id'] == addon['id']);

      if (existingIndex >= 0) {
        _selectedAddons.removeAt(existingIndex);
      } else {
        _selectedAddons.add(addon);
      }
    });
    _updateParent();
  }

  bool _isAddonSelected(String addonId) {
    return _selectedAddons.any((addon) => addon['id'] == addonId);
  }

  Future<void> _applyCoupon() async {
    if (_couponController.text.trim().isEmpty) return;

    setState(() {
      _isApplyingCoupon = true;
      _couponMessage = '';
    });

    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));

    final couponCode = _couponController.text.trim().toUpperCase();

    // Mock coupon validation
    final validCoupons = {
      'SAVE10': {'discount': 10.0, 'type': 'percentage'},
      'WELCOME20': {'discount': 20.0, 'type': 'percentage'},
      'FLAT15': {'discount': 15.0, 'type': 'fixed'},
      'NEWUSER': {'discount': 25.0, 'type': 'percentage'},
    };

    setState(() {
      _isApplyingCoupon = false;

      if (validCoupons.containsKey(couponCode)) {
        final coupon = validCoupons[couponCode]!;
        _isCouponApplied = true;
        _couponCode = couponCode;
        _couponDiscount = coupon['discount'] as double;
        _couponMessage = coupon['type'] == 'percentage'
            ? 'Coupon applied! ${_couponDiscount.toInt()}% discount'
            : 'Coupon applied! \$${_couponDiscount.toStringAsFixed(0)} discount';
      } else {
        _isCouponApplied = false;
        _couponDiscount = 0.0;
        _couponMessage = 'Invalid coupon code. Please try again.';
      }
    });

    _updateParent();
  }

  void _removeCoupon() {
    setState(() {
      _isCouponApplied = false;
      _couponCode = '';
      _couponDiscount = 0.0;
      _couponMessage = '';
      _couponController.clear();
    });
    _updateParent();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Add-ons & Extras',
            style: AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            'Enhance your stay with these optional services',
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
            ),
          ),
          SizedBox(height: 3.h),

          // Add-ons List
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _availableAddons.length,
            separatorBuilder: (context, index) => SizedBox(height: 2.h),
            itemBuilder: (context, index) {
              final addon = _availableAddons[index];
              final isSelected = _isAddonSelected(addon['id']);

              return GestureDetector(
                onTap: () => _toggleAddon(addon),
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
                          iconName: addon['icon'],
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
                                    addon['title'],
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
                                if (addon['popular'] == true)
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
                              addon['description'],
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
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '\$${addon['price'].toStringAsFixed(0)}',
                            style: AppTheme.lightTheme.textTheme.titleMedium
                                ?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: isSelected
                                  ? AppTheme.lightTheme.colorScheme.primary
                                  : null,
                            ),
                          ),
                          Text(
                            'per night',
                            style: AppTheme.lightTheme.textTheme.bodySmall
                                ?.copyWith(
                              color: AppTheme
                                  .lightTheme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(width: 2.w),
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

          // Coupon Code Section
          Text(
            'Coupon Code',
            style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 1.h),

          if (!_isCouponApplied) ...[
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _couponController,
                    textCapitalization: TextCapitalization.characters,
                    decoration: const InputDecoration(
                      hintText: 'Enter coupon code',
                      prefixIcon: Icon(Icons.local_offer_outlined),
                    ),
                  ),
                ),
                SizedBox(width: 3.w),
                ElevatedButton(
                  onPressed: _isApplyingCoupon ? null : _applyCoupon,
                  child: _isApplyingCoupon
                      ? SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor:
                                AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        )
                      : Text('Apply'),
                ),
              ],
            ),
          ] else ...[
            Container(
              padding: EdgeInsets.all(3.w),
              decoration: BoxDecoration(
                color: AppTheme.successLight.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppTheme.successLight.withValues(alpha: 0.3),
                ),
              ),
              child: Row(
                children: [
                  CustomIconWidget(
                    iconName: 'check_circle',
                    color: AppTheme.successLight,
                    size: 20,
                  ),
                  SizedBox(width: 3.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Coupon Applied: $_couponCode',
                          style: AppTheme.lightTheme.textTheme.titleSmall
                              ?.copyWith(
                            color: AppTheme.successLight,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          _couponMessage,
                          style:
                              AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                            color: AppTheme.successLight,
                          ),
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: _removeCoupon,
                    child: Text(
                      'Remove',
                      style: TextStyle(color: AppTheme.successLight),
                    ),
                  ),
                ],
              ),
            ),
          ],

          if (_couponMessage.isNotEmpty && !_isCouponApplied) ...[
            SizedBox(height: 1.h),
            Text(
              _couponMessage,
              style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                color: AppTheme.lightTheme.colorScheme.error,
              ),
            ),
          ],

          SizedBox(height: 3.h),

          // Available Coupons Hint
          Container(
            padding: EdgeInsets.all(3.w),
            decoration: BoxDecoration(
              color: AppTheme.lightTheme.colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CustomIconWidget(
                      iconName: 'lightbulb_outline',
                      color: AppTheme.lightTheme.colorScheme.primary,
                      size: 16,
                    ),
                    SizedBox(width: 2.w),
                    Text(
                      'Available Coupons',
                      style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 1.h),
                Text(
                  'Try: SAVE10, WELCOME20, FLAT15, NEWUSER',
                  style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                    color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _couponController.dispose();
    super.dispose();
  }
}
