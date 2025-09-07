import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/filter_bottom_sheet_widget.dart';
import './widgets/map_view_widget.dart';
import './widgets/property_card_widget.dart';
import './widgets/search_header_widget.dart';
import './widgets/sort_bottom_sheet_widget.dart';

class SearchResultsScreen extends StatefulWidget {
  const SearchResultsScreen({Key? key}) : super(key: key);

  @override
  State<SearchResultsScreen> createState() => _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen> {
  bool _isGridView = false;
  bool _isMapView = false;
  bool _isLoading = false;
  String _currentSort = 'recommended';
  Map<String, dynamic> _currentFilters = {
    'minPrice': 0.0,
    'maxPrice': 500.0,
    'propertyTypes': <String>[],
    'amenities': <String>[],
    'minRating': 0,
    'distance': null,
  };

  final ScrollController _scrollController = ScrollController();

  // Mock search parameters
  final String _searchLocation = 'New York, NY';
  final String _searchDates = 'Dec 15-18, 2024';
  final String _searchGuests = '2 guests, 1 room';

  // Mock properties data
  final List<Map<String, dynamic>> _allProperties = [
    {
      'id': 1,
      'name': 'The Manhattan Hotel',
      'location': 'Times Square, New York',
      'rating': 4.5,
      'price': 120,
      'originalPrice': 150,
      'discount': 20,
      'image':
          'https://images.pexels.com/photos/258154/pexels-photo-258154.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1',
      'amenities': ['WiFi', 'Pool', 'Gym', 'Restaurant'],
      'isWishlisted': false,
      'latitude': 40.7580,
      'longitude': -73.9855,
      'propertyType': 'Hotel',
    },
    {
      'id': 2,
      'name': 'Brooklyn Hostel',
      'location': 'Brooklyn, New York',
      'rating': 4.2,
      'price': 45,
      'originalPrice': null,
      'discount': null,
      'image':
          'https://images.pexels.com/photos/271624/pexels-photo-271624.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1',
      'amenities': ['WiFi', 'Kitchen', 'Lounge'],
      'isWishlisted': true,
      'latitude': 40.6782,
      'longitude': -73.9442,
      'propertyType': 'Hostel',
    },
    {
      'id': 3,
      'name': 'Central Park View Apartment',
      'location': 'Upper East Side, New York',
      'rating': 4.8,
      'price': 200,
      'originalPrice': 250,
      'discount': 20,
      'image':
          'https://images.pexels.com/photos/1457842/pexels-photo-1457842.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1',
      'amenities': ['WiFi', 'Kitchen', 'AC', 'Parking'],
      'isWishlisted': false,
      'latitude': 40.7794,
      'longitude': -73.9632,
      'propertyType': 'Apartment',
    },
    {
      'id': 4,
      'name': 'SoHo Boutique Hotel',
      'location': 'SoHo, New York',
      'rating': 4.6,
      'price': 180,
      'originalPrice': null,
      'discount': null,
      'image':
          'https://images.pexels.com/photos/164595/pexels-photo-164595.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1',
      'amenities': ['WiFi', 'Restaurant', 'Spa', 'AC'],
      'isWishlisted': false,
      'latitude': 40.7230,
      'longitude': -74.0020,
      'propertyType': 'Hotel',
    },
    {
      'id': 5,
      'name': 'East Village Guesthouse',
      'location': 'East Village, New York',
      'rating': 4.3,
      'price': 85,
      'originalPrice': 100,
      'discount': 15,
      'image':
          'https://images.pexels.com/photos/1001965/pexels-photo-1001965.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1',
      'amenities': ['WiFi', 'Kitchen', 'Pet Friendly'],
      'isWishlisted': true,
      'latitude': 40.7282,
      'longitude': -73.9942,
      'propertyType': 'Guesthouse',
    },
    {
      'id': 6,
      'name': 'Financial District Resort',
      'location': 'Financial District, New York',
      'rating': 4.7,
      'price': 220,
      'originalPrice': null,
      'discount': null,
      'image':
          'https://images.pexels.com/photos/2096983/pexels-photo-2096983.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1',
      'amenities': ['WiFi', 'Pool', 'Gym', 'Spa', 'Restaurant'],
      'isWishlisted': false,
      'latitude': 40.7074,
      'longitude': -74.0113,
      'propertyType': 'Resort',
    },
  ];

  List<Map<String, dynamic>> _filteredProperties = [];

  @override
  void initState() {
    super.initState();
    _filteredProperties = List.from(_allProperties);
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      _loadMoreProperties();
    }
  }

  Future<void> _loadMoreProperties() async {
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
    });

    // Simulate loading more properties
    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      _isLoading = false;
    });
  }

  Future<void> _refreshResults() async {
    setState(() {
      _isLoading = true;
    });

    // Simulate refresh
    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      _isLoading = false;
    });
  }

  void _applyFilters(Map<String, dynamic> filters) {
    setState(() {
      _currentFilters = filters;
      _filteredProperties = _allProperties.where((property) {
        // Price filter
        final price = property['price'] as int;
        if (price < (filters['minPrice'] as double) ||
            price > (filters['maxPrice'] as double)) {
          return false;
        }

        // Property type filter
        final propertyTypes = filters['propertyTypes'] as List<String>;
        if (propertyTypes.isNotEmpty &&
            !propertyTypes.contains(property['propertyType'])) {
          return false;
        }

        // Amenities filter
        final requiredAmenities = filters['amenities'] as List<String>;
        if (requiredAmenities.isNotEmpty) {
          final propertyAmenities = property['amenities'] as List<String>;
          if (!requiredAmenities
              .every((amenity) => propertyAmenities.contains(amenity))) {
            return false;
          }
        }

        // Rating filter
        final minRating = filters['minRating'] as int;
        if (minRating > 0 && (property['rating'] as double) < minRating) {
          return false;
        }

        return true;
      }).toList();
    });
  }

  void _applySorting(String sortOption) {
    setState(() {
      _currentSort = sortOption;
      switch (sortOption) {
        case 'price_low':
          _filteredProperties
              .sort((a, b) => (a['price'] as int).compareTo(b['price'] as int));
          break;
        case 'price_high':
          _filteredProperties
              .sort((a, b) => (b['price'] as int).compareTo(a['price'] as int));
          break;
        case 'rating':
          _filteredProperties.sort((a, b) =>
              (b['rating'] as double).compareTo(a['rating'] as double));
          break;
        case 'distance':
          // Sort by distance from Times Square (mock implementation)
          _filteredProperties.sort((a, b) {
            final distanceA = ((a['latitude'] as double) - 40.7580).abs() +
                ((a['longitude'] as double) - (-73.9855)).abs();
            final distanceB = ((b['latitude'] as double) - 40.7580).abs() +
                ((b['longitude'] as double) - (-73.9855)).abs();
            return distanceA.compareTo(distanceB);
          });
          break;
        case 'popularity':
          _filteredProperties.sort((a, b) =>
              (b['rating'] as double).compareTo(a['rating'] as double));
          break;
        default: // recommended
          _filteredProperties.sort((a, b) =>
              (b['rating'] as double).compareTo(a['rating'] as double));
      }
    });
  }

  void _toggleWishlist(int propertyId) {
    setState(() {
      final propertyIndex =
          _filteredProperties.indexWhere((p) => p['id'] == propertyId);
      if (propertyIndex != -1) {
        _filteredProperties[propertyIndex]['isWishlisted'] =
            !(_filteredProperties[propertyIndex]['isWishlisted'] as bool);
      }
    });
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => FilterBottomSheetWidget(
        currentFilters: _currentFilters,
        onFiltersApplied: _applyFilters,
      ),
    );
  }

  void _showSortBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => SortBottomSheetWidget(
        currentSortOption: _currentSort,
        onSortSelected: _applySorting,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      appBar: _buildAppBar(),
      body: Column(
        children: [
          SearchHeaderWidget(
            location: _searchLocation,
            dates: _searchDates,
            guests: _searchGuests,
            resultsCount: _filteredProperties.length,
            onEditSearch: () =>
                Navigator.pushNamed(context, '/home-search-screen'),
          ),
          _buildViewToggleBar(),
          Expanded(
            child: _isMapView ? _buildMapView() : _buildListView(),
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      leading: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Container(
          margin: EdgeInsets.all(2.w),
          decoration: BoxDecoration(
            color: AppTheme.lightTheme.colorScheme.surface,
            borderRadius: BorderRadius.circular(8),
          ),
          child: CustomIconWidget(
            iconName: 'arrow_back',
            color: AppTheme.textPrimaryLight,
            size: 6.w,
          ),
        ),
      ),
      title: Text(
        'Search Results',
        style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
      actions: [
        GestureDetector(
          onTap: () {
            // Share search results
          },
          child: Container(
            margin: EdgeInsets.all(2.w),
            padding: EdgeInsets.all(2.w),
            decoration: BoxDecoration(
              color: AppTheme.lightTheme.colorScheme.surface,
              borderRadius: BorderRadius.circular(8),
            ),
            child: CustomIconWidget(
              iconName: 'share',
              color: AppTheme.textPrimaryLight,
              size: 6.w,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildViewToggleBar() {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        border: Border(
          bottom: BorderSide(
            color: AppTheme.borderLight,
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Row(
              children: [
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _isGridView = false;
                      _isMapView = false;
                    });
                  },
                  child: Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.w),
                    decoration: BoxDecoration(
                      color: !_isGridView && !_isMapView
                          ? AppTheme.primaryLight
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        CustomIconWidget(
                          iconName: 'list',
                          color: !_isGridView && !_isMapView
                              ? Colors.white
                              : AppTheme.textSecondaryLight,
                          size: 5.w,
                        ),
                        SizedBox(width: 1.w),
                        Text(
                          'List',
                          style: AppTheme.lightTheme.textTheme.bodyMedium
                              ?.copyWith(
                            color: !_isGridView && !_isMapView
                                ? Colors.white
                                : AppTheme.textSecondaryLight,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 2.w),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _isGridView = true;
                      _isMapView = false;
                    });
                  },
                  child: Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.w),
                    decoration: BoxDecoration(
                      color: _isGridView
                          ? AppTheme.primaryLight
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        CustomIconWidget(
                          iconName: 'grid_view',
                          color: _isGridView
                              ? Colors.white
                              : AppTheme.textSecondaryLight,
                          size: 5.w,
                        ),
                        SizedBox(width: 1.w),
                        Text(
                          'Grid',
                          style: AppTheme.lightTheme.textTheme.bodyMedium
                              ?.copyWith(
                            color: _isGridView
                                ? Colors.white
                                : AppTheme.textSecondaryLight,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 2.w),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _isMapView = true;
                      _isGridView = false;
                    });
                  },
                  child: Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.w),
                    decoration: BoxDecoration(
                      color: _isMapView
                          ? AppTheme.primaryLight
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        CustomIconWidget(
                          iconName: 'map',
                          color: _isMapView
                              ? Colors.white
                              : AppTheme.textSecondaryLight,
                          size: 5.w,
                        ),
                        SizedBox(width: 1.w),
                        Text(
                          'Map',
                          style: AppTheme.lightTheme.textTheme.bodyMedium
                              ?.copyWith(
                            color: _isMapView
                                ? Colors.white
                                : AppTheme.textSecondaryLight,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              GestureDetector(
                onTap: _showSortBottomSheet,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 2.w),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppTheme.borderLight),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      CustomIconWidget(
                        iconName: 'sort',
                        color: AppTheme.textPrimaryLight,
                        size: 5.w,
                      ),
                      SizedBox(width: 1.w),
                      Text(
                        'Sort',
                        style:
                            AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(width: 2.w),
              GestureDetector(
                onTap: _showFilterBottomSheet,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 2.w),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppTheme.borderLight),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      CustomIconWidget(
                        iconName: 'filter_list',
                        color: AppTheme.textPrimaryLight,
                        size: 5.w,
                      ),
                      SizedBox(width: 1.w),
                      Text(
                        'Filter',
                        style:
                            AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildListView() {
    if (_filteredProperties.isEmpty) {
      return _buildEmptyState();
    }

    return RefreshIndicator(
      onRefresh: _refreshResults,
      child: _isGridView ? _buildGridView() : _buildVerticalListView(),
    );
  }

  Widget _buildVerticalListView() {
    return ListView.builder(
      controller: _scrollController,
      padding: EdgeInsets.symmetric(vertical: 2.h),
      itemCount: _filteredProperties.length + (_isLoading ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == _filteredProperties.length) {
          return _buildLoadingIndicator();
        }

        final property = _filteredProperties[index];
        return PropertyCardWidget(
          property: property,
          isGridView: false,
          onTap: () => Navigator.pushNamed(context, '/property-details-screen'),
          onWishlistTap: () => _toggleWishlist(property['id'] as int),
        );
      },
    );
  }

  Widget _buildGridView() {
    return GridView.builder(
      controller: _scrollController,
      padding: EdgeInsets.all(2.w),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.75,
        crossAxisSpacing: 2.w,
        mainAxisSpacing: 2.w,
      ),
      itemCount: _filteredProperties.length + (_isLoading ? 2 : 0),
      itemBuilder: (context, index) {
        if (index >= _filteredProperties.length) {
          return _buildSkeletonCard();
        }

        final property = _filteredProperties[index];
        return PropertyCardWidget(
          property: property,
          isGridView: true,
          onTap: () => Navigator.pushNamed(context, '/property-details-screen'),
          onWishlistTap: () => _toggleWishlist(property['id'] as int),
        );
      },
    );
  }

  Widget _buildMapView() {
    return MapViewWidget(
      properties: _filteredProperties,
      onPropertySelected: (property) {
        Navigator.pushNamed(context, '/property-details-screen');
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(8.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomIconWidget(
              iconName: 'search_off',
              color: AppTheme.textSecondaryLight,
              size: 20.w,
            ),
            SizedBox(height: 3.h),
            Text(
              'No properties found',
              style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 1.h),
            Text(
              'Try adjusting your filters or search criteria to find more options.',
              style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.textSecondaryLight,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 3.h),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _currentFilters = {
                    'minPrice': 0.0,
                    'maxPrice': 500.0,
                    'propertyTypes': <String>[],
                    'amenities': <String>[],
                    'minRating': 0,
                    'distance': null,
                  };
                  _filteredProperties = List.from(_allProperties);
                });
              },
              child: const Text('Clear Filters'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingIndicator() {
    return Container(
      padding: EdgeInsets.all(4.w),
      child: const Center(
        child: CircularProgressIndicator(),
      ),
    );
  }

  Widget _buildSkeletonCard() {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Container(
            height: 15.h,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(12)),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(3.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 2.h,
                  width: double.infinity,
                  color: Colors.grey.shade300,
                ),
                SizedBox(height: 1.h),
                Container(
                  height: 1.5.h,
                  width: 60.w,
                  color: Colors.grey.shade300,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
