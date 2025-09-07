import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoAnimationController;
  late AnimationController _backgroundAnimationController;
  late AnimationController _loadingAnimationController;

  late Animation<double> _logoScaleAnimation;
  late Animation<double> _logoFadeAnimation;
  late Animation<Offset> _taglineSlideAnimation;
  late Animation<double> _taglineFadeAnimation;
  late Animation<double> _backgroundAnimation;
  late Animation<double> _loadingAnimation;

  bool _showTagline = false;
  bool _showLoading = false;
  String _loadingText = 'Initializing...';

  final List<String> _loadingSteps = [
    'Initializing...',
    'Checking authentication...',
    'Loading preferences...',
    'Syncing data...',
    'Preparing home screen...',
  ];

  int _currentStep = 0;

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _startSplashSequence();

    // Set status bar style
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
    );
  }

  void _setupAnimations() {
    // Logo animation controller
    _logoAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    // Background animation controller
    _backgroundAnimationController = AnimationController(
      duration: const Duration(seconds: 8),
      vsync: this,
    );

    // Loading animation controller
    _loadingAnimationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    // Logo scale animation with bounce
    _logoScaleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoAnimationController,
      curve: Curves.elasticOut,
    ));

    // Logo fade animation
    _logoFadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoAnimationController,
      curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
    ));

    // Tagline slide animation
    _taglineSlideAnimation = Tween<Offset>(
      begin: const Offset(0.0, 1.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _logoAnimationController,
      curve: const Interval(0.4, 1.0, curve: Curves.easeOut),
    ));

    // Tagline fade animation
    _taglineFadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoAnimationController,
      curve: const Interval(0.6, 1.0, curve: Curves.easeOut),
    ));

    // Background gradient animation
    _backgroundAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _backgroundAnimationController,
      curve: Curves.linear,
    ));

    // Loading animation
    _loadingAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _loadingAnimationController,
      curve: Curves.easeInOut,
    ));

    // Start background animation
    _backgroundAnimationController.repeat();
    _loadingAnimationController.repeat();
  }

  Future<void> _startSplashSequence() async {
    try {
      // Start logo animation
      _logoAnimationController.forward();

      // Wait for logo animation to complete
      await Future.delayed(const Duration(milliseconds: 800));

      // Show tagline
      setState(() {
        _showTagline = true;
      });

      // Wait for tagline to appear
      await Future.delayed(const Duration(milliseconds: 800));

      // Show loading indicator
      setState(() {
        _showLoading = true;
      });

      // Simulate loading steps
      await _performLoadingSteps();

      // Navigate to next screen
      _navigateToNext();
    } catch (error) {
      // Handle any errors during initialization
      _showErrorAndRetry();
    }
  }

  Future<void> _performLoadingSteps() async {
    for (int i = 0; i < _loadingSteps.length; i++) {
      setState(() {
        _currentStep = i;
        _loadingText = _loadingSteps[i];
      });

      // Simulate loading time for each step
      await Future.delayed(Duration(
        milliseconds: i == _loadingSteps.length - 1 ? 800 : 600,
      ));
    }
  }

  void _navigateToNext() {
    // Smooth transition to home screen
    Navigator.pushReplacementNamed(
      context,
      AppRoutes.homeSearch,
    );
  }

  void _showErrorAndRetry() {
    setState(() {
      _loadingText = 'Connection issues. Tap to retry.';
    });
  }

  @override
  void dispose() {
    _logoAnimationController.dispose();
    _backgroundAnimationController.dispose();
    _loadingAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: _backgroundAnimation,
        builder: (context, child) {
          return Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppTheme.primaryLight,
                  AppTheme.primaryDark,
                  AppTheme.accentLight,
                ],
                stops: [
                  0.0,
                  0.5 + (_backgroundAnimation.value * 0.3),
                  1.0,
                ],
              ),
            ),
            child: Stack(
              children: [
                // Animated geometric patterns
                _buildBackgroundPatterns(),

                // Main content
                SafeArea(
                  child: Column(
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Logo section
                            _buildLogoSection(),

                            SizedBox(height: 6.h),

                            // Tagline section
                            if (_showTagline) _buildTaglineSection(),
                          ],
                        ),
                      ),

                      // Loading section
                      _buildLoadingSection(),

                      SizedBox(height: 6.h),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildBackgroundPatterns() {
    return AnimatedBuilder(
      animation: _backgroundAnimation,
      builder: (context, child) {
        return Stack(
          children: [
            // Floating circles
            Positioned(
              top: 10.h + (20 * _backgroundAnimation.value),
              right: -10.w + (15 * _backgroundAnimation.value),
              child: Container(
                width: 30.w,
                height: 30.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withAlpha(26),
                ),
              ),
            ),

            Positioned(
              bottom: 15.h - (25 * _backgroundAnimation.value),
              left: -15.w + (20 * _backgroundAnimation.value),
              child: Container(
                width: 40.w,
                height: 40.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withAlpha(13),
                ),
              ),
            ),

            // Geometric shapes
            Positioned(
              top: 25.h + (10 * _backgroundAnimation.value),
              left: 5.w - (5 * _backgroundAnimation.value),
              child: Transform.rotate(
                angle: _backgroundAnimation.value * 6.28,
                child: Container(
                  width: 8.w,
                  height: 8.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color: Colors.white.withAlpha(38),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildLogoSection() {
    return AnimatedBuilder(
      animation: _logoAnimationController,
      builder: (context, child) {
        return Column(
          children: [
            // Logo with animation
            Transform.scale(
              scale: _logoScaleAnimation.value,
              child: FadeTransition(
                opacity: _logoFadeAnimation,
                child: Container(
                  width: 35.w,
                  height: 35.w,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withAlpha(51),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      'assets/images/img_app_logo.svg',
                      width: 20.w,
                      height: 20.w,
                      colorFilter: ColorFilter.mode(
                        AppTheme.primaryLight,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(height: 4.h),

            // App name
            FadeTransition(
              opacity: _logoFadeAnimation,
              child: Text(
                'RabbitStay',
                style: AppTheme.lightTheme.textTheme.displaySmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                  shadows: [
                    Shadow(
                      color: Colors.black.withAlpha(77),
                      offset: const Offset(0, 2),
                      blurRadius: 4,
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildTaglineSection() {
    return SlideTransition(
      position: _taglineSlideAnimation,
      child: FadeTransition(
        opacity: _taglineFadeAnimation,
        child: Column(
          children: [
            Text(
              'Your Perfect Stay Awaits',
              style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                color: Colors.white.withAlpha(230),
                fontWeight: FontWeight.w500,
                letterSpacing: 0.8,
                shadows: [
                  Shadow(
                    color: Colors.black.withAlpha(51),
                    offset: const Offset(0, 1),
                    blurRadius: 2,
                  ),
                ],
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 1.h),
            Text(
              'Discover. Book. Experience.',
              style: AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
                color: Colors.white.withAlpha(204),
                fontWeight: FontWeight.w400,
                letterSpacing: 1.2,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingSection() {
    if (!_showLoading) {
      return SizedBox(height: 8.h);
    }

    return Column(
      children: [
        // Loading indicator
        AnimatedBuilder(
          animation: _loadingAnimation,
          builder: (context, child) {
            return Container(
              width: 60.w,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white.withAlpha(77),
                borderRadius: BorderRadius.circular(2),
              ),
              child: Stack(
                children: [
                  // Progress bar background
                  Container(
                    width: double.infinity,
                    height: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white.withAlpha(51),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),

                  // Progress bar fill
                  FractionallySizedBox(
                    widthFactor: (_currentStep + 1) / _loadingSteps.length,
                    child: Container(
                      height: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),

                  // Animated shimmer effect
                  Positioned(
                    left: -30,
                    child: Transform.translate(
                      offset: Offset(60.w * _loadingAnimation.value, 0),
                      child: Container(
                        width: 30,
                        height: double.infinity,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.transparent,
                              Colors.white.withAlpha(128),
                              Colors.transparent,
                            ],
                          ),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),

        SizedBox(height: 3.h),

        // Loading text
        GestureDetector(
          onTap: _loadingText.contains('retry') ? _startSplashSequence : null,
          child: Text(
            _loadingText,
            style: AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
              color: Colors.white.withAlpha(204),
              fontWeight: FontWeight.w400,
              letterSpacing: 0.5,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
