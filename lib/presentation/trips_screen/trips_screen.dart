import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/booking_card_widget.dart';
import './widgets/empty_state_widget.dart';
import './widgets/search_filter_widget.dart';

class TripsScreen extends StatefulWidget {
  const TripsScreen({Key? key}) : super(key: key);

  @override
  State<TripsScreen> createState() => _TripsScreenState();
}

class _TripsScreenState extends State<TripsScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  String _searchQuery = '';
  bool _isRefreshing = false;

  // Mock data for bookings
  final List<Map<String, dynamic>> _upcomingBookings = [
    {
      "id": 1,
      "propertyName": "Cozy Downtown Hostel",
      "location": "New York, NY",
      "propertyImage":
          "https://images.unsplash.com/photo-1555854877-bab0e564b8d5?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
      "checkInDate": DateTime.now().add(Duration(days: 3)),
      "checkOutDate": DateTime.now().add(Duration(days: 6)),
      "guests": 2,
      "bookingId": "RB001234",
      "status": "Confirmed",
      "totalPrice": "\$240.00",
    },
    {
      "id": 2,
      "propertyName": "Budget Inn Central",
      "location": "Los Angeles, CA",
      "propertyImage":
          "https://images.pexels.com/photos/164595/pexels-photo-164595.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
      "checkInDate": DateTime.now().add(Duration(days: 15)),
      "checkOutDate": DateTime.now().add(Duration(days: 18)),
      "guests": 1,
      "bookingId": "RB001235",
      "status": "Pending",
      "totalPrice": "\$180.00",
    },
  ];

  final List<Map<String, dynamic>> _pastBookings = [
    {
      "id": 3,
      "propertyName": "Seaside Backpackers Lodge",
      "location": "Miami, FL",
      "propertyImage":
          "https://images.pixabay.com/photo/2016/11/18/17/20/living-room-1835923_1280.jpg",
      "checkInDate": DateTime.now().subtract(Duration(days: 30)),
      "checkOutDate": DateTime.now().subtract(Duration(days: 27)),
      "guests": 3,
      "bookingId": "RB001230",
      "status": "Completed",
      "totalPrice": "\$360.00",
    },
    {
      "id": 4,
      "propertyName": "Urban Youth Hostel",
      "location": "Chicago, IL",
      "propertyImage":
          "https://images.unsplash.com/photo-1571896349842-33c89424de2d?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
      "checkInDate": DateTime.now().subtract(Duration(days: 60)),
      "checkOutDate": DateTime.now().subtract(Duration(days: 57)),
      "guests": 2,
      "bookingId": "RB001225",
      "status": "Completed",
      "totalPrice": "\$210.00",
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> _getFilteredBookings(bool isUpcoming) {
    final bookings = isUpcoming ? _upcomingBookings : _pastBookings;
    if (_searchQuery.isEmpty) return bookings;

    return bookings.where((booking) {
      final propertyName = (booking['propertyName'] as String).toLowerCase();
      final location = (booking['location'] as String).toLowerCase();
      final query = _searchQuery.toLowerCase();
      return propertyName.contains(query) || location.contains(query);
    }).toList();
  }

  Future<void> _handleRefresh() async {
    setState(() {
      _isRefreshing = true;
    });

    // Simulate API call
    await Future.delayed(Duration(seconds: 2));

    setState(() {
      _isRefreshing = false;
    });
  }

  void _showBookingDetails(Map<String, dynamic> booking) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: 80.h,
        decoration: BoxDecoration(
          color: AppTheme.surfaceLight,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.only(top: 2.h),
              width: 12.w,
              height: 0.5.h,
              decoration: BoxDecoration(
                color: AppTheme.borderLight,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(4.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Booking Details',
                      style:
                          AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 3.h),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: CustomImageWidget(
                        imageUrl: booking['propertyImage'] as String,
                        width: double.infinity,
                        height: 25.h,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      booking['propertyName'] as String,
                      style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 1.h),
                    Row(
                      children: [
                        CustomIconWidget(
                          iconName: 'location_on',
                          color: AppTheme.textSecondaryLight,
                          size: 16,
                        ),
                        SizedBox(width: 1.w),
                        Text(
                          booking['location'] as String,
                          style: AppTheme.lightTheme.textTheme.bodyMedium
                              ?.copyWith(
                            color: AppTheme.textSecondaryLight,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 3.h),
                    _buildDetailRow(
                        'Booking ID', booking['bookingId'] as String),
                    _buildDetailRow('Status', booking['status'] as String),
                    _buildDetailRow('Guests', '${booking['guests']} guests'),
                    _buildDetailRow(
                        'Total Price', booking['totalPrice'] as String),
                    SizedBox(height: 2.h),
                    Text(
                      'Need Help?',
                      style:
                          AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 1.h),
                    Text(
                      'Contact our 24/7 customer support for any assistance with your booking.',
                      style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                        color: AppTheme.textSecondaryLight,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 1.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.textSecondaryLight,
            ),
          ),
          Text(
            value,
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  void _showModifyBookingDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Modify Booking',
          style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Text(
          'What would you like to modify?',
          style: AppTheme.lightTheme.textTheme.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Modification request submitted')),
              );
            },
            child: Text('Change Dates'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Guest modification request submitted')),
              );
            },
            child: Text('Change Guests'),
          ),
        ],
      ),
    );
  }

  void _showCancellationDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Cancel Booking',
          style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Are you sure you want to cancel this booking?',
              style: AppTheme.lightTheme.textTheme.bodyMedium,
            ),
            SizedBox(height: 2.h),
            Container(
              padding: EdgeInsets.all(3.w),
              decoration: BoxDecoration(
                color: AppTheme.warningLight.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Refund Calculation:',
                    style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 1.h),
                  Text(
                    'Original Amount: \$240.00\nCancellation Fee: \$24.00\nRefund Amount: \$216.00',
                    style: AppTheme.lightTheme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Keep Booking'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                      'Booking cancelled. Refund will be processed in 3-5 business days.'),
                  backgroundColor: AppTheme.successLight,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.errorLight,
            ),
            child: Text('Cancel Booking'),
          ),
        ],
      ),
    );
  }

  void _downloadInvoice() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Invoice downloaded successfully'),
        backgroundColor: AppTheme.successLight,
      ),
    );
  }

  void _contactProperty() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: EdgeInsets.all(4.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Contact Property',
              style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 3.h),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'phone',
                color: AppTheme.primaryLight,
                size: 24,
              ),
              title: Text('Call Property'),
              subtitle: Text('+1 (555) 123-4567'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Calling property...')),
                );
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'email',
                color: AppTheme.primaryLight,
                size: 24,
              ),
              title: Text('Email Property'),
              subtitle: Text('info@cozydowntownhostel.com'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Opening email app...')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _getDirections() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Opening directions in maps app...'),
        backgroundColor: AppTheme.primaryLight,
      ),
    );
  }

  void _showRateReviewDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: 70.h,
        decoration: BoxDecoration(
          color: AppTheme.surfaceLight,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.only(top: 2.h),
              width: 12.w,
              height: 0.5.h,
              decoration: BoxDecoration(
                color: AppTheme.borderLight,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(4.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Rate & Review',
                      style:
                          AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 3.h),
                    Text(
                      'How was your stay?',
                      style:
                          AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        5,
                        (index) => Padding(
                          padding: EdgeInsets.symmetric(horizontal: 1.w),
                          child: CustomIconWidget(
                            iconName: 'star',
                            color: AppTheme.warningLight,
                            size: 32,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 3.h),
                    Text(
                      'Write a review',
                      style:
                          AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 1.h),
                    TextField(
                      maxLines: 4,
                      decoration: InputDecoration(
                        hintText:
                            'Share your experience with other travelers...',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    SizedBox(height: 3.h),
                    Text(
                      'Add Photos (Optional)',
                      style:
                          AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 1.h),
                    GestureDetector(
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Photo picker opened')),
                        );
                      },
                      child: Container(
                        width: double.infinity,
                        height: 15.h,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: AppTheme.borderLight,
                            style: BorderStyle.solid,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomIconWidget(
                              iconName: 'add_a_photo',
                              color: AppTheme.textSecondaryLight,
                              size: 32,
                            ),
                            SizedBox(height: 1.h),
                            Text(
                              'Tap to add photos',
                              style: AppTheme.lightTheme.textTheme.bodyMedium
                                  ?.copyWith(
                                color: AppTheme.textSecondaryLight,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 4.h),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Review submitted successfully!'),
                              backgroundColor: AppTheme.successLight,
                            ),
                          );
                        },
                        child: Text('Submit Review'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      appBar: AppBar(
        title: Text(
          'My Trips',
          style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: AppTheme.surfaceLight,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(text: 'Upcoming'),
            Tab(text: 'Past'),
          ],
          labelStyle: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
          unselectedLabelStyle:
              AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 4,
        selectedItemColor: AppTheme.primaryLight,
        unselectedItemColor: AppTheme.textSecondaryLight,
        backgroundColor: AppTheme.surfaceLight,
        elevation: 8,
        items: [
          BottomNavigationBarItem(
            icon: CustomIconWidget(
              iconName: 'search',
              color: AppTheme.textSecondaryLight,
              size: 24,
            ),
            activeIcon: CustomIconWidget(
              iconName: 'search',
              color: AppTheme.primaryLight,
              size: 24,
            ),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: CustomIconWidget(
              iconName: 'explore',
              color: AppTheme.textSecondaryLight,
              size: 24,
            ),
            activeIcon: CustomIconWidget(
              iconName: 'explore',
              color: AppTheme.primaryLight,
              size: 24,
            ),
            label: 'Explore',
          ),
          BottomNavigationBarItem(
            icon: CustomIconWidget(
              iconName: 'favorite_border',
              color: AppTheme.textSecondaryLight,
              size: 24,
            ),
            activeIcon: CustomIconWidget(
              iconName: 'favorite',
              color: AppTheme.primaryLight,
              size: 24,
            ),
            label: 'Wishlist',
          ),
          BottomNavigationBarItem(
            icon: CustomIconWidget(
              iconName: 'book_online',
              color: AppTheme.textSecondaryLight,
              size: 24,
            ),
            activeIcon: CustomIconWidget(
              iconName: 'book_online',
              color: AppTheme.primaryLight,
              size: 24,
            ),
            label: 'Bookings',
          ),
          BottomNavigationBarItem(
            icon: CustomIconWidget(
              iconName: 'luggage',
              color: AppTheme.primaryLight,
              size: 24,
            ),
            activeIcon: CustomIconWidget(
              iconName: 'luggage',
              color: AppTheme.primaryLight,
              size: 24,
            ),
            label: 'Trips',
          ),
          BottomNavigationBarItem(
            icon: CustomIconWidget(
              iconName: 'person_outline',
              color: AppTheme.textSecondaryLight,
              size: 24,
            ),
            activeIcon: CustomIconWidget(
              iconName: 'person',
              color: AppTheme.primaryLight,
              size: 24,
            ),
            label: 'Profile',
          ),
        ],
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pushNamed(context, '/home-search-screen');
              break;
            case 1:
              Navigator.pushNamed(context, '/search-results-screen');
              break;
            case 2:
              // Wishlist functionality
              break;
            case 3:
              Navigator.pushNamed(context, '/booking-flow-screen');
              break;
            case 4:
              // Current screen - Trips
              break;
            case 5:
              Navigator.pushNamed(context, '/profile-screen');
              break;
          }
        },
      ),
      body: Column(
        children: [
          SearchFilterWidget(
            onSearchChanged: (query) {
              setState(() {
                _searchQuery = query;
              });
            },
            onFilterTap: () {
              showModalBottomSheet(
                context: context,
                builder: (context) => Container(
                  padding: EdgeInsets.all(4.w),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Filter Options',
                        style:
                            AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 3.h),
                      ListTile(
                        leading: CustomIconWidget(
                          iconName: 'date_range',
                          color: AppTheme.primaryLight,
                          size: 24,
                        ),
                        title: Text('Filter by Date Range'),
                        onTap: () {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Date filter applied')),
                          );
                        },
                      ),
                      ListTile(
                        leading: CustomIconWidget(
                          iconName: 'location_on',
                          color: AppTheme.primaryLight,
                          size: 24,
                        ),
                        title: Text('Filter by Destination'),
                        onTap: () {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Location filter applied')),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // Upcoming Trips Tab
                RefreshIndicator(
                  onRefresh: _handleRefresh,
                  child: _getFilteredBookings(true).isEmpty
                      ? SingleChildScrollView(
                          physics: AlwaysScrollableScrollPhysics(),
                          child: Container(
                            height: 60.h,
                            child: EmptyStateWidget(
                              isUpcoming: true,
                              onStartPlanning: () {
                                Navigator.pushNamed(
                                    context, '/home-search-screen');
                              },
                            ),
                          ),
                        )
                      : ListView.builder(
                          physics: AlwaysScrollableScrollPhysics(),
                          itemCount: _getFilteredBookings(true).length,
                          itemBuilder: (context, index) {
                            final booking = _getFilteredBookings(true)[index];
                            return BookingCardWidget(
                              booking: booking,
                              isUpcoming: true,
                              onTap: () => _showBookingDetails(booking),
                              onViewDetails: () => _showBookingDetails(booking),
                              onModifyBooking: _showModifyBookingDialog,
                              onCancelReservation: _showCancellationDialog,
                              onDownloadInvoice: _downloadInvoice,
                              onContactProperty: _contactProperty,
                              onGetDirections: _getDirections,
                            );
                          },
                        ),
                ),
                // Past Trips Tab
                RefreshIndicator(
                  onRefresh: _handleRefresh,
                  child: _getFilteredBookings(false).isEmpty
                      ? SingleChildScrollView(
                          physics: AlwaysScrollableScrollPhysics(),
                          child: Container(
                            height: 60.h,
                            child: EmptyStateWidget(
                              isUpcoming: false,
                            ),
                          ),
                        )
                      : ListView.builder(
                          physics: AlwaysScrollableScrollPhysics(),
                          itemCount: _getFilteredBookings(false).length,
                          itemBuilder: (context, index) {
                            final booking = _getFilteredBookings(false)[index];
                            return BookingCardWidget(
                              booking: booking,
                              isUpcoming: false,
                              onTap: () => _showBookingDetails(booking),
                              onRateReview: _showRateReviewDialog,
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
