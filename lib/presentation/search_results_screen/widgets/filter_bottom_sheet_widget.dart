import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class FilterBottomSheetWidget extends StatefulWidget {
  final Map<String, dynamic> currentFilters;
  final Function(Map<String, dynamic>) onFiltersApplied;

  const FilterBottomSheetWidget({
    Key? key,
    required this.currentFilters,
    required this.onFiltersApplied,
  }) : super(key: key);

  @override
  State<FilterBottomSheetWidget> createState() =>
      _FilterBottomSheetWidgetState();
}

class _FilterBottomSheetWidgetState extends State<FilterBottomSheetWidget> {
  late Map<String, dynamic> _filters;
  late RangeValues _priceRange;

  @override
  void initState() {
    super.initState();
    _filters = Map<String, dynamic>.from(widget.currentFilters);
    _priceRange = RangeValues(
      (_filters['minPrice'] as double? ?? 0.0),
      (_filters['maxPrice'] as double? ?? 500.0),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80.h,
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildPriceRangeSection(),
                  SizedBox(height: 3.h),
                  _buildPropertyTypeSection(),
                  SizedBox(height: 3.h),
                  _buildAmenitiesSection(),
                  SizedBox(height: 3.h),
                  _buildRatingSection(),
                  SizedBox(height: 3.h),
                  _buildDistanceSection(),
                ],
              ),
            ),
          ),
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
              'Filters',
              style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          GestureDetector(
            onTap: _clearAllFilters,
            child: Text(
              'Clear All',
              style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.primaryLight,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPriceRangeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Price Range',
          style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 2.h),
        RangeSlider(
          values: _priceRange,
          min: 0,
          max: 1000,
          divisions: 20,
          labels: RangeLabels(
            '\$${_priceRange.start.round()}',
            '\$${_priceRange.end.round()}',
          ),
          onChanged: (RangeValues values) {
            setState(() {
              _priceRange = values;
              _filters['minPrice'] = values.start;
              _filters['maxPrice'] = values.end;
            });
          },
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '\$${_priceRange.start.round()}',
              style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              '\$${_priceRange.end.round()}',
              style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPropertyTypeSection() {
    final propertyTypes = [
      'Hotel',
      'Hostel',
      'Guesthouse',
      'Apartment',
      'Resort'
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Property Type',
          style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 2.h),
        Wrap(
          spacing: 2.w,
          runSpacing: 1.h,
          children: propertyTypes.map((type) {
            final isSelected =
                (_filters['propertyTypes'] as List? ?? []).contains(type);
            return GestureDetector(
              onTap: () => _togglePropertyType(type),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.5.h),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppTheme.primaryLight
                      : AppTheme.lightTheme.colorScheme.surface,
                  border: Border.all(
                    color: isSelected
                        ? AppTheme.primaryLight
                        : AppTheme.borderLight,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  type,
                  style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                    color:
                        isSelected ? Colors.white : AppTheme.textPrimaryLight,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildAmenitiesSection() {
    final amenities = [
      'WiFi',
      'Parking',
      'Pool',
      'Gym',
      'Restaurant',
      'Spa',
      'Pet Friendly',
      'AC'
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Amenities',
          style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 2.h),
        Column(
          children: amenities.map((amenity) {
            final isSelected =
                (_filters['amenities'] as List? ?? []).contains(amenity);
            return CheckboxListTile(
              title: Text(
                amenity,
                style: AppTheme.lightTheme.textTheme.bodyMedium,
              ),
              value: isSelected,
              onChanged: (bool? value) => _toggleAmenity(amenity),
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildRatingSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Minimum Rating',
          style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 2.h),
        Row(
          children: List.generate(5, (index) {
            final rating = index + 1;
            final isSelected = (_filters['minRating'] as int? ?? 0) >= rating;
            return GestureDetector(
              onTap: () => _setMinRating(rating),
              child: Container(
                margin: EdgeInsets.only(right: 2.w),
                child: CustomIconWidget(
                  iconName: isSelected ? 'star' : 'star_border',
                  color: isSelected
                      ? AppTheme.warningLight
                      : AppTheme.textSecondaryLight,
                  size: 8.w,
                ),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildDistanceSection() {
    final distances = [
      'Within 1 km',
      'Within 5 km',
      'Within 10 km',
      'Any distance'
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Distance from Center',
          style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 2.h),
        Column(
          children: distances.map((distance) {
            final isSelected = _filters['distance'] == distance;
            return RadioListTile<String>(
              title: Text(
                distance,
                style: AppTheme.lightTheme.textTheme.bodyMedium,
              ),
              value: distance,
              groupValue: _filters['distance'] as String?,
              onChanged: (String? value) {
                setState(() {
                  _filters['distance'] = value;
                });
              },
              contentPadding: EdgeInsets.zero,
            );
          }).toList(),
        ),
      ],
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
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: _clearAllFilters,
              child: const Text('Clear All'),
            ),
          ),
          SizedBox(width: 4.w),
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                widget.onFiltersApplied(_filters);
                Navigator.pop(context);
              },
              child: const Text('Apply Filters'),
            ),
          ),
        ],
      ),
    );
  }

  void _togglePropertyType(String type) {
    setState(() {
      final types = (_filters['propertyTypes'] as List? ?? []).cast<String>();
      if (types.contains(type)) {
        types.remove(type);
      } else {
        types.add(type);
      }
      _filters['propertyTypes'] = types;
    });
  }

  void _toggleAmenity(String amenity) {
    setState(() {
      final amenities = (_filters['amenities'] as List? ?? []).cast<String>();
      if (amenities.contains(amenity)) {
        amenities.remove(amenity);
      } else {
        amenities.add(amenity);
      }
      _filters['amenities'] = amenities;
    });
  }

  void _setMinRating(int rating) {
    setState(() {
      _filters['minRating'] = rating;
    });
  }

  void _clearAllFilters() {
    setState(() {
      _filters = {
        'minPrice': 0.0,
        'maxPrice': 500.0,
        'propertyTypes': <String>[],
        'amenities': <String>[],
        'minRating': 0,
        'distance': null,
      };
      _priceRange = const RangeValues(0.0, 500.0);
    });
  }
}
