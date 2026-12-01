import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:campuseat/main.dart';
import 'package:campuseat/home_screen.dart';
import 'package:campuseat/splash_screen.dart';
import 'package:campuseat/search_screen.dart';
import 'package:campuseat/main_shell.dart';

void main() {
  testWidgets('CampusEatApp splash screen and navigation test', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CampusEatApp());

    // Initially on splash screen
    expect(find.byType(SplashScreen), findsOneWidget);
    expect(find.text('CampusEats'), findsOneWidget);

    // Advance time past the splash duration
    await tester.pump(const Duration(milliseconds: 3000));
    await tester.pumpAndSettle();

    // Now on main shell with home screen visible
    expect(find.byType(MainShell), findsOneWidget);
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text('Good afternoon, Bashir 👋'), findsOneWidget);
  });

  testWidgets('Bottom navigation switches between Home and Search', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: MainShell()),
    );

    // Starts on Home
    expect(find.text('Good afternoon, Bashir 👋'), findsOneWidget);

    // Tap the Search item in the bottom navigation bar
    final searchNavFinder = find.descendant(
      of: find.byType(MainShell),
      matching: find.text('Search'),
    );
    await tester.tap(searchNavFinder);
    await tester.pumpAndSettle();

    // Now SearchScreen is active
    expect(find.text('Quick Search'), findsOneWidget);
    expect(find.text('Quick Discovery'), findsOneWidget);

    // Tap Home item to navigate back
    final homeNavFinder = find.descendant(
      of: find.byType(MainShell),
      matching: find.text('Home'),
    );
    await tester.tap(homeNavFinder);
    await tester.pumpAndSettle();

    // Back on Home
    expect(find.text('Good afternoon, Bashir 👋'), findsOneWidget);
  });

  testWidgets('Tapping search bar on HomeScreen switches to Search tab', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: MainShell()),
    );

    // Find and tap the search bar container on Home
    final searchBarFinder = find.text('What are you craving?');
    await tester.tap(searchBarFinder);
    await tester.pumpAndSettle();

    // Switched to SearchScreen
    expect(find.text('Quick Search'), findsOneWidget);
    expect(find.text('Chicken'), findsOneWidget);
  });

  testWidgets('SearchScreen renders correctly with results', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: SearchScreen()));

    // Verify search screen key elements
    expect(find.text('Quick Search'), findsOneWidget);
    expect(find.text('Chicken'), findsOneWidget);
    expect(find.text('Top Rated (4.5+)'), findsOneWidget);
    expect(find.text('Under 30 mins'), findsOneWidget);
    expect(find.text('Quick Discovery'), findsOneWidget);
    expect(find.text('RECENT SEARCHES'), findsOneWidget);

    // Verify restaurant results are present
    expect(find.text('Chicken Republic'), findsOneWidget);
    expect(find.text('Crispy Chooks & Fries'), findsOneWidget);
  });
}
