import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/amenities_chips_widget.dart';
import './widgets/cancellation_policy_widget.dart';
import './widgets/guest_reviews_widget.dart';
import './widgets/location_map_widget.dart';
import './widgets/property_description_widget.dart';
import './widgets/property_header_widget.dart';
import './widgets/property_image_gallery_widget.dart';
import './widgets/room_types_widget.dart';
import './widgets/sticky_bottom_bar_widget.dart';

class PropertyDetailsScreen extends StatefulWidget {
  const PropertyDetailsScreen({Key? key}) : super(key: key);

  @override
  State<PropertyDetailsScreen> createState() => _PropertyDetailsScreenState();
}

class _PropertyDetailsScreenState extends State<PropertyDetailsScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _isWishlisted = false;
  bool _isBookingLoading = false;

  // Mock property data
  final Map<String, dynamic> propertyData = {
    "id": 1,
    "name": "Cozy Downtown Hostel",
    "images": [
      "https://images.pexels.com/photos/271624/pexels-photo-271624.jpeg",
      "https://images.pexels.com/photos/164595/pexels-photo-164595.jpeg",
      "https://images.pexels.com/photos/1457842/pexels-photo-1457842.jpeg",
      "https://images.pexels.com/photos/1743229/pexels-photo-1743229.jpeg",
      "https://images.pexels.com/photos/2029667/pexels-photo-2029667.jpeg"
    ],
    "rating": 4.3,
    "reviewCount": 127,
    "location": "Downtown District, New York, NY",
    "latitude": 40.7589,
    "longitude": -73.9851,
    "description":
        """Experience the vibrant energy of downtown living at our modern hostel. Located in the heart of the city, we offer comfortable accommodations with easy access to major attractions, restaurants, and public transportation. Our facility features contemporary design, 24/7 reception, and a friendly atmosphere perfect for solo travelers and groups alike. 

    Whether you're here for business or leisure, our prime location puts you within walking distance of Times Square, Central Park, and countless dining options. We pride ourselves on providing clean, safe, and affordable accommodations with all the amenities you need for a memorable stay.""",
    "amenities": [
      {
        "name": "Free WiFi",
        "icon": "wifi",
        "description": "High-speed internet access throughout the property"
      },
      {
        "name": "24/7 Reception",
        "icon": "schedule",
        "description": "Round-the-clock front desk service for your convenience"
      },
      {
        "name": "Shared Kitchen",
        "icon": "kitchen",
        "description": "Fully equipped communal kitchen with cooking facilities"
      },
      {
        "name": "Laundry",
        "icon": "local_laundry_service",
        "description": "On-site laundry facilities available for guests"
      },
      {
        "name": "Luggage Storage",
        "icon": "luggage",
        "description": "Secure storage for your belongings"
      },
      {
        "name": "Common Area",
        "icon": "people",
        "description": "Comfortable lounge area to meet other travelers"
      }
    ],
    "roomTypes": [
      {
        "id": 1,
        "name": "Mixed Dormitory - 6 Beds",
        "description":
            "Shared room with 6 comfortable bunk beds, perfect for budget travelers",
        "image":
            "https://images.pexels.com/photos/271618/pexels-photo-271618.jpeg",
        "price": 35.0,
        "originalPrice": 45.0,
        "maxOccupancy": 1,
        "inclusions": ["Free WiFi", "Shared Bathroom", "Locker", "Linens"]
      },
      {
        "id": 2,
        "name": "Female Dormitory - 4 Beds",
        "description":
            "Women-only shared room with 4 beds in a safe and comfortable environment",
        "image":
            "https://images.pexels.com/photos/1743229/pexels-photo-1743229.jpeg",
        "price": 42.0,
        "originalPrice": 52.0,
        "maxOccupancy": 1,
        "inclusions": [
          "Free WiFi",
          "Shared Bathroom",
          "Locker",
          "Linens",
          "Hair Dryer"
        ]
      },
      {
        "id": 3,
        "name": "Private Double Room",
        "description":
            "Cozy private room with double bed, perfect for couples or solo travelers seeking privacy",
        "image":
            "https://images.pexels.com/photos/164595/pexels-photo-164595.jpeg",
        "price": 89.0,
        "originalPrice": 99.0,
        "maxOccupancy": 2,
        "inclusions": [
          "Free WiFi",
          "Private Bathroom",
          "TV",
          "Linens",
          "Towels",
          "Mini Fridge"
        ]
      }
    ],
    "overallRating": 4.3,
    "totalReviews": 127,
    "ratingBreakdown": {
      "Cleanliness": 4.5,
      "Location": 4.7,
      "Staff": 4.2,
      "Value": 4.1,
      "Facilities": 4.0
    },
    "recentReviews": [
      {
        "id": 1,
        "userName": "Sarah Johnson",
        "userPhoto":
            "https://cdn.pixabay.com/photo/2015/03/04/22/35/avatar-659652_640.png",
        "rating": 5.0,
        "date": "2 days ago",
        "comment":
            "Amazing location right in the heart of downtown! The staff was incredibly helpful and the facilities were clean and modern. Would definitely stay here again.",
        "photos": [
          "https://images.pexels.com/photos/271624/pexels-photo-271624.jpeg",
          "https://images.pexels.com/photos/1743229/pexels-photo-1743229.jpeg"
        ]
      },
      {
        "id": 2,
        "userName": "Mike Chen",
        "userPhoto":
            "https://cdn.pixabay.com/photo/2015/03/04/22/35/avatar-659652_640.png",
        "rating": 4.0,
        "date": "1 week ago",
        "comment":
            "Great value for money. The shared kitchen was well-equipped and the common area was perfect for meeting other travelers. Only minor issue was some noise at night.",
        "photos": []
      },
      {
        "id": 3,
        "userName": "Emma Rodriguez",
        "userPhoto":
            "https://cdn.pixabay.com/photo/2015/03/04/22/35/avatar-659652_640.png",
        "rating": 4.0,
        "date": "2 weeks ago",
        "comment":
            "Clean and comfortable hostel with excellent location. The female dorm felt very safe and secure. WiFi was fast and reliable throughout my stay.",
        "photos": [
          "https://images.pexels.com/photos/164595/pexels-photo-164595.jpeg"
        ]
      },
      {
        "id": 4,
        "userName": "James Wilson",
        "userPhoto":
            "https://cdn.pixabay.com/photo/2015/03/04/22/35/avatar-659652_640.png",
        "rating": 5.0,
        "date": "3 weeks ago",
        "comment":
            "Exceeded my expectations! The private room was spacious and the bathroom was spotless. Staff went above and beyond to help with local recommendations.",
        "photos": []
      },
      {
        "id": 5,
        "userName": "Lisa Park",
        "userPhoto":
            "https://cdn.pixabay.com/photo/2015/03/04/22/35/avatar-659652_640.png",
        "rating": 3.0,
        "date": "1 month ago",
        "comment":
            "Decent hostel for the price. Location is unbeatable but the rooms could use some updating. Overall a good experience for budget travelers.",
        "photos": []
      }
    ],
    "nearbyAttractions": [
      {
        "name": "Times Square",
        "distance": "0.3 miles",
        "icon": "location_city",
        "latitude": 40.7580,
        "longitude": -73.9855
      },
      {
        "name": "Central Park",
        "distance": "0.8 miles",
        "icon": "park",
        "latitude": 40.7829,
        "longitude": -73.9654
      },
      {
        "name": "Empire State Building",
        "distance": "0.5 miles",
        "icon": "business",
        "latitude": 40.7484,
        "longitude": -73.9857
      },
      {
        "name": "Broadway Theater District",
        "distance": "0.2 miles",
        "icon": "theater_comedy",
        "latitude": 40.7590,
        "longitude": -73.9845
      },
      {
        "name": "High Line Park",
        "distance": "1.2 miles",
        "icon": "directions_walk",
        "latitude": 40.7480,
        "longitude": -74.0048
      }
    ],
    "cancellationPolicy": {
      "type": "Moderate",
      "description":
          "Free cancellation until 48 hours before check-in. After that, the first night is non-refundable.",
      "rules": [
        {
          "timeframe": "More than 48 hours before check-in",
          "refund": "100% refund"
        },
        {"timeframe": "24-48 hours before check-in", "refund": "50% refund"},
        {
          "timeframe": "Less than 24 hours before check-in",
          "refund": "No refund"
        }
      ]
    }
  };

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    // Add any scroll-based functionality here if needed
  }

  void _onWishlistTap() {
    setState(() {
      _isWishlisted = !_isWishlisted;
    });

    HapticFeedback.lightImpact();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isWishlisted ? 'Added to wishlist' : 'Removed from wishlist',
        ),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _onShareTap() {
    HapticFeedback.lightImpact();

    // Simulate sharing functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Property link copied to clipboard'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _onRoomSelect(Map<String, dynamic> room) {
    HapticFeedback.selectionClick();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: 40.h,
        decoration: BoxDecoration(
          color: AppTheme.lightTheme.colorScheme.surface,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(5.w),
            topRight: Radius.circular(5.w),
          ),
        ),
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.only(top: 2.h),
              width: 12.w,
              height: 0.5.h,
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.colorScheme.outline,
                borderRadius: BorderRadius.circular(1.h),
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(4.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Room Selected',
                      style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(2.w),
                          child: CustomImageWidget(
                            imageUrl: room['image'] as String,
                            width: 20.w,
                            height: 15.h,
                            fit: BoxFit.cover,
                          ),
                        ),
                        SizedBox(width: 3.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                room['name'] as String,
                                style: AppTheme.lightTheme.textTheme.titleMedium
                                    ?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(height: 1.h),
                              Text(
                                '\$${room['price']}/night',
                                style: AppTheme.lightTheme.textTheme.titleLarge
                                    ?.copyWith(
                                  color:
                                      AppTheme.lightTheme.colorScheme.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 3.h),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          _onBookNow();
                        },
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 2.h),
                        ),
                        child: Text('Continue to Booking'),
                      ),
                    ),
                    SizedBox(height: 1.h),
                    SizedBox(
                      width: double.infinity,
                      child: TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text('Choose Different Room'),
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

  void _onBookNow() {
    setState(() {
      _isBookingLoading = true;
    });

    HapticFeedback.mediumImpact();

    // Simulate booking process
    Future.delayed(Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _isBookingLoading = false;
        });

        Navigator.pushNamed(context, '/booking-flow-screen');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<String> images = (propertyData['images'] as List).cast<String>();
    final List<Map<String, dynamic>> amenities =
        (propertyData['amenities'] as List).cast<Map<String, dynamic>>();
    final List<Map<String, dynamic>> roomTypes =
        (propertyData['roomTypes'] as List).cast<Map<String, dynamic>>();
    final List<Map<String, dynamic>> recentReviews =
        (propertyData['recentReviews'] as List).cast<Map<String, dynamic>>();
    final List<Map<String, dynamic>> nearbyAttractions =
        (propertyData['nearbyAttractions'] as List)
            .cast<Map<String, dynamic>>();
    final Map<String, dynamic> cancellationPolicy =
        propertyData['cancellationPolicy'] as Map<String, dynamic>;
    final Map<String, double> ratingBreakdown =
        (propertyData['ratingBreakdown'] as Map<String, dynamic>).map(
      (key, value) => MapEntry(key, (value as num).toDouble()),
    );

    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      body: RefreshIndicator(
        onRefresh: () async {
          // Simulate refresh
          await Future.delayed(Duration(seconds: 1));
          HapticFeedback.lightImpact();
        },
        child: Stack(
          children: [
            CustomScrollView(
              controller: _scrollController,
              slivers: [
                SliverAppBar(
                  expandedHeight: 30.h,
                  pinned: true,
                  backgroundColor: AppTheme.lightTheme.colorScheme.surface,
                  leading: Container(
                    margin: EdgeInsets.all(2.w),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.6),
                      borderRadius: BorderRadius.circular(2.w),
                    ),
                    child: IconButton(
                      icon: CustomIconWidget(
                        iconName: 'arrow_back',
                        color: Colors.white,
                        size: 6.w,
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  flexibleSpace: FlexibleSpaceBar(
                    background: PropertyImageGalleryWidget(
                      images: images,
                      propertyName: propertyData['name'] as String,
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      PropertyHeaderWidget(
                        propertyName: propertyData['name'] as String,
                        rating: (propertyData['rating'] as num).toDouble(),
                        reviewCount: propertyData['reviewCount'] as int,
                        location: propertyData['location'] as String,
                        isWishlisted: _isWishlisted,
                        onWishlistTap: _onWishlistTap,
                        onShareTap: _onShareTap,
                      ),
                      Divider(
                        color: AppTheme.lightTheme.colorScheme.outline
                            .withValues(alpha: 0.3),
                        thickness: 1,
                      ),
                      AmenitiesChipsWidget(amenities: amenities),
                      Divider(
                        color: AppTheme.lightTheme.colorScheme.outline
                            .withValues(alpha: 0.3),
                        thickness: 1,
                      ),
                      PropertyDescriptionWidget(
                        description: propertyData['description'] as String,
                      ),
                      Divider(
                        color: AppTheme.lightTheme.colorScheme.outline
                            .withValues(alpha: 0.3),
                        thickness: 1,
                      ),
                      RoomTypesWidget(
                        roomTypes: roomTypes,
                        onRoomSelect: _onRoomSelect,
                      ),
                      Divider(
                        color: AppTheme.lightTheme.colorScheme.outline
                            .withValues(alpha: 0.3),
                        thickness: 1,
                      ),
                      GuestReviewsWidget(
                        overallRating:
                            (propertyData['overallRating'] as num).toDouble(),
                        totalReviews: propertyData['totalReviews'] as int,
                        ratingBreakdown: ratingBreakdown,
                        recentReviews: recentReviews,
                      ),
                      Divider(
                        color: AppTheme.lightTheme.colorScheme.outline
                            .withValues(alpha: 0.3),
                        thickness: 1,
                      ),
                      LocationMapWidget(
                        latitude: (propertyData['latitude'] as num).toDouble(),
                        longitude:
                            (propertyData['longitude'] as num).toDouble(),
                        propertyName: propertyData['name'] as String,
                        nearbyAttractions: nearbyAttractions,
                      ),
                      Divider(
                        color: AppTheme.lightTheme.colorScheme.outline
                            .withValues(alpha: 0.3),
                        thickness: 1,
                      ),
                      CancellationPolicyWidget(
                        cancellationPolicy: cancellationPolicy,
                      ),
                      SizedBox(height: 12.h), // Space for sticky bottom bar
                    ],
                  ),
                ),
              ],
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: StickyBottomBarWidget(
                price: (roomTypes.first['price'] as num).toDouble(),
                originalPrice: roomTypes.first['originalPrice'] != null
                    ? (roomTypes.first['originalPrice'] as num).toDouble()
                    : null,
                onBookNow: _onBookNow,
                isLoading: _isBookingLoading,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
