import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('browses films and filters explore results', (tester) async {
    await tester.pumpWidget(const CinemaApp());

    expect(find.text('NOIR'), findsOneWidget);
    expect(find.text('Trending now'), findsOneWidget);

    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();
    expect(find.text('Find your next\nfavorite film.'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Oppenheimer');
    await tester.pumpAndSettle();
    expect(find.text('Oppenheimer'), findsNWidgets(2));
    expect(find.text('Interstellar'), findsNothing);
  });

  testWidgets('adds a film to the watchlist from its details', (tester) async {
    await tester.pumpWidget(const CinemaApp());

    await tester.tap(find.text('Explore film'));
    await tester.pumpAndSettle();
    expect(find.text('CINEMA SPOTLIGHT'), findsOneWidget);
    await tester.tap(find.text('My list').last);
    await tester.pumpAndSettle();

    await tester.tap(find.text('My list').first);
    await tester.pumpAndSettle();
    expect(find.text('1 film saved for later'), findsOneWidget);
    expect(find.text('Dune: Part Two'), findsOneWidget);
  });

  testWidgets('opens the selected movie trailer', (tester) async {
    const channel = MethodChannel('plugins.flutter.io/url_launcher');
    String? openedUrl;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (
      call,
    ) async {
      if (call.method == 'launch') {
        openedUrl = (call.arguments as Map<Object?, Object?>)['url'] as String;
        return true;
      }
      return null;
    });

    await tester.pumpWidget(const CinemaApp());
    await tester.tap(find.text('Explore film'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Watch trailer'));
    await tester.pumpAndSettle();

    expect(openedUrl, 'https://www.youtube.com/watch?v=Way9Dexny3w');
    expect(find.text('CINEMA SPOTLIGHT'), findsNothing);
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      channel,
      null,
    );
  });

  testWidgets('opens booking page and confirms selected seats', (tester) async {
    await tester.pumpWidget(const CinemaApp());

    await tester.tap(find.text('Explore film'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Book tickets'));
    await tester.pumpAndSettle();

    expect(find.text('Book tickets'), findsOneWidget);
    expect(find.text('Dune: Part Two'), findsOneWidget);
    expect(find.text('Rs. 700 / ticket'), findsOneWidget);
    await tester.ensureVisible(find.text('Rs. 1,000 / ticket'));
    await tester.pumpAndSettle();
    expect(find.text('Rs. 1,000 / ticket'), findsOneWidget);
    await tester.ensureVisible(find.text('Rs. 1,300 / ticket'));
    await tester.pumpAndSettle();
    expect(find.text('Rs. 1,300 / ticket'), findsOneWidget);

    await tester.tap(find.byKey(const Key('seat-A1')));
    await tester.tap(find.byKey(const Key('seat-C1')));
    await tester.tap(find.byKey(const Key('seat-F1')));
    await tester.pumpAndSettle();
    expect(find.text('Rs. 3,000'), findsOneWidget);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('Checkout'), findsOneWidget);
    await tester.tap(find.text('Pay Rs. 3,000'));
    await tester.pumpAndSettle();
    expect(find.text('Enter your name'), findsOneWidget);

    await tester.enterText(find.byKey(const Key('checkout-name')), 'Ali Khan');
    await tester.enterText(
      find.byKey(const Key('checkout-email')),
      'ali@example.com',
    );
    await tester.enterText(
      find.byKey(const Key('checkout-address')),
      '123 Main Street, Lahore',
    );
    await tester.enterText(
      find.byKey(const Key('checkout-card-number')),
      '4242424242424242',
    );
    await tester.enterText(find.byKey(const Key('checkout-expiry')), '12/29');
    await tester.enterText(find.byKey(const Key('checkout-cvv')), '123');
    tester.binding.focusManager.primaryFocus?.unfocus();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pay Rs. 3,000'));
    await tester.pumpAndSettle();

    expect(find.text('Booking confirmed'), findsOneWidget);
    expect(find.textContaining('no actual charge was made'), findsOneWidget);
  });

  testWidgets('rates a film and adds it to watched movies', (tester) async {
    await tester.pumpWidget(const CinemaApp());
    await tester.tap(find.text('Explore film'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Rate 4 stars'));
    await tester.pumpAndSettle();
    expect(find.text('4 / 5'), findsOneWidget);

    await tester.tap(find.text('Mark as watched'));
    await tester.pumpAndSettle();
    expect(find.text('Remove from watched'), findsOneWidget);

    Navigator.of(tester.element(find.text('CINEMA SPOTLIGHT'))).pop();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Watched'));
    await tester.pumpAndSettle();
    expect(find.text('1 film watched'), findsOneWidget);
    expect(find.text('Dune: Part Two'), findsOneWidget);
  });

  testWidgets('sorts Explore films by release date', (tester) async {
    await tester.pumpWidget(const CinemaApp());
    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Sort movies'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Newest'));
    await tester.pumpAndSettle();

    expect(find.text('Spider-Man: Across the Spider-Verse'), findsOneWidget);
    expect(find.text('Newest'), findsOneWidget);
  });

  testWidgets('registers and signs out from the profile', (tester) async {
    await tester.pumpWidget(const CinemaApp());

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Login / Register'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Register').first);
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Full name'),
      'Ali Khan',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email'),
      'ali@example.com',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Password'),
      'secret123',
    );
    await tester.tap(find.text('Create account').last);
    await tester.pumpAndSettle();

    expect(find.text('Ali Khan'), findsOneWidget);
    expect(find.text('ali@example.com'), findsOneWidget);

    await tester.tap(find.text('Sign out'));
    await tester.pumpAndSettle();
    expect(find.text('Cinema lover'), findsOneWidget);
  });

  testWidgets('shows login page from the home top bar', (tester) async {
    await tester.pumpWidget(const CinemaApp());

    expect(find.text('LOGIN'), findsOneWidget);
    await tester.tap(find.text('LOGIN'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Register'), findsWidgets);
  });
}
