import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class BookingCardWidget extends StatelessWidget {
  final Map<String, dynamic> booking;
  final bool isUpcoming;
  final VoidCallback? onTap;
  final VoidCallback? onViewDetails;
  final VoidCallback? onModifyBooking;
  final VoidCallback? onCancelReservation;
  final VoidCallback? onDownloadInvoice;
  final VoidCallback? onContactProperty;
  final VoidCallback? onGetDirections;
  final VoidCallback? onRateReview;

  const BookingCardWidget({
    Key? key,
    required this.booking,
    required this.isUpcoming,
    this.onTap,
    this.onViewDetails,
    this.onModifyBooking,
    this.onCancelReservation,
    this.onDownloadInvoice,
    this.onContactProperty,
    this.onGetDirections,
    this.onRateReview,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final checkInDate = booking['checkInDate'] as DateTime;
    final checkOutDate = booking['checkOutDate'] as DateTime;
    final daysUntilCheckIn =
        isUpcoming ? checkInDate.difference(DateTime.now()).inDays : 0;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      child: Slidable(
        key: ValueKey(booking['id']),
        startActionPane: isUpcoming
            ? ActionPane(
                motion: const ScrollMotion(),
                children: [
                  SlidableAction(
                    onPressed: (context) => onViewDetails?.call(),
                    backgroundColor: AppTheme.lightTheme.primaryColor,
                    foregroundColor: Colors.white,
                    icon: Icons.visibility,
                    label: 'Details',
                    borderRadius: BorderRadius.circular(12),
                  ),
                  SlidableAction(
                    onPressed: (context) => onModifyBooking?.call(),
                    backgroundColor: AppTheme.warningLight,
                    foregroundColor: Colors.white,
                    icon: Icons.edit,
                    label: 'Modify',
                    borderRadius: BorderRadius.circular(12),
                  ),
                  SlidableAction(
                    onPressed: (context) => onCancelReservation?.call(),
                    backgroundColor: AppTheme.errorLight,
                    foregroundColor: Colors.white,
                    icon: Icons.cancel,
                    label: 'Cancel',
                    borderRadius: BorderRadius.circular(12),
                  ),
                  SlidableAction(
                    onPressed: (context) => onDownloadInvoice?.call(),
                    backgroundColor: AppTheme.secondaryLight,
                    foregroundColor: Colors.white,
                    icon: Icons.download,
                    label: 'Invoice',
                    borderRadius: BorderRadius.circular(12),
                  ),
                ],
              )
            : null,
        endActionPane: ActionPane(
          motion: const ScrollMotion(),
          children: isUpcoming
              ? [
                  SlidableAction(
                    onPressed: (context) => onContactProperty?.call(),
                    backgroundColor: AppTheme.successLight,
                    foregroundColor: Colors.white,
                    icon: Icons.phone,
                    label: 'Contact',
                    borderRadius: BorderRadius.circular(12),
                  ),
                  SlidableAction(
                    onPressed: (context) => onGetDirections?.call(),
                    backgroundColor: AppTheme.accentLight,
                    foregroundColor: Colors.white,
                    icon: Icons.directions,
                    label: 'Directions',
                    borderRadius: BorderRadius.circular(12),
                  ),
                ]
              : [
                  SlidableAction(
                    onPressed: (context) => onRateReview?.call(),
                    backgroundColor: AppTheme.warningLight,
                    foregroundColor: Colors.white,
                    icon: Icons.star,
                    label: 'Rate & Review',
                    borderRadius: BorderRadius.circular(12),
                  ),
                ],
        ),
        child: GestureDetector(
          onTap: onTap,
          child: Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Container(
              padding: EdgeInsets.all(4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: CustomImageWidget(
                          imageUrl: booking['propertyImage'] as String,
                          width: 20.w,
                          height: 15.w,
                          fit: BoxFit.cover,
                        ),
                      ),
                      SizedBox(width: 3.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              booking['propertyName'] as String,
                              style: AppTheme.lightTheme.textTheme.titleMedium
                                  ?.copyWith(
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
                                  color: AppTheme.textSecondaryLight,
                                  size: 16,
                                ),
                                SizedBox(width: 1.w),
                                Expanded(
                                  child: Text(
                                    booking['location'] as String,
                                    style:
                                        AppTheme.lightTheme.textTheme.bodySmall,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 0.5.h),
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 2.w, vertical: 0.5.h),
                              decoration: BoxDecoration(
                                color:
                                    _getStatusColor(booking['status'] as String)
                                        .withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                booking['status'] as String,
                                style: AppTheme.lightTheme.textTheme.labelSmall
                                    ?.copyWith(
                                  color: _getStatusColor(
                                      booking['status'] as String),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 2.h),
                  Container(
                    padding: EdgeInsets.all(3.w),
                    decoration: BoxDecoration(
                      color: AppTheme.backgroundLight,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Check-in',
                                    style: AppTheme
                                        .lightTheme.textTheme.labelSmall
                                        ?.copyWith(
                                      color: AppTheme.textSecondaryLight,
                                    ),
                                  ),
                                  SizedBox(height: 0.5.h),
                                  Text(
                                    '${checkInDate.day}/${checkInDate.month}/${checkInDate.year}',
                                    style: AppTheme
                                        .lightTheme.textTheme.titleSmall
                                        ?.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              width: 1,
                              height: 4.h,
                              color: AppTheme.borderLight,
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    'Duration',
                                    style: AppTheme
                                        .lightTheme.textTheme.labelSmall
                                        ?.copyWith(
                                      color: AppTheme.textSecondaryLight,
                                    ),
                                  ),
                                  SizedBox(height: 0.5.h),
                                  Text(
                                    '${checkOutDate.difference(checkInDate).inDays} nights',
                                    style: AppTheme
                                        .lightTheme.textTheme.titleSmall
                                        ?.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              width: 1,
                              height: 4.h,
                              color: AppTheme.borderLight,
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    'Check-out',
                                    style: AppTheme
                                        .lightTheme.textTheme.labelSmall
                                        ?.copyWith(
                                      color: AppTheme.textSecondaryLight,
                                    ),
                                  ),
                                  SizedBox(height: 0.5.h),
                                  Text(
                                    '${checkOutDate.day}/${checkOutDate.month}/${checkOutDate.year}',
                                    style: AppTheme
                                        .lightTheme.textTheme.titleSmall
                                        ?.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 2.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                CustomIconWidget(
                                  iconName: 'people',
                                  color: AppTheme.textSecondaryLight,
                                  size: 16,
                                ),
                                SizedBox(width: 1.w),
                                Text(
                                  '${booking['guests']} guests',
                                  style:
                                      AppTheme.lightTheme.textTheme.bodySmall,
                                ),
                              ],
                            ),
                            if (isUpcoming && daysUntilCheckIn >= 0)
                              Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 2.w, vertical: 0.5.h),
                                decoration: BoxDecoration(
                                  color: daysUntilCheckIn == 0
                                      ? AppTheme.successLight
                                          .withValues(alpha: 0.1)
                                      : AppTheme.primaryLight
                                          .withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  daysUntilCheckIn == 0
                                      ? 'Today'
                                      : daysUntilCheckIn == 1
                                          ? 'Tomorrow'
                                          : 'in $daysUntilCheckIn days',
                                  style: AppTheme
                                      .lightTheme.textTheme.labelSmall
                                      ?.copyWith(
                                    color: daysUntilCheckIn == 0
                                        ? AppTheme.successLight
                                        : AppTheme.primaryLight,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 1.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Booking ID: ${booking['bookingId']}',
                        style:
                            AppTheme.lightTheme.textTheme.labelSmall?.copyWith(
                          color: AppTheme.textSecondaryLight,
                        ),
                      ),
                      Text(
                        booking['totalPrice'] as String,
                        style:
                            AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppTheme.primaryLight,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'confirmed':
        return AppTheme.successLight;
      case 'pending':
        return AppTheme.warningLight;
      case 'cancelled':
        return AppTheme.errorLight;
      case 'completed':
        return AppTheme.primaryLight;
      default:
        return AppTheme.textSecondaryLight;
    }
  }
}
