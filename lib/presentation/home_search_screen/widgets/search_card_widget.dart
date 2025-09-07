import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../core/app_export.dart';

class SearchCardWidget extends StatefulWidget {
  final Function(String location, DateTime checkIn, DateTime checkOut,
      int adults, int children, int rooms) onSearch;

  const SearchCardWidget({
    Key? key,
    required this.onSearch,
  }) : super(key: key);

  @override
  State<SearchCardWidget> createState() => _SearchCardWidgetState();
}

class _SearchCardWidgetState extends State<SearchCardWidget> {
  final TextEditingController _locationController = TextEditingController();
  DateTime _checkInDate = DateTime.now().add(Duration(days: 1));
  DateTime _checkOutDate = DateTime.now().add(Duration(days: 2));
  int _adults = 2;
  int _children = 0;
  int _rooms = 1;
  bool _showLocationSuggestions = false;
  bool _isLoading = false;

  final List<String> _popularLocations = [
    'New York, NY',
    'Los Angeles, CA',
    'Chicago, IL',
    'Miami, FL',
    'San Francisco, CA',
    'Las Vegas, NV',
    'Seattle, WA',
    'Boston, MA',
  ];

  final List<String> _recentSearches = [
    'San Diego, CA',
    'Austin, TX',
    'Denver, CO',
  ];

  void _showDatePicker() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildDatePickerBottomSheet(),
    );
  }

  void _showGuestPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildGuestPickerBottomSheet(),
    );
  }

  Widget _buildDatePickerBottomSheet() {
    return Container(
      height: 70.h,
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 12.w,
            height: 0.5.h,
            margin: EdgeInsets.symmetric(vertical: 2.h),
            decoration: BoxDecoration(
              color: AppTheme.lightTheme.colorScheme.outline,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Select Dates',
                  style: AppTheme.lightTheme.textTheme.titleLarge,
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: CustomIconWidget(
                    iconName: 'close',
                    size: 24,
                    color: AppTheme.lightTheme.colorScheme.onSurface,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: TableCalendar<DateTime>(
              firstDay: DateTime.now(),
              lastDay: DateTime.now().add(Duration(days: 365)),
              focusedDay: _checkInDate,
              rangeStartDay: _checkInDate,
              rangeEndDay: _checkOutDate,
              rangeSelectionMode: RangeSelectionMode.enforced,
              calendarFormat: CalendarFormat.month,
              startingDayOfWeek: StartingDayOfWeek.monday,
              calendarStyle: CalendarStyle(
                outsideDaysVisible: false,
                rangeHighlightColor: AppTheme.lightTheme.colorScheme.primary
                    .withValues(alpha: 0.2),
                rangeStartDecoration: BoxDecoration(
                  color: AppTheme.lightTheme.colorScheme.primary,
                  shape: BoxShape.circle,
                ),
                rangeEndDecoration: BoxDecoration(
                  color: AppTheme.lightTheme.colorScheme.primary,
                  shape: BoxShape.circle,
                ),
                todayDecoration: BoxDecoration(
                  color: AppTheme.lightTheme.colorScheme.secondary
                      .withValues(alpha: 0.5),
                  shape: BoxShape.circle,
                ),
              ),
              headerStyle: HeaderStyle(
                formatButtonVisible: false,
                titleCentered: true,
                titleTextStyle: AppTheme.lightTheme.textTheme.titleMedium!,
              ),
              onRangeSelected: (start, end, focusedDay) {
                if (start != null && end != null) {
                  setState(() {
                    _checkInDate = start;
                    _checkOutDate = end;
                  });
                }
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.all(4.w),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: Text('Done'),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGuestPickerBottomSheet() {
    return StatefulBuilder(
      builder: (context, setModalState) {
        return Container(
          height: 50.h,
          decoration: BoxDecoration(
            color: AppTheme.lightTheme.colorScheme.surface,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: Column(
            children: [
              Container(
                width: 12.w,
                height: 0.5.h,
                margin: EdgeInsets.symmetric(vertical: 2.h),
                decoration: BoxDecoration(
                  color: AppTheme.lightTheme.colorScheme.outline,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Guests & Rooms',
                      style: AppTheme.lightTheme.textTheme.titleLarge,
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: CustomIconWidget(
                        iconName: 'close',
                        size: 24,
                        color: AppTheme.lightTheme.colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w),
                  child: Column(
                    children: [
                      _buildGuestCounter('Adults', _adults, (value) {
                        setModalState(() {
                          setState(() {
                            _adults = value;
                          });
                        });
                      }),
                      SizedBox(height: 3.h),
                      _buildGuestCounter('Children', _children, (value) {
                        setModalState(() {
                          setState(() {
                            _children = value;
                          });
                        });
                      }),
                      SizedBox(height: 3.h),
                      _buildGuestCounter('Rooms', _rooms, (value) {
                        setModalState(() {
                          setState(() {
                            _rooms = value;
                          });
                        });
                      }),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(4.w),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text('Done'),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildGuestCounter(String label, int value, Function(int) onChanged) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTheme.lightTheme.textTheme.titleMedium,
        ),
        Row(
          children: [
            IconButton(
              onPressed: value > (label == 'Adults' ? 1 : 0)
                  ? () => onChanged(value - 1)
                  : null,
              icon: Container(
                width: 8.w,
                height: 8.w,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: value > (label == 'Adults' ? 1 : 0)
                        ? AppTheme.lightTheme.colorScheme.primary
                        : AppTheme.lightTheme.colorScheme.outline,
                  ),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: CustomIconWidget(
                  iconName: 'remove',
                  size: 16,
                  color: value > (label == 'Adults' ? 1 : 0)
                      ? AppTheme.lightTheme.colorScheme.primary
                      : AppTheme.lightTheme.colorScheme.outline,
                ),
              ),
            ),
            SizedBox(width: 4.w),
            Text(
              value.toString(),
              style: AppTheme.lightTheme.textTheme.titleMedium,
            ),
            SizedBox(width: 4.w),
            IconButton(
              onPressed: value < 10 ? () => onChanged(value + 1) : null,
              icon: Container(
                width: 8.w,
                height: 8.w,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: value < 10
                        ? AppTheme.lightTheme.colorScheme.primary
                        : AppTheme.lightTheme.colorScheme.outline,
                  ),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: CustomIconWidget(
                  iconName: 'add',
                  size: 16,
                  color: value < 10
                      ? AppTheme.lightTheme.colorScheme.primary
                      : AppTheme.lightTheme.colorScheme.outline,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  void _handleSearch() async {
    if (_locationController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please enter a location')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    // Simulate search delay
    await Future.delayed(Duration(milliseconds: 800));

    widget.onSearch(
      _locationController.text,
      _checkInDate,
      _checkOutDate,
      _adults,
      _children,
      _rooms,
    );

    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(4.w),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppTheme.lightTheme.colorScheme.shadow,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Location Field
          Text(
            'Where are you going?',
            style: AppTheme.lightTheme.textTheme.labelMedium?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
            ),
          ),
          SizedBox(height: 1.h),
          TextField(
            controller: _locationController,
            decoration: InputDecoration(
              hintText: 'Search destinations',
              prefixIcon: Padding(
                padding: EdgeInsets.all(3.w),
                child: CustomIconWidget(
                  iconName: 'location_on',
                  size: 20,
                  color: AppTheme.lightTheme.colorScheme.primary,
                ),
              ),
              suffixIcon: GestureDetector(
                onTap: () {
                  _locationController.text = 'Current Location';
                  setState(() {
                    _showLocationSuggestions = false;
                  });
                },
                child: Padding(
                  padding: EdgeInsets.all(3.w),
                  child: CustomIconWidget(
                    iconName: 'my_location',
                    size: 20,
                    color: AppTheme.lightTheme.colorScheme.secondary,
                  ),
                ),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: AppTheme.lightTheme.colorScheme.surface,
            ),
            onChanged: (value) {
              setState(() {
                _showLocationSuggestions = value.isNotEmpty;
              });
            },
            onTap: () {
              setState(() {
                _showLocationSuggestions = true;
              });
            },
          ),

          // Location Suggestions
          if (_showLocationSuggestions) ...[
            SizedBox(height: 2.h),
            Container(
              constraints: BoxConstraints(maxHeight: 30.h),
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.colorScheme.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppTheme.lightTheme.colorScheme.outline
                      .withValues(alpha: 0.3),
                ),
              ),
              child: ListView(
                shrinkWrap: true,
                children: [
                  if (_recentSearches.isNotEmpty) ...[
                    Padding(
                      padding: EdgeInsets.all(3.w),
                      child: Text(
                        'Recent Searches',
                        style:
                            AppTheme.lightTheme.textTheme.labelSmall?.copyWith(
                          color:
                              AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                    ..._recentSearches.map((location) => ListTile(
                          leading: CustomIconWidget(
                            iconName: 'history',
                            size: 20,
                            color: AppTheme
                                .lightTheme.colorScheme.onSurfaceVariant,
                          ),
                          title: Text(location),
                          onTap: () {
                            _locationController.text = location;
                            setState(() {
                              _showLocationSuggestions = false;
                            });
                          },
                        )),
                    Divider(),
                  ],
                  Padding(
                    padding: EdgeInsets.all(3.w),
                    child: Text(
                      'Popular Destinations',
                      style: AppTheme.lightTheme.textTheme.labelSmall?.copyWith(
                        color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                  ..._popularLocations.map((location) => ListTile(
                        leading: CustomIconWidget(
                          iconName: 'location_city',
                          size: 20,
                          color:
                              AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                        ),
                        title: Text(location),
                        onTap: () {
                          _locationController.text = location;
                          setState(() {
                            _showLocationSuggestions = false;
                          });
                        },
                      )),
                ],
              ),
            ),
          ],

          SizedBox(height: 3.h),

          // Date Selection
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: _showDatePicker,
                  child: Container(
                    padding: EdgeInsets.all(3.w),
                    decoration: BoxDecoration(
                      color: AppTheme.lightTheme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppTheme.lightTheme.colorScheme.outline
                            .withValues(alpha: 0.3),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Check-in',
                          style: AppTheme.lightTheme.textTheme.labelSmall
                              ?.copyWith(
                            color: AppTheme
                                .lightTheme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                        SizedBox(height: 0.5.h),
                        Text(
                          '${_checkInDate.day}/${_checkInDate.month}/${_checkInDate.year}',
                          style: AppTheme.lightTheme.textTheme.titleSmall,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(width: 2.w),
              Expanded(
                child: GestureDetector(
                  onTap: _showDatePicker,
                  child: Container(
                    padding: EdgeInsets.all(3.w),
                    decoration: BoxDecoration(
                      color: AppTheme.lightTheme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppTheme.lightTheme.colorScheme.outline
                            .withValues(alpha: 0.3),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Check-out',
                          style: AppTheme.lightTheme.textTheme.labelSmall
                              ?.copyWith(
                            color: AppTheme
                                .lightTheme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                        SizedBox(height: 0.5.h),
                        Text(
                          '${_checkOutDate.day}/${_checkOutDate.month}/${_checkOutDate.year}',
                          style: AppTheme.lightTheme.textTheme.titleSmall,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 2.h),

          // Guest Selection
          GestureDetector(
            onTap: _showGuestPicker,
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(3.w),
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.colorScheme.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppTheme.lightTheme.colorScheme.outline
                      .withValues(alpha: 0.3),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Guests & Rooms',
                        style:
                            AppTheme.lightTheme.textTheme.labelSmall?.copyWith(
                          color:
                              AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      SizedBox(height: 0.5.h),
                      Text(
                        '$_adults Adults, $_children Children, $_rooms Room${_rooms > 1 ? 's' : ''}',
                        style: AppTheme.lightTheme.textTheme.titleSmall,
                      ),
                    ],
                  ),
                  CustomIconWidget(
                    iconName: 'keyboard_arrow_down',
                    size: 20,
                    color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: 4.h),

          // Search Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _isLoading ? null : _handleSearch,
              child: _isLoading
                  ? SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  : Text('Search Hotels'),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _locationController.dispose();
    super.dispose();
  }
}
