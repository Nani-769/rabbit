import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../profile_screen/widgets/bottom_navigation_widget.dart';
import './widgets/wishlist_empty_state_widget.dart';
import './widgets/wishlist_filter_widget.dart';
import './widgets/wishlist_header_widget.dart';
import './widgets/wishlist_property_card_widget.dart';

class WishlistScreen extends StatefulWidget {
  const WishlistScreen({Key? key}) : super(key: key);

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen>
    with TickerProviderStateMixin {
  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey =
      GlobalKey<RefreshIndicatorState>();

  bool _isLoading = false;
  bool _isGridView = false;
  int _currentNavIndex = 1; // Wishlist tab is active
  String _searchQuery = '';
  String _sortBy =
      'recently_added'; // recently_added, price_low, price_high, rating

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  // Mock wishlist data
  List<Map<String, dynamic>> _wishlistItems = [
    {
      "id": 1,
      "propertyName": "Sunset Villa Resort",
      "location": "Bali, Indonesia",
      "imageUrl":
          "https://images.pixabay.com/photo-2016/11/29/04/19/beach-1867285_1280.jpg",
      "rating": 4.8,
      "reviewCount": 124,
      "priceRange": "\$180-250",
      "pricePerNight": 220,
      "amenities": ["Pool", "WiFi", "Beach Access"],
      "addedDate": DateTime.now().subtract(const Duration(days: 1)),
      "isWishlisted": true,
    },
    {
      "id": 2,
      "propertyName": "Mountain Lodge Retreat",
      "location": "Swiss Alps, Switzerland",
      "imageUrl":
          "https://images.pexels.com/photos/338504/pexels-photo-338504.jpeg",
      "rating": 4.9,
      "reviewCount": 89,
      "priceRange": "\$300-450",
      "pricePerNight": 380,
      "amenities": ["Spa", "Restaurant", "Mountain View"],
      "addedDate": DateTime.now().subtract(const Duration(days: 3)),
      "isWishlisted": true,
    },
    {
      "id": 3,
      "propertyName": "Ocean Breeze Hotel",
      "location": "Miami Beach, USA",
      "imageUrl":
          "https://images.unsplash.com/photo-1571003123894-1f0594d2b5d9?fm=jpg&q=60&w=400&ixlib=rb-4.0.3",
      "rating": 4.6,
      "reviewCount": 203,
      "priceRange": "\$150-220",
      "pricePerNight": 185,
      "amenities": ["Pool", "Gym", "Beach Access"],
      "addedDate": DateTime.now().subtract(const Duration(days: 7)),
      "isWishlisted": true,
    },
  ];

  List<Map<String, dynamic>> get _filteredAndSortedItems {
    var items = _wishlistItems.where((item) {
      if (_searchQuery.isEmpty) return true;
      return item['propertyName']
              .toString()
              .toLowerCase()
              .contains(_searchQuery.toLowerCase()) ||
          item['location']
              .toString()
              .toLowerCase()
              .contains(_searchQuery.toLowerCase());
    }).toList();

    // Sort items
    items.sort((a, b) {
      switch (_sortBy) {
        case 'price_low':
          return a['pricePerNight'].compareTo(b['pricePerNight']);
        case 'price_high':
          return b['pricePerNight'].compareTo(a['pricePerNight']);
        case 'rating':
          return b['rating'].compareTo(a['rating']);
        case 'recently_added':
        default:
          return b['addedDate'].compareTo(a['addedDate']);
      }
    });

    return items;
  }

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _onRefresh() async {
    setState(() {
      _isLoading = true;
    });

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isLoading = false;
    });
  }

  void _toggleViewMode() {
    setState(() {
      _isGridView = !_isGridView;
    });

    // Restart animation
    _animationController.reset();
    _animationController.forward();
  }

  void _onPropertyTap(Map<String, dynamic> property) {
    Navigator.pushNamed(
      context,
      AppRoutes.propertyDetails,
      arguments: property,
    );
  }

  void _onRemoveFromWishlist(Map<String, dynamic> property) {
    setState(() {
      property['isWishlisted'] = false;
      _wishlistItems.removeWhere((item) => item['id'] == property['id']);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${property['propertyName']} removed from wishlist'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            setState(() {
              property['isWishlisted'] = true;
              _wishlistItems.add(property);
            });
          },
        ),
      ),
    );
  }

  void _clearAllWishlist() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'Clear All',
            style: AppTheme.lightTheme.textTheme.titleLarge,
          ),
          content: Text(
            'Are you sure you want to remove all properties from your wishlist?',
            style: AppTheme.lightTheme.textTheme.bodyMedium,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'Cancel',
                style: TextStyle(color: AppTheme.textSecondaryLight),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                setState(() {
                  _wishlistItems.clear();
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('All properties removed from wishlist'),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.errorLight,
              ),
              child: const Text('Clear All'),
            ),
          ],
        );
      },
    );
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => WishlistFilterWidget(
        currentSort: _sortBy,
        onSortChanged: (String newSort) {
          setState(() {
            _sortBy = newSort;
          });
        },
      ),
    );
  }

  void _handleNavigation(int index) {
    setState(() {
      _currentNavIndex = index;
    });

    // Navigate to appropriate screen based on index
    String routeName = AppRoutes.homeSearch;
    switch (index) {
      case 0:
        routeName = AppRoutes.homeSearch;
        break;
      case 1:
        return; // Already on wishlist
      case 2:
        routeName = AppRoutes.trips;
        break;
      case 3:
        routeName = AppRoutes.profile;
        break;
    }

    Navigator.pushNamedAndRemoveUntil(
      context,
      routeName,
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredItems = _filteredAndSortedItems;

    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            WishlistHeaderWidget(
              itemCount: filteredItems.length,
              onClearAll: filteredItems.isNotEmpty ? _clearAllWishlist : null,
              isGridView: _isGridView,
              onToggleView: _toggleViewMode,
              searchQuery: _searchQuery,
              onSearchChanged: (query) {
                setState(() {
                  _searchQuery = query;
                });
              },
              onFilterTap: _showFilterBottomSheet,
            ),

            // Content
            Expanded(
              child: filteredItems.isEmpty
                  ? WishlistEmptyStateWidget(
                      onStartExploring: () {
                        Navigator.pushNamedAndRemoveUntil(
                          context,
                          AppRoutes.homeSearch,
                          (route) => false,
                        );
                      },
                    )
                  : RefreshIndicator(
                      key: _refreshIndicatorKey,
                      onRefresh: _onRefresh,
                      child: FadeTransition(
                        opacity: _fadeAnimation,
                        child: _isGridView
                            ? _buildGridView(filteredItems)
                            : _buildListView(filteredItems),
                      ),
                    ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationWidget(
        currentIndex: _currentNavIndex,
        onTap: _handleNavigation,
      ),
    );
  }

  Widget _buildListView(List<Map<String, dynamic>> items) {
    return ListView.separated(
      padding: EdgeInsets.all(4.w),
      itemCount: items.length,
      separatorBuilder: (context, index) => SizedBox(height: 2.h),
      itemBuilder: (context, index) {
        final property = items[index];
        return WishlistPropertyCardWidget(
          property: property,
          isGridView: false,
          onTap: () => _onPropertyTap(property),
          onRemove: () => _onRemoveFromWishlist(property),
          onShare: () {
            // Handle share functionality
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Sharing ${property['propertyName']}'),
              ),
            );
          },
          onViewOnMap: () {
            // Handle view on map functionality
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Opening ${property['propertyName']} on map'),
              ),
            );
          },
          onBookNow: () {
            Navigator.pushNamed(
              context,
              AppRoutes.bookingFlow,
              arguments: property,
            );
          },
        );
      },
    );
  }

  Widget _buildGridView(List<Map<String, dynamic>> items) {
    return GridView.builder(
      padding: EdgeInsets.all(4.w),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.75,
        crossAxisSpacing: 3.w,
        mainAxisSpacing: 3.w,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final property = items[index];
        return WishlistPropertyCardWidget(
          property: property,
          isGridView: true,
          onTap: () => _onPropertyTap(property),
          onRemove: () => _onRemoveFromWishlist(property),
          onShare: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Sharing ${property['propertyName']}'),
              ),
            );
          },
          onViewOnMap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Opening ${property['propertyName']} on map'),
              ),
            );
          },
          onBookNow: () {
            Navigator.pushNamed(
              context,
              AppRoutes.bookingFlow,
              arguments: property,
            );
          },
        );
      },
    );
  }
}
