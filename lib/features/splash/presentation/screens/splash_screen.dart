import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:travalo/app/router/app_routes.dart';
import 'package:travalo/app/theme/app_assets.dart';
import 'package:travalo/app/theme/app_colors.dart';
import 'package:travalo/app/theme/app_text_styles.dart';
import '../widgets/glow_circles.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;


  late Animation<double> _scaleAnim;
  late Animation<double> _titleOpacity;
  late Animation<Offset> _subtitleSlide;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _scaleAnim = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutBack,
      ),
    );

    _titleOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeIn,
      ),
    );


    _subtitleSlide = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOut,
      ),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        Future.delayed(const Duration(milliseconds: 300), () {
          if (mounted) _controller.forward();
        });
      }
    });
    
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Stack(
        children: [
          Positioned(
            left: -31.w,
            top: -141.h,
            child: GlowCircle(
              size: 360.w,
              color: AppColors.secondary.withValues(alpha: 0.5),
              blur: 25.r,
            ),
          ),
          Positioned(
            left: 159.w,
            top: 692.h,
            child: GlowCircle(
              size: 300.w,
              color: AppColors.secondary.withValues(alpha: 0.5),
              blur: 25.r,
            ),
          ),
          Positioned(
            left: 131.w,
            top: 348.h,
            child: ScaleTransition(
              scale: _scaleAnim,
              child: SizedBox(
                width: 132.w,
                height: 168.h,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Transform.translate(
                      offset: const Offset(0, 4), // Figma Y offset
                      child: ImageFiltered(
                        imageFilter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                        child: ColorFiltered(
                          colorFilter: ColorFilter.mode(
                            AppColors.background,
                            BlendMode.srcATop,
                          ),
                          child: Image.asset(AppAssets.logo),
                        ),
                      ),
                    ),
                    Image.asset(
                      AppAssets.logo,
                      fit: BoxFit.fitHeight,
                      errorBuilder: (context, error, stackTrace) => Icon(
                        Icons.location_on_outlined,
                        size: 120.sp,
                        color: AppColors.accent,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            left: 124.w,
            top: 516.h,
            child: FadeTransition(
              opacity: _titleOpacity,
              child: Text(
                'TRAVALO',
                style: AppTextStyles.splashTitle.copyWith(
                  color: AppColors.accent,
                ),
              ),
            ),
          ),

          Positioned(
            left: 81.w,
            top: 553.h,
            child: SlideTransition(
              position: _subtitleSlide,
              child: FadeTransition(
                opacity: _titleOpacity,
                child: Text(
                  'Navigate unfamiliar places with ease',
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.splashTagline.copyWith(
                    color: AppColors.background,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
