import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:sabil_life/app.dart';
import 'package:sabil_life/core/router/app_router.dart';
import 'package:sabil_life/main.dart' as app;

/// App Store screenshots against live data. Run with `make screenshots`.
void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  // Network images and lists need real time to load; pumpAndSettle would
  // never settle while spinners run.
  Future<void> wait(WidgetTester tester, [int seconds = 10]) async {
    for (var i = 0; i < seconds * 4; i++) {
      await tester.pump(const Duration(milliseconds: 250));
    }
  }

  testWidgets('capture store screenshots', (tester) async {
    await app.main();
    await wait(tester, 15);

    final container = ProviderScope.containerOf(
      tester.element(find.byType(SabilLifeApp)),
    );
    final router = container.read(routerProvider);

    const shots = {
      '01_home': '/',
      '02_schools': '/category/schools',
      '03_school_detail': '/listing/c5f5115c-5423-56ec-b886-93da0400f702',
      '04_entertainment': '/category/entertainment',
      '05_venue_detail': '/listing/3369f018-8e01-5b79-aeb9-d8bc456f9312',
    };
    for (final MapEntry(key: name, value: path) in shots.entries) {
      router.go(path);
      await wait(tester);
      if (name == '01_home') {
        router.go('/category/schools');
        await wait(tester);
        router.go(path);
        await wait(tester);
      }
      // Live API can be slow: wait (max 30s) until no spinner is left.
      for (
        var i = 0;
        i < 60 && find.byType(CircularProgressIndicator).evaluate().isNotEmpty;
        i++
      ) {
        await tester.pump(const Duration(milliseconds: 500));
      }
      await wait(tester, 3);
      await binding.takeScreenshot(name);
    }
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
