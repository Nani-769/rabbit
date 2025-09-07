import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class PropertyCardWidget extends StatelessWidget {
  final Map<String, dynamic> property;
  final bool isGridView;
  final VoidCallback? onTap;
  final VoidCallback? onWishlistTap;

  const PropertyCardWidget({
    Key? key,
    required this.property,
    this.isGridView = false,
    this.onTap,
    this.onWishlistTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(
          horizontal: isGridView ? 1.w : 4.w,
          vertical: 1.h,
        ),
        decoration: BoxDecoration(
          color: AppTheme.lightTheme.colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: AppTheme.shadowLight,
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: isGridView ? _buildGridCard() : _buildListCard(),
      ),
    );
  }

  Widget _buildGridCard() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildImageSection(),
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(3.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildPropertyName(maxLines: 2),
                SizedBox(height: 0.5.h),
                _buildLocationAndRating(),
                const Spacer(),
                _buildPriceSection(),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildListCard() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildImageSection(width: 25.w, height: 20.h),
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(3.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildPropertyName(maxLines: 2),
                SizedBox(height: 1.h),
                _buildLocationAndRating(),
                SizedBox(height: 1.h),
                _buildAmenities(),
                SizedBox(height: 1.h),
                _buildPriceSection(),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildImageSection({double? width, double? height}) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: CustomImageWidget(
            imageUrl: property['image'] as String,
            width: width ?? double.infinity,
            height: height ?? (isGridView ? 15.h : 20.h),
            fit: BoxFit.cover,
          ),
        ),
        Positioned(
          top: 2.w,
          right: 2.w,
          child: GestureDetector(
            onTap: onWishlistTap,
            child: Container(
              padding: EdgeInsets.all(2.w),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.9),
                shape: BoxShape.circle,
              ),
              child: CustomIconWidget(
                iconName: (property['isWishlisted'] as bool? ?? false)
                    ? 'favorite'
                    : 'favorite_border',
                color: (property['isWishlisted'] as bool? ?? false)
                    ? AppTheme.errorLight
                    : AppTheme.textSecondaryLight,
                size: 5.w,
              ),
            ),
          ),
        ),
        if (property['discount'] != null)
          Positioned(
            top: 2.w,
            left: 2.w,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.w),
              decoration: BoxDecoration(
                color: AppTheme.errorLight,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                '${property['discount']}% OFF',
                style: AppTheme.lightTheme.textTheme.labelSmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildPropertyName({int maxLines = 1}) {
    return Text(
      property['name'] as String,
      style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.w600,
      ),
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildLocationAndRating() {
    return Row(
      children: [
        Expanded(
          child: Row(
            children: [
              CustomIconWidget(
                iconName: 'location_on',
                color: AppTheme.textSecondaryLight,
                size: 4.w,
              ),
              SizedBox(width: 1.w),
              Expanded(
                child: Text(
                  property['location'] as String,
                  style: AppTheme.lightTheme.textTheme.bodySmall,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 2.w),
        Row(
          children: [
            CustomIconWidget(
              iconName: 'star',
              color: AppTheme.warningLight,
              size: 4.w,
            ),
            SizedBox(width: 1.w),
            Text(
              '${property['rating']}',
              style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAmenities() {
    final amenities = (property['amenities'] as List).take(3).toList();
    return Wrap(
      spacing: 2.w,
      children: amenities.map((amenity) {
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
          decoration: BoxDecoration(
            color: AppTheme.lightTheme.colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            amenity as String,
            style: AppTheme.lightTheme.textTheme.labelSmall?.copyWith(
              color: AppTheme.primaryLight,
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildPriceSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (property['originalPrice'] != null)
          Text(
            '\$${property['originalPrice']}',
            style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
              decoration: TextDecoration.lineThrough,
              color: AppTheme.textSecondaryLight,
            ),
          ),
        Row(
          children: [
            Text(
              '\$${property['price']}',
              style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                color: AppTheme.primaryLight,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              '/night',
              style: AppTheme.lightTheme.textTheme.bodySmall,
            ),
          ],
        ),
      ],
    );
  }
}
