import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/bottom_navigation_widget.dart';
import './widgets/profile_header_widget.dart';
import './widgets/profile_section_widget.dart';
import './widgets/theme_toggle_widget.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isDarkMode = false;
  int _currentNavIndex = 5; // Profile tab is active

  // Mock user data
  final Map<String, dynamic> _userData = {
    "id": 1,
    "name": "Sarah Johnson",
    "email": "sarah.johnson@email.com",
    "avatar":
        "https://images.unsplash.com/photo-1494790108755-2616b612b786?fm=jpg&q=60&w=400&ixlib=rb-4.0.3",
    "profileCompletion": 85,
    "memberSince": "2023",
    "totalBookings": 12,
    "savedProperties": 8,
  };

  // Mock payment methods data
  final List<Map<String, dynamic>> _paymentMethods = [
    {
      "id": 1,
      "type": "Visa",
      "lastFour": "4532",
      "expiryMonth": "12",
      "expiryYear": "26",
      "isDefault": true,
    },
    {
      "id": 2,
      "type": "Mastercard",
      "lastFour": "8901",
      "expiryMonth": "08",
      "expiryYear": "25",
      "isDefault": false,
    },
  ];

  void _handleThemeToggle(bool isDark) {
    setState(() {
      _isDarkMode = isDark;
    });
    // Here you would typically save the theme preference
  }

  void _handleNavigation(int index) {
    setState(() {
      _currentNavIndex = index;
    });
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'Logout',
            style: AppTheme.lightTheme.textTheme.titleLarge,
          ),
          content: Text(
            'Are you sure you want to logout from your account?',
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
                // Handle logout logic here
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/home-search-screen',
                  (route) => false,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.errorLight,
              ),
              child: const Text('Logout'),
            ),
          ],
        );
      },
    );
  }

  List<ProfileMenuItem> _buildAccountItems() {
    return [
      ProfileMenuItem(
        title: 'Personal Information',
        iconName: 'person_outline',
        subtitle: 'Update your profile details',
        onTap: () {
          // Navigate to personal info screen
        },
      ),
      ProfileMenuItem(
        title: 'Payment Methods',
        iconName: 'payment',
        subtitle: '${_paymentMethods.length} cards saved',
        onTap: () {
          // Navigate to payment methods screen
        },
      ),
      ProfileMenuItem(
        title: 'Notifications',
        iconName: 'notifications_outlined',
        subtitle: 'Manage your notification preferences',
        onTap: () {
          // Navigate to notification settings
        },
      ),
      ProfileMenuItem(
        title: 'Security',
        iconName: 'security',
        subtitle: 'Password and biometric settings',
        onTap: () {
          // Navigate to security settings
        },
      ),
    ];
  }

  List<ProfileMenuItem> _buildPreferenceItems() {
    return [
      ProfileMenuItem(
        title: 'Dark Mode',
        iconName: _isDarkMode ? 'dark_mode' : 'light_mode',
        trailing: ThemeToggleWidget(
          isDarkMode: _isDarkMode,
          onChanged: _handleThemeToggle,
        ),
        showDisclosure: false,
      ),
      ProfileMenuItem(
        title: 'Language',
        iconName: 'language',
        subtitle: 'English (US)',
        onTap: () {
          // Navigate to language settings
        },
      ),
      ProfileMenuItem(
        title: 'Currency',
        iconName: 'attach_money',
        subtitle: 'USD (\$)',
        onTap: () {
          // Navigate to currency settings
        },
      ),
      ProfileMenuItem(
        title: 'Location Services',
        iconName: 'location_on_outlined',
        subtitle: 'Manage location permissions',
        onTap: () {
          // Navigate to location settings
        },
      ),
    ];
  }

  List<ProfileMenuItem> _buildSupportItems() {
    return [
      ProfileMenuItem(
        title: 'Help Center',
        iconName: 'help_outline',
        subtitle: 'FAQs and support articles',
        onTap: () {
          // Navigate to help center
        },
      ),
      ProfileMenuItem(
        title: 'Contact Us',
        iconName: 'chat_outlined',
        subtitle: '24/7 customer support',
        onTap: () {
          // Open chat or contact form
        },
      ),
      ProfileMenuItem(
        title: 'Report an Issue',
        iconName: 'bug_report_outlined',
        subtitle: 'Help us improve the app',
        onTap: () {
          // Navigate to issue reporting
        },
      ),
      ProfileMenuItem(
        title: 'Rate RabbitStay',
        iconName: 'star_outline',
        subtitle: 'Share your experience',
        onTap: () {
          // Open app store rating
        },
      ),
    ];
  }

  List<ProfileMenuItem> _buildLegalItems() {
    return [
      ProfileMenuItem(
        title: 'Privacy Policy',
        iconName: 'privacy_tip_outlined',
        onTap: () {
          // Navigate to privacy policy
        },
      ),
      ProfileMenuItem(
        title: 'Terms of Service',
        iconName: 'description_outlined',
        onTap: () {
          // Navigate to terms of service
        },
      ),
      ProfileMenuItem(
        title: 'Cookie Policy',
        iconName: 'cookie_outlined',
        onTap: () {
          // Navigate to cookie policy
        },
      ),
      ProfileMenuItem(
        title: 'Licenses',
        iconName: 'info_outline',
        onTap: () {
          // Show open source licenses
        },
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      appBar: AppBar(
        title: Text(
          'Profile',
          style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: AppTheme.backgroundLight,
        actions: [
          IconButton(
            onPressed: () {
              // Navigate to settings
            },
            icon: CustomIconWidget(
              iconName: 'settings',
              color: AppTheme.textPrimaryLight,
              size: 24,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 4.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 2.h),

            // Profile Header
            ProfileHeaderWidget(
              userName: _userData["name"] as String,
              userEmail: _userData["email"] as String,
              avatarUrl: _userData["avatar"] as String,
              profileCompletion: _userData["profileCompletion"] as int,
            ),

            SizedBox(height: 3.h),

            // Account Settings Section
            ProfileSectionWidget(
              title: 'Account Settings',
              items: _buildAccountItems(),
            ),

            // App Preferences Section
            ProfileSectionWidget(
              title: 'App Preferences',
              items: _buildPreferenceItems(),
            ),

            // Support Section
            ProfileSectionWidget(
              title: 'Support',
              items: _buildSupportItems(),
            ),

            // Legal Section
            ProfileSectionWidget(
              title: 'Legal',
              items: _buildLegalItems(),
            ),

            // App Version and Logout
            Container(
              width: double.infinity,
              margin: EdgeInsets.only(bottom: 3.h),
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.colorScheme.surface,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.shadowLight,
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    'RabbitStay v1.0.0',
                    style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                      color: AppTheme.textSecondaryLight,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _showLogoutDialog,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.errorLight,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: 2.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomIconWidget(
                            iconName: 'logout',
                            color: Colors.white,
                            size: 20,
                          ),
                          SizedBox(width: 2.w),
                          Text(
                            'Logout',
                            style: AppTheme.lightTheme.textTheme.labelLarge
                                ?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 10.h), // Space for bottom navigation
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationWidget(
        currentIndex: _currentNavIndex,
        onTap: _handleNavigation,
      ),
    );
  }
}
