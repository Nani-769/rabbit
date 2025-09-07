import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/popular_destinations_widget.dart';
import './widgets/promotional_offers_widget.dart';
import './widgets/recent_searches_widget.dart';
import './widgets/search_card_widget.dart';

class HomeSearchScreen extends StatefulWidget {
  const HomeSearchScreen({Key? key}) : super(key: key);

  @override
  State<HomeSearchScreen> createState() => _HomeSearchScreenState();
}

class _HomeSearchScreenState extends State<HomeSearchScreen>
    with TickerProviderStateMixin {
  int _currentIndex = 0;
  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey =
      GlobalKey<RefreshIndicatorState>();

  final List<Map<String, dynamic>> _bottomNavItems = [
    {
      "icon": "home",
      "label": "Home",
      "route": "/home-search-screen",
    },
    {
      "icon": "card_travel",
      "label": "Trips",
      "route": "/trips-screen",
    },
    {
      "icon": "favorite",
      "label": "Wishlist",
      "route": "/wishlist-screen",
    },
    {
      "icon": "person",
      "label": "Profile",
      "route": "/profile-screen",
    },
  ];

  Future<void> _handleRefresh() async {
    // Simulate refresh delay
    await Future.delayed(Duration(seconds: 1));

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Content refreshed!'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  void _handleSearch(String location, DateTime checkIn, DateTime checkOut,
      int adults, int children, int rooms) {
    // Navigate to search results with parameters
    Navigator.pushNamed(
      context,
      '/search-results-screen',
      arguments: {
        'location': location,
        'checkIn': checkIn,
        'checkOut': checkOut,
        'adults': adults,
        'children': children,
        'rooms': rooms,
      },
    );
  }

  void _handleDestinationTap(String destination) {
    // Pre-fill search with destination
    Navigator.pushNamed(
      context,
      '/search-results-screen',
      arguments: {
        'location': destination,
        'checkIn': DateTime.now().add(Duration(days: 1)),
        'checkOut': DateTime.now().add(Duration(days: 2)),
        'adults': 2,
        'children': 0,
        'rooms': 1,
      },
    );
  }

  void _handleRecentSearchTap(String search) {
    // Navigate with recent search parameters
    Navigator.pushNamed(
      context,
      '/search-results-screen',
      arguments: {
        'location': search,
        'checkIn': DateTime.now().add(Duration(days: 1)),
        'checkOut': DateTime.now().add(Duration(days: 2)),
        'adults': 2,
        'children': 0,
        'rooms': 1,
      },
    );
  }

  void _onBottomNavTap(int index) {
    if (index != _currentIndex) {
      setState(() {
        _currentIndex = index;
      });

      final route = _bottomNavItems[index]["route"] as String;
      if (route != "/home-search-screen") {
        Navigator.pushNamed(context, route);
      }
    }
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomImageWidget(
            imageUrl:
                "https://images.pexels.com/photos/1285625/pexels-photo-1285625.jpeg?auto=compress&cs=tinysrgb&w=800",
            width: 60.w,
            height: 30.h,
            fit: BoxFit.cover,
          ),
          SizedBox(height: 4.h),
          Text(
            'Discover Amazing Places',
            style: AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 2.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            child: Text(
              'Start your journey by searching for the perfect accommodation in your dream destination.',
              style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 4.h),
          ElevatedButton(
            onPressed: () {
              // Scroll to search card or focus search field
            },
            child: Text('Start Searching'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      body: SafeArea(
        child: RefreshIndicator(
          key: _refreshIndicatorKey,
          onRefresh: _handleRefresh,
          color: AppTheme.lightTheme.colorScheme.primary,
          child: CustomScrollView(
            slivers: [
              // App Bar
              SliverAppBar(
                floating: true,
                snap: true,
                backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
                elevation: 0,
                automaticallyImplyLeading: false,
                flexibleSpace: Container(
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Welcome back!',
                            style: AppTheme.lightTheme.textTheme.bodyMedium
                                ?.copyWith(
                              color: AppTheme
                                  .lightTheme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                          Text(
                            'Find your perfect stay',
                            style: AppTheme.lightTheme.textTheme.titleLarge
                                ?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          IconButton(
                            onPressed: () {
                              // Show notifications
                            },
                            icon: Stack(
                              children: [
                                CustomIconWidget(
                                  iconName: 'notifications_outlined',
                                  size: 24,
                                  color:
                                      AppTheme.lightTheme.colorScheme.onSurface,
                                ),
                                Positioned(
                                  right: 0,
                                  top: 0,
                                  child: Container(
                                    width: 8,
                                    height: 8,
                                    decoration: BoxDecoration(
                                      color:
                                          AppTheme.lightTheme.colorScheme.error,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              Navigator.pushNamed(context, '/profile-screen');
                            },
                            icon: Container(
                              width: 8.w,
                              height: 8.w,
                              decoration: BoxDecoration(
                                color: AppTheme.lightTheme.colorScheme.primary,
                                shape: BoxShape.circle,
                              ),
                              child: CustomIconWidget(
                                iconName: 'person',
                                size: 20,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // Main Content
              SliverList(
                delegate: SliverChildListDelegate([
                  // Search Card
                  SearchCardWidget(
                    onSearch: _handleSearch,
                  ),

                  SizedBox(height: 4.h),

                  // Popular Destinations
                  PopularDestinationsWidget(
                    onDestinationTap: _handleDestinationTap,
                  ),

                  SizedBox(height: 4.h),

                  // Recent Searches
                  RecentSearchesWidget(
                    onSearchTap: _handleRecentSearchTap,
                  ),

                  SizedBox(height: 4.h),

                  // Promotional Offers
                  PromotionalOffersWidget(),

                  SizedBox(height: 4.h),

                  // Quick Actions
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Quick Actions',
                          style: AppTheme.lightTheme.textTheme.titleLarge
                              ?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 2.h),
                        Row(
                          children: [
                            Expanded(
                              child: _buildQuickActionCard(
                                'Map View',
                                'location_on',
                                () {
                                  // Navigate to map view
                                },
                              ),
                            ),
                            SizedBox(width: 3.w),
                            Expanded(
                              child: _buildQuickActionCard(
                                'Filters',
                                'tune',
                                () {
                                  // Show filters
                                },
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 10.h), // Bottom padding for navigation
                ]),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppTheme.lightTheme.colorScheme.surface,
          boxShadow: [
            BoxShadow(
              color: AppTheme.lightTheme.colorScheme.shadow,
              blurRadius: 8,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: Container(
            height: 8.h,
            child: Row(
              children: List.generate(_bottomNavItems.length, (index) {
                final item = _bottomNavItems[index];
                final isActive = index == _currentIndex;

                return Expanded(
                  child: GestureDetector(
                    onTap: () => _onBottomNavTap(index),
                    child: Container(
                      color: Colors.transparent,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomIconWidget(
                            iconName: item["icon"] as String,
                            size: 24,
                            color: isActive
                                ? AppTheme.lightTheme.colorScheme.primary
                                : AppTheme
                                    .lightTheme.colorScheme.onSurfaceVariant,
                          ),
                          SizedBox(height: 0.5.h),
                          Text(
                            item["label"] as String,
                            style: AppTheme.lightTheme.textTheme.labelSmall
                                ?.copyWith(
                              color: isActive
                                  ? AppTheme.lightTheme.colorScheme.primary
                                  : AppTheme
                                      .lightTheme.colorScheme.onSurfaceVariant,
                              fontWeight:
                                  isActive ? FontWeight.w600 : FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQuickActionCard(
      String title, String iconName, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(4.w),
        decoration: BoxDecoration(
          color: AppTheme.lightTheme.colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color:
                AppTheme.lightTheme.colorScheme.outline.withValues(alpha: 0.3),
          ),
          boxShadow: [
            BoxShadow(
              color: AppTheme.lightTheme.colorScheme.shadow,
              blurRadius: 4,
              offset: Offset(0, 1),
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              width: 12.w,
              height: 12.w,
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.colorScheme.primary
                    .withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: CustomIconWidget(
                iconName: iconName,
                size: 24,
                color: AppTheme.lightTheme.colorScheme.primary,
              ),
            ),
            SizedBox(height: 1.h),
            Text(
              title,
              style: AppTheme.lightTheme.textTheme.labelMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
