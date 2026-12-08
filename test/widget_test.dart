import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_portfolio/app.dart';
import 'package:my_portfolio/core/theme/app_palette.dart';
import 'package:my_portfolio/data/models/app_section.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  Future<void> pumpAtSize(WidgetTester tester, Size size) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const PortfolioApp());
    await tester.pump(const Duration(seconds: 2));
  }

  for (final (name, size) in [
    ('mobile', const Size(390, 844)),
    ('tablet', const Size(820, 1180)),
    ('desktop', const Size(1440, 900)),
  ]) {
    testWidgets('renders without layout errors on $name', (tester) async {
      await pumpAtSize(tester, size);
      expect(find.text("Hi, I'm"), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('desktop shows nav links, mobile shows menu', (tester) async {
    await pumpAtSize(tester, const Size(1440, 900));
    expect(find.text(AppSection.projects.label), findsWidgets);
    expect(find.byIcon(Icons.menu_rounded), findsNothing);

    await pumpAtSize(tester, const Size(390, 844));
    expect(find.byIcon(Icons.menu_rounded), findsOneWidget);
  });

  for (final (brightness, palette) in [
    (Brightness.light, AppPalette.light),
    (Brightness.dark, AppPalette.dark),
  ]) {
    testWidgets('follows system ${brightness.name} mode', (tester) async {
      tester.platformDispatcher.platformBrightnessTestValue = brightness;
      addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);

      await pumpAtSize(tester, const Size(1440, 900));

      final context = tester.element(find.byType(Scaffold).first);
      expect(Theme.of(context).brightness, brightness);
      expect(context.colors.background, palette.background);
    });
  }
}
