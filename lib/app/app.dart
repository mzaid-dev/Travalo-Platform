
import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:travalo/app/router/app_router.dart';
import 'package:travalo/app/theme/app_theme.dart';
import 'package:travalo/app/l10n/app_localizations.dart';




class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(393, 852),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp.router(
          localizationsDelegates : AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          title: 'Travalo',
          debugShowCheckedModeBanner: false,
          routerConfig: AppRouter.router,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          // themeMode: AppTheme.darkTheme,
          builder: (context, child) {
            final platform = Theme.of(context).platform;
            final isMobile =
                platform == TargetPlatform.android ||
                platform == TargetPlatform.iOS;

            if (child == null) return const SizedBox.shrink();

            if (!kIsWeb && isMobile) {
              return child;
            }
            return DeviceFrame(
              device: Devices.ios.iPhone15ProMax,
              isFrameVisible: true,
              orientation: Orientation.portrait,
              screen: child,
            );
          },
        );
      },
    );
  }
}






