import 'package:flutter/material.dart';
import '../presentation/booking_flow_screen/booking_flow_screen.dart';
import '../presentation/search_results_screen/search_results_screen.dart';
import '../presentation/home_search_screen/home_search_screen.dart';
import '../presentation/property_details_screen/property_details_screen.dart';
import '../presentation/profile_screen/profile_screen.dart';
import '../presentation/trips_screen/trips_screen.dart';
import '../presentation/wishlist_screen/wishlist_screen.dart';
import '../presentation/splash_screen/splash_screen.dart';

class AppRoutes {
  // TODO: Add your routes here
  static const String initial = '/';
  static const String splashScreen = '/splash-screen';
  static const String wishlistScreen = '/wishlist-screen';
  static const String bookingFlow = '/booking-flow-screen';
  static const String searchResults = '/search-results-screen';
  static const String homeSearch = '/home-search-screen';
  static const String propertyDetails = '/property-details-screen';
  static const String profile = '/profile-screen';
  static const String trips = '/trips-screen';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const SplashScreen(),
    splashScreen: (context) => const SplashScreen(),
    wishlistScreen: (context) => const WishlistScreen(),
    bookingFlow: (context) => const BookingFlowScreen(),
    searchResults: (context) => const SearchResultsScreen(),
    homeSearch: (context) => const HomeSearchScreen(),
    propertyDetails: (context) => const PropertyDetailsScreen(),
    profile: (context) => const ProfileScreen(),
    trips: (context) => const TripsScreen(),
    // TODO: Add your other routes here
  };
}
