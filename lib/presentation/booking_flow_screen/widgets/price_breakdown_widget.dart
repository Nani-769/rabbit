import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class PriceBreakdownWidget extends StatefulWidget {
  final Map<String, dynamic> bookingData;
  final bool isExpanded;
  final Function(bool) onExpandChanged;

  const PriceBreakdownWidget({
    Key? key,
    required this.bookingData,
    required this.isExpanded,
    required this.onExpandChanged,
  }) : super(key: key);

  @override
  State<PriceBreakdownWidget> createState() => _PriceBreakdownWidgetState();
}

class _PriceBreakdownWidgetState extends State<PriceBreakdownWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _expandAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _expandAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );

    if (widget.isExpanded) {
      _animationController.forward();
    }
  }

  @override
  void didUpdateWidget(PriceBreakdownWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isExpanded != oldWidget.isExpanded) {
      if (widget.isExpanded) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    }
  }

  double get _basePrice => (widget.bookingData['basePrice'] ?? 120.0) as double;
  int get _nights => (widget.bookingData['nights'] ?? 2) as int;
  double get _roomTotal => _basePrice * _nights;

  List<Map<String, dynamic>> get _selectedAddons =>
      (widget.bookingData['selectedAddons'] ?? [])
          as List<Map<String, dynamic>>;

  double get _addonsTotal => _selectedAddons.fold(
      0.0, (sum, addon) => sum + ((addon['price'] as double) * _nights));

  double get _subtotal => _roomTotal + _addonsTotal;
  double get _taxesAndFees => _subtotal * 0.12; // 12% taxes and fees

  bool get _isCouponApplied =>
      (widget.bookingData['isCouponApplied'] ?? false) as bool;
  double get _couponDiscount =>
      (widget.bookingData['couponDiscount'] ?? 0.0) as double;

  double get _discountAmount {
    if (!_isCouponApplied) return 0.0;
    // Assuming percentage discount for this example
    return _subtotal * (_couponDiscount / 100);
  }

  double get _finalTotal => _subtotal + _taxesAndFees - _discountAmount;

  void _toggleExpanded() {
    widget.onExpandChanged(!widget.isExpanded);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppTheme.lightTheme.colorScheme.shadow,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header with total and expand button
          GestureDetector(
            onTap: _toggleExpanded,
            child: Container(
              padding: EdgeInsets.all(4.w),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Total Amount',
                          style: AppTheme.lightTheme.textTheme.titleMedium
                              ?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 0.5.h),
                        Text(
                          '\$${_finalTotal.toStringAsFixed(2)}',
                          style: AppTheme.lightTheme.textTheme.headlineSmall
                              ?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: AppTheme.lightTheme.colorScheme.primary,
                          ),
                        ),
                        if (_isCouponApplied) ...[
                          SizedBox(height: 0.5.h),
                          Row(
                            children: [
                              CustomIconWidget(
                                iconName: 'local_offer',
                                color: AppTheme.successLight,
                                size: 14,
                              ),
                              SizedBox(width: 1.w),
                              Text(
                                'You saved \$${_discountAmount.toStringAsFixed(2)}',
                                style: AppTheme.lightTheme.textTheme.bodySmall
                                    ?.copyWith(
                                  color: AppTheme.successLight,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(2.w),
                    decoration: BoxDecoration(
                      color: AppTheme
                          .lightTheme.colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: AnimatedRotation(
                      turns: widget.isExpanded ? 0.5 : 0,
                      duration: const Duration(milliseconds: 300),
                      child: CustomIconWidget(
                        iconName: 'keyboard_arrow_down',
                        color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Expandable breakdown details
          SizeTransition(
            sizeFactor: _expandAnimation,
            child: Container(
              padding: EdgeInsets.fromLTRB(4.w, 0, 4.w, 4.w),
              child: Column(
                children: [
                  Divider(
                    color: AppTheme.lightTheme.colorScheme.outline
                        .withValues(alpha: 0.3),
                  ),
                  SizedBox(height: 2.h),

                  // Room charges
                  _buildBreakdownRow(
                    'Room charges',
                    '\$${_basePrice.toStringAsFixed(2)} × $_nights nights',
                    '\$${_roomTotal.toStringAsFixed(2)}',
                  ),

                  // Add-ons
                  if (_selectedAddons.isNotEmpty) ...[
                    SizedBox(height: 2.h),
                    ..._selectedAddons.map((addon) {
                      final addonTotal = (addon['price'] as double) * _nights;
                      return Padding(
                        padding: EdgeInsets.only(bottom: 1.h),
                        child: _buildBreakdownRow(
                          addon['title'],
                          '\$${(addon['price'] as double).toStringAsFixed(2)} × $_nights nights',
                          '\$${addonTotal.toStringAsFixed(2)}',
                        ),
                      );
                    }).toList(),
                  ],

                  SizedBox(height: 2.h),
                  _buildBreakdownRow(
                    'Subtotal',
                    '',
                    '\$${_subtotal.toStringAsFixed(2)}',
                    isSubtotal: true,
                  ),

                  SizedBox(height: 2.h),
                  _buildBreakdownRow(
                    'Taxes & fees',
                    '12% of subtotal',
                    '\$${_taxesAndFees.toStringAsFixed(2)}',
                  ),

                  // Discount
                  if (_isCouponApplied) ...[
                    SizedBox(height: 2.h),
                    _buildBreakdownRow(
                      'Coupon discount',
                      '${_couponDiscount.toInt()}% off',
                      '-\$${_discountAmount.toStringAsFixed(2)}',
                      isDiscount: true,
                    ),
                  ],

                  SizedBox(height: 2.h),
                  Divider(
                    color: AppTheme.lightTheme.colorScheme.outline
                        .withValues(alpha: 0.3),
                  ),
                  SizedBox(height: 2.h),

                  // Final total
                  _buildBreakdownRow(
                    'Total amount',
                    '',
                    '\$${_finalTotal.toStringAsFixed(2)}',
                    isTotal: true,
                  ),

                  SizedBox(height: 3.h),

                  // Payment info
                  Container(
                    padding: EdgeInsets.all(3.w),
                    decoration: BoxDecoration(
                      color: AppTheme.lightTheme.colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        CustomIconWidget(
                          iconName: 'info',
                          color: AppTheme.lightTheme.colorScheme.primary,
                          size: 16,
                        ),
                        SizedBox(width: 3.w),
                        Expanded(
                          child: Text(
                            'Free cancellation until 24 hours before check-in',
                            style: AppTheme.lightTheme.textTheme.bodySmall
                                ?.copyWith(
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
          ),
        ],
      ),
    );
  }

  Widget _buildBreakdownRow(
    String title,
    String subtitle,
    String amount, {
    bool isSubtotal = false,
    bool isTotal = false,
    bool isDiscount = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                  fontWeight: isTotal ? FontWeight.w700 : FontWeight.w500,
                  fontSize: isTotal ? 16.sp : null,
                ),
              ),
              if (subtitle.isNotEmpty) ...[
                SizedBox(height: 0.5.h),
                Text(
                  subtitle,
                  style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                    color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ],
          ),
        ),
        Text(
          amount,
          style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
            fontWeight: isTotal ? FontWeight.w700 : FontWeight.w600,
            fontSize: isTotal ? 16.sp : null,
            color: isDiscount
                ? AppTheme.successLight
                : isTotal
                    ? AppTheme.lightTheme.colorScheme.primary
                    : null,
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }
}
