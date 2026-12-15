import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:guidego_app/main.dart';
import 'package:guidego_app/models/guidego_models.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('Splash screen renders and auto-advances to Login', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const GuideGoApp(
        initialScreen: AppScreen.splash,
        splashDuration: Duration(milliseconds: 200),
      ),
    );

    expect(find.text('GuideGo'), findsOneWidget);
    expect(find.text('Discover Cantilan. Explore. Experience.'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 250));
    await tester.pumpAndSettle();

    expect(find.text('Welcome Back!'), findsOneWidget);
  });

  testWidgets('End-to-end GuideGo navigation and booking flow', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const GuideGoApp(initialScreen: AppScreen.login),
    );
    await tester.pumpAndSettle();

    // Login -> Register -> back to Login -> Home
    await tester.tap(find.text('Register'));
    await tester.pumpAndSettle();
    expect(find.text('Create Your Account'), findsOneWidget);

    await tester.tap(find.text('Log In'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome Back!'), findsOneWidget);

    await tester.tap(find.text('Log In'));
    await tester.pumpAndSettle();
    expect(find.text('Explore Cantilan'), findsOneWidget);
    expect(find.text('Featured in Cantilan'), findsOneWidget);

    // Home -> Explore -> switch filter -> Destination Detail
    await tester.tap(find.text('Explore').last);
    await tester.pumpAndSettle();
    expect(find.text('Tourist Spots in Cantilan'), findsOneWidget);

    await tester.tap(find.text('Islands'));
    await tester.pumpAndSettle();
    expect(find.text('Ayoke Island'), findsOneWidget);

    await tester.tap(find.text('Ayoke Island'));
    await tester.pumpAndSettle();
    expect(find.text('About This Place'), findsOneWidget);

    // Destination -> Guides -> Guide Profile -> Booking -> Confirmation
    await tester.tap(find.text('Find a Guide for This Destination'));
    await tester.pumpAndSettle();
    expect(find.text('Local Guides in Cantilan'), findsOneWidget);
    expect(find.text('Mara Dela Cruz'), findsOneWidget);

    await tester.tap(find.text('View Profile').first);
    await tester.pumpAndSettle();
    expect(find.text('About Mara'), findsOneWidget);

    await tester.tap(find.text('Book This Guide'));
    await tester.pumpAndSettle();
    expect(find.text('Book Your Local Guide'), findsOneWidget);

    await tester.tap(find.text('Confirm Booking · ₱1,980'));
    await tester.pumpAndSettle();
    expect(find.text('Booking Confirmed!'), findsOneWidget);

    // Confirmation -> Guide Chat -> Bookings
    await tester.tap(find.text('Chat with Guide'));
    await tester.pumpAndSettle();
    expect(find.text('Mara Dela Cruz'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'See you at 8 AM!');
    await tester.tap(find.byIcon(Icons.send_rounded));
    await tester.pumpAndSettle();
    expect(find.text('See you at 8 AM!'), findsOneWidget);
  });

  testWidgets('AI Chat, Food, Activities, Map, Favorites, Profile, and Logout', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const GuideGoApp(initialScreen: AppScreen.home),
    );
    await tester.pumpAndSettle();

    // AI Chat
    await tester.tap(find.text('AI Chat'));
    await tester.pumpAndSettle();
    expect(find.text('GuideGo AI'), findsOneWidget);
    await tester.ensureVisible(find.text('What local food should I try?'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('What local food should I try?'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Surigao-style Kinilaw'), findsOneWidget);

    // Back to Home -> Activities -> Activity Detail
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Activities'));
    await tester.pumpAndSettle();
    expect(find.text('Things to Do in Cantilan'), findsOneWidget);
    await tester.tap(find.text('Ayoke Island Coastal Day'));
    await tester.pumpAndSettle();
    expect(find.text('What You’ll Experience'), findsOneWidget);

    // Back -> Back -> Home -> Food -> Food Detail
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Local Food'));
    await tester.pumpAndSettle();
    expect(find.text('Local Food in Cantilan'), findsOneWidget);
    await tester.tap(find.text('Surigao-style Kinilaw'));
    await tester.pumpAndSettle();
    expect(find.text('About the Dish'), findsOneWidget);

    // Food Detail -> Show on Map -> Map screen
    await tester.ensureVisible(find.text('Show on Map'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Show on Map'));
    await tester.pumpAndSettle();
    expect(find.text('CANTILAN TOWN'), findsOneWidget);

    // Bottom nav -> Bookings -> tabs
    await tester.tap(find.text('Bookings'));
    await tester.pumpAndSettle();
    expect(find.text('My Bookings'), findsOneWidget);
    await tester.tap(find.text('Cancelled'));
    await tester.pumpAndSettle();
    expect(find.text('No cancelled bookings'), findsOneWidget);

    // Bottom nav -> Profile -> Favorites -> back -> Logout dialog -> Login
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('My Profile'), findsOneWidget);

    await tester.tap(find.text('Favorites'));
    await tester.pumpAndSettle();
    expect(find.text('My Favorites'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Log Out'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Log Out'));
    await tester.pumpAndSettle();
    expect(find.text('Leaving already?'), findsOneWidget);

    await tester.tap(find.text('Log Out').last);
    await tester.pumpAndSettle();
    expect(find.text('Welcome Back!'), findsOneWidget);
  });
}
