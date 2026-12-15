import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'models/guidego_models.dart';
import 'screens/auth_screens.dart';
import 'screens/catalog_screens.dart';
import 'screens/chat_screens.dart';
import 'screens/explore_screens.dart';
import 'screens/guide_screens.dart';
import 'screens/home_screen.dart';
import 'screens/map_profile_screens.dart';
import 'state/app_state.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const GuideGoApp());
}

class GuideGoApp extends StatefulWidget {
  const GuideGoApp({
    super.key,
    this.initialScreen = AppScreen.splash,
    this.splashDuration = const Duration(milliseconds: 1900),
  });

  final AppScreen initialScreen;
  final Duration splashDuration;

  @override
  State<GuideGoApp> createState() => _GuideGoAppState();
}

class _GuideGoAppState extends State<GuideGoApp> {
  late final GuideGoController _controller;

  @override
  void initState() {
    super.initState();
    _controller = GuideGoController(initialScreen: widget.initialScreen);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildScreen(AppScreen screen) {
    switch (screen) {
      case AppScreen.splash:
        return SplashScreen(
          autoAdvanceDuration: widget.splashDuration,
          onFinished: () =>
              _controller.go(AppScreen.login, clearHistory: true),
        );
      case AppScreen.login:
        return LoginScreen(controller: _controller);
      case AppScreen.register:
        return RegisterScreen(controller: _controller);
      case AppScreen.home:
        return HomeScreen(controller: _controller);
      case AppScreen.explore:
        return ExploreScreen(controller: _controller);
      case AppScreen.destination:
        return DestinationDetailScreen(controller: _controller);
      case AppScreen.ai:
        return AiChatScreen(controller: _controller);
      case AppScreen.guides:
        return GuideListScreen(controller: _controller);
      case AppScreen.guide:
        return GuideProfileScreen(controller: _controller);
      case AppScreen.booking:
        return BookingScreen(controller: _controller);
      case AppScreen.confirmed:
        return ConfirmationScreen(controller: _controller);
      case AppScreen.guideChat:
        return GuideChatScreen(controller: _controller);
      case AppScreen.bookings:
        return BookingsScreen(controller: _controller);
      case AppScreen.food:
        return FoodScreen(controller: _controller);
      case AppScreen.foodDetail:
        return FoodDetailScreen(controller: _controller);
      case AppScreen.activities:
        return ActivitiesScreen(controller: _controller);
      case AppScreen.activityDetail:
        return ActivityDetailScreen(controller: _controller);
      case AppScreen.map:
        return MapScreen(controller: _controller);
      case AppScreen.favorites:
        return FavoritesScreen(controller: _controller);
      case AppScreen.profile:
        return ProfileScreen(controller: _controller);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GuideGo',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          final isDarkHero = _controller.screen == AppScreen.splash ||
              _controller.screen == AppScreen.destination ||
              _controller.screen == AppScreen.guide ||
              _controller.screen == AppScreen.foodDetail ||
              _controller.screen == AppScreen.activityDetail;

          return AnnotatedRegion<SystemUiOverlayStyle>(
            value: SystemUiOverlayStyle(
              statusBarColor: Colors.transparent,
              statusBarIconBrightness:
                  isDarkHero ? Brightness.light : Brightness.dark,
              statusBarBrightness:
                  isDarkHero ? Brightness.dark : Brightness.light,
            ),
            child: PopScope(
              canPop: !_controller.logoutOpen && !_controller.canPop,
              onPopInvokedWithResult: (didPop, _) {
                if (didPop) return;
                if (_controller.logoutOpen) {
                  _controller.setLogoutOpen(false);
                } else if (_controller.canPop) {
                  _controller.goBack(AppScreen.home);
                }
              },
              child: Stack(
                children: [
                  _buildScreen(_controller.screen),
                  if (_controller.logoutOpen)
                    LogoutDialogOverlay(
                      onCancel: () => _controller.setLogoutOpen(false),
                      onConfirm: _controller.performLogout,
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
