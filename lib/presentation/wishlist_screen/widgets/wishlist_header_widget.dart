import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class WishlistHeaderWidget extends StatelessWidget {
  final int itemCount;
  final VoidCallback? onClearAll;
  final bool isGridView;
  final VoidCallback onToggleView;
  final String searchQuery;
  final Function(String) onSearchChanged;
  final VoidCallback onFilterTap;

  const WishlistHeaderWidget({
    Key? key,
    required this.itemCount,
    this.onClearAll,
    required this.isGridView,
    required this.onToggleView,
    required this.searchQuery,
    required this.onSearchChanged,
    required this.onFilterTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.surfaceLight,
        boxShadow: [
          BoxShadow(
            color: AppTheme.shadowLight,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title and actions row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Wishlist',
                    style:
                        AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    '$itemCount ${itemCount == 1 ? 'property' : 'properties'} saved',
                    style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                      color: AppTheme.textSecondaryLight,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  // View toggle button
                  IconButton(
                    onPressed: onToggleView,
                    icon: CustomIconWidget(
                      iconName: isGridView ? 'view_list' : 'grid_view',
                      color: AppTheme.primaryLight,
                      size: 24,
                    ),
                    tooltip: isGridView ? 'List View' : 'Grid View',
                  ),

                  // Clear all button
                  if (onClearAll != null)
                    TextButton(
                      onPressed: onClearAll,
                      child: Text(
                        'Clear All',
                        style:
                            AppTheme.lightTheme.textTheme.labelMedium?.copyWith(
                          color: AppTheme.errorLight,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),

          SizedBox(height: 2.h),

          // Search and filter row
          Row(
            children: [
              // Search field
              Expanded(
                child: Container(
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppTheme.backgroundLight,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppTheme.borderLight,
                      width: 1,
                    ),
                  ),
                  child: TextField(
                    onChanged: onSearchChanged,
                    decoration: InputDecoration(
                      hintText: 'Search saved properties...',
                      hintStyle:
                          AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                        color: AppTheme.textSecondaryLight.withAlpha(179),
                      ),
                      prefixIcon: CustomIconWidget(
                        iconName: 'search',
                        color: AppTheme.textSecondaryLight,
                        size: 20,
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      suffixIcon: searchQuery.isNotEmpty
                          ? IconButton(
                              onPressed: () => onSearchChanged(''),
                              icon: CustomIconWidget(
                                iconName: 'close',
                                color: AppTheme.textSecondaryLight,
                                size: 18,
                              ),
                            )
                          : null,
                    ),
                  ),
                ),
              ),

              SizedBox(width: 3.w),

              // Filter button
              Container(
                height: 48,
                width: 48,
                decoration: BoxDecoration(
                  color: AppTheme.primaryLight,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: IconButton(
                  onPressed: onFilterTap,
                  icon: CustomIconWidget(
                    iconName: 'tune',
                    color: Colors.white,
                    size: 20,
                  ),
                  tooltip: 'Sort & Filter',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
