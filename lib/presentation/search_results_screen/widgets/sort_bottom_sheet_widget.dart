import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class SortBottomSheetWidget extends StatefulWidget {
  final String currentSortOption;
  final Function(String) onSortSelected;

  const SortBottomSheetWidget({
    Key? key,
    required this.currentSortOption,
    required this.onSortSelected,
  }) : super(key: key);

  @override
  State<SortBottomSheetWidget> createState() => _SortBottomSheetWidgetState();
}

class _SortBottomSheetWidgetState extends State<SortBottomSheetWidget> {
  late String _selectedSort;

  final List<Map<String, dynamic>> _sortOptions = [
    {
      'value': 'recommended',
      'title': 'Recommended',
      'subtitle': 'Our top picks for you',
      'icon': 'thumb_up',
    },
    {
      'value': 'price_low',
      'title': 'Price: Low to High',
      'subtitle': 'Cheapest options first',
      'icon': 'trending_up',
    },
    {
      'value': 'price_high',
      'title': 'Price: High to Low',
      'subtitle': 'Most expensive first',
      'icon': 'trending_down',
    },
    {
      'value': 'rating',
      'title': 'Guest Rating',
      'subtitle': 'Highest rated first',
      'icon': 'star',
    },
    {
      'value': 'distance',
      'title': 'Distance',
      'subtitle': 'Closest to city center',
      'icon': 'location_on',
    },
    {
      'value': 'popularity',
      'title': 'Popularity',
      'subtitle': 'Most booked properties',
      'icon': 'trending_up',
    },
  ];

  @override
  void initState() {
    super.initState();
    _selectedSort = widget.currentSortOption;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildHeader(),
          _buildSortOptions(),
          _buildBottomActions(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: AppTheme.borderLight,
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: CustomIconWidget(
              iconName: 'close',
              color: AppTheme.textPrimaryLight,
              size: 6.w,
            ),
          ),
          SizedBox(width: 4.w),
          Expanded(
            child: Text(
              'Sort by',
              style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSortOptions() {
    return Column(
      children: _sortOptions.map((option) {
        final isSelected = _selectedSort == option['value'];
        return ListTile(
          leading: CustomIconWidget(
            iconName: option['icon'] as String,
            color: isSelected
                ? AppTheme.primaryLight
                : AppTheme.textSecondaryLight,
            size: 6.w,
          ),
          title: Text(
            option['title'] as String,
            style: AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              color: isSelected
                  ? AppTheme.primaryLight
                  : AppTheme.textPrimaryLight,
            ),
          ),
          subtitle: Text(
            option['subtitle'] as String,
            style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
              color: AppTheme.textSecondaryLight,
            ),
          ),
          trailing: isSelected
              ? CustomIconWidget(
                  iconName: 'check_circle',
                  color: AppTheme.primaryLight,
                  size: 6.w,
                )
              : null,
          onTap: () {
            setState(() {
              _selectedSort = option['value'] as String;
            });
          },
          contentPadding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
        );
      }).toList(),
    );
  }

  Widget _buildBottomActions() {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        border: Border(
          top: BorderSide(
            color: AppTheme.borderLight,
            width: 1,
          ),
        ),
      ),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {
            widget.onSortSelected(_selectedSort);
            Navigator.pop(context);
          },
          child: const Text('Apply Sort'),
        ),
      ),
    );
  }
}
