import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class BottomNavigationWidget extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNavigationWidget({
    Key? key,
    required this.currentIndex,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<BottomNavItem> items = [
      BottomNavItem(
        iconName: 'search',
        label: 'Search',
        route: '/home-search-screen',
      ),
      BottomNavItem(
        iconName: 'list',
        label: 'Results',
        route: '/search-results-screen',
      ),
      BottomNavItem(
        iconName: 'hotel',
        label: 'Property',
        route: '/property-details-screen',
      ),
      BottomNavItem(
        iconName: 'book',
        label: 'Booking',
        route: '/booking-flow-screen',
      ),
      BottomNavItem(
        iconName: 'luggage',
        label: 'Trips',
        route: '/trips-screen',
      ),
      BottomNavItem(
        iconName: 'person',
        label: 'Profile',
        route: '/profile-screen',
      ),
    ];

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: AppTheme.shadowLight,
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Container(
          height: 8.h,
          padding: EdgeInsets.symmetric(horizontal: 2.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: items.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              final isSelected = index == currentIndex;

              return Expanded(
                child: GestureDetector(
                  onTap: () {
                    onTap(index);
                    if (item.route != '/profile-screen') {
                      Navigator.pushNamed(context, item.route);
                    }
                  },
                  child: Container(
                    height: 6.h,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: EdgeInsets.all(isSelected ? 1.5.w : 1.w),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppTheme.lightTheme.primaryColor
                                    .withValues(alpha: 0.1)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: CustomIconWidget(
                            iconName: item.iconName,
                            color: isSelected
                                ? AppTheme.lightTheme.primaryColor
                                : AppTheme.textSecondaryLight,
                            size: isSelected ? 22 : 20,
                          ),
                        ),
                        SizedBox(height: 0.5.h),
                        Text(
                          item.label,
                          style: AppTheme.lightTheme.textTheme.labelSmall
                              ?.copyWith(
                            color: isSelected
                                ? AppTheme.lightTheme.primaryColor
                                : AppTheme.textSecondaryLight,
                            fontWeight:
                                isSelected ? FontWeight.w600 : FontWeight.w400,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}

class BottomNavItem {
  final String iconName;
  final String label;
  final String route;

  BottomNavItem({
    required this.iconName,
    required this.label,
    required this.route,
  });
}
