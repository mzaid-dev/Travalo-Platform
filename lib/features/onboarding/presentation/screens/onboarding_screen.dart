import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:travalo/app/router/app_routes.dart';
import 'package:travalo/app/theme/app_colors.dart';
import 'package:travalo/app/theme/app_text_styles.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingData> _pages = [
    OnboardingData(
      title: 'Find Transport Easily',
      body: 'Travalo shows you nearby transport points so you never feel lost in a new city',
      image: 'assets/images/autonomous-public-transport-abstract-concept-illustration.png',
      imageScale: 1.0,
      imageTop: 120.h,
    ),
    OnboardingData(
      title: 'Plan Smarter Routes',
      body: 'Compare different modes with live fare and time estimates. Travel your way.',
      image: 'assets/images/travel-guide-mobile-app-illustration.png',
      imageScale: 1.0,
      imageTop: 144.h,
    ),
    OnboardingData(
      title: 'Stay Informed On the Go',
      body: 'Track your ride in real-time and get alerts about delays or disruptions.',
      image: 'assets/images/set-quick-efficient-pickup-service-abstract-concept.png',
      imageScale: 1.0,
      imageTop: 123.h,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      body: Stack(
        children: [
          // Background Card matching Figma opacity & shadow
          SafeArea(
            child: Padding(
              padding: EdgeInsets.fromLTRB(12.w, 13.h, 12.w, 58.h),
              child: Container(
                width: double.infinity,
                height: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.background.withValues(alpha: 0.8),
                  borderRadius: BorderRadius.circular(20.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.25),
                      offset: const Offset(0, 4),
                      blurRadius: 4.r,
                      spreadRadius: 1.r,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Top Bar (Skip + Indicators)
                    Padding(
                      padding: EdgeInsets.fromLTRB(20.w, 10.h, 20.w, 0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildPageIndicator(),
                          GestureDetector(
                            onTap: () => context.goNamed(AppRoutes.auth.name),
                            child: Text(
                              'Skip',
                              style: AppTextStyles.skipButton.copyWith(
                                color: AppColors.secondary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    // Page Content
                    Expanded(
                      child: PageView.builder(
                        controller: _pageController,
                        itemCount: _pages.length,
                        onPageChanged: (index) => setState(() => _currentPage = index),
                        itemBuilder: (context, index) {
                          return _OnboardingPage(data: _pages[index]);
                        },
                      ),
                    ),

                    // Navigation Footer
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 20.h),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Back Button (hidden on first page)
                          if (_currentPage > 0)
                            GestureDetector(
                              onTap: () => _pageController.previousPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              ),
                              child: Container(
                                width: 47.w,
                                height: 27.h,
                                decoration: BoxDecoration(
                                  color: AppColors.background80,
                                  border: Border.all(color: AppColors.primary, width: 2),
                                  borderRadius: BorderRadius.circular(20.r),
                                ),
                                child: Icon(Icons.keyboard_double_arrow_left, 
                                  size: 20.sp, color: AppColors.primary),
                              ),
                            )
                          else
                            const SizedBox.shrink(),

                          // Next / Get Started Button
                          GestureDetector(
                            onTap: () {
                              if (_currentPage < _pages.length - 1) {
                                _pageController.nextPage(
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeInOut,
                                );
                              } else {
                                context.goNamed(AppRoutes.auth.name);
                              }
                            },
                            child: _currentPage == _pages.length - 1
                              ? Container(
                                  padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 5.h),
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                  child: Text(
                                    'Get Started',
                                    style: AppTextStyles.buttonLarge.copyWith(
                                      color: AppColors.background,
                                      fontSize: 16.sp,
                                    ),
                                  ),
                                )
                              : Container(
                                  width: 47.w,
                                  height: 27.h,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    borderRadius: BorderRadius.circular(20.r),
                                  ),
                                  child: Icon(Icons.keyboard_double_arrow_right, 
                                    size: 20.sp, color: AppColors.background),
                                ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPageIndicator() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(_pages.length, (index) {
        return Container(
          margin: EdgeInsets.only(right: 6.w),
          width: _currentPage == index ? 36.w : 10.w,
          height: 10.h,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(5.r),
          ),
        );
      }),
    );
  }
}

class OnboardingData {
  final String title;
  final String body;
  final String image;
  final double imageScale;
  final double imageTop;

  OnboardingData({
    required this.title,
    required this.body,
    required this.image,
    required this.imageScale,
    required this.imageTop,
  });
}

class _OnboardingPage extends StatelessWidget {
  final OnboardingData data;

  const _OnboardingPage({required this.data});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 20.h),
        // Image with Error Builder
        SizedBox(
          height: 380.h,
          width: double.infinity,
          child: Image.asset(
            data.image,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) => Center(
              child: Icon(
                Icons.image_not_supported_outlined,
                size: 150.sp,
                color: AppColors.secondary.withValues(alpha: 0.5),
              ),
            ),
          ),
        ),
        SizedBox(height: 30.h),
        // Title
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 45.w),
          child: Text(
            data.title,
            textAlign: TextAlign.left,
            style: AppTextStyles.onboardingTitle.copyWith(
              color: AppColors.primary,
            ),
          ),
        ),
        SizedBox(height: 12.h),
        // Body
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 45.w),
          child: Text(
            data.body,
            textAlign: TextAlign.left,
            style: AppTextStyles.onboardingBody.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ),
      ],
    );
  }
}
