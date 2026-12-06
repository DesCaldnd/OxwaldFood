// ignore: deprecated_member_use
import 'package:flutter/material.dart' as flutter;
import 'package:flutter_test/flutter_test.dart';
import 'package:oxwald_design/oxwald_design.dart' as design;

import 'package:oxwaldfood/core/theme/oxwald_theme.dart';

import 'support/golden_path.dart';

void main() {
  test('compatibility theme keeps Food colors and uses the food accent', () {
    final appTheme = OxwaldTheme.darkTheme();
    final designTheme = OxwaldTheme.designTheme();
    final colors = designTheme.extension<design.OxwaldColors>()!;
    final accent = designTheme.extension<design.OxwaldAccentTheme>()!;

    expect(appTheme.scaffoldBackgroundColor, OxwaldColors.background);
    expect(appTheme.colorScheme.primary, OxwaldColors.primaryViolet);
    expect(designTheme.scaffoldBackgroundColor, OxwaldColors.background);
    expect(colors.surface1, OxwaldColors.surface);
    expect(colors.surface2, OxwaldColors.surfaceElevated);
    expect(colors.divider, OxwaldColors.borderViolet);
    expect(colors.textPrimary, OxwaldColors.textPrimary);
    expect(accent.accent, design.OxwaldAccents.food.accent);
  });

  for (final size in [
    const flutter.Size(390, 844),
    const flutter.Size(320, 760),
  ]) {
    testWidgets('OxwaldDesign components at ${size.width.toInt()} px', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = size;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        flutter.MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: OxwaldTheme.designTheme(),
          home: const design.OxwaldScaffold(
            destinations: [],
            selectedIndex: 0,
            onDestinationSelected: _ignoreSelection,
            showBgGlow: false,
            body: flutter.SafeArea(
              child: flutter.SingleChildScrollView(
                padding: flutter.EdgeInsets.all(16),
                child: flutter.Column(
                  crossAxisAlignment: flutter.CrossAxisAlignment.stretch,
                  children: [
                    design.OxwaldCard(
                      padding: flutter.EdgeInsets.all(14),
                      child: flutter.Text('Запасы и сроки годности'),
                    ),
                    flutter.SizedBox(height: 12),
                    design.OxwaldGroupedList(
                      children: [
                        design.OxwaldListTile(
                          title: 'Холодильник',
                          subtitle: 'Сроки и уведомления',
                          leading: flutter.Icon(flutter.Icons.kitchen_rounded),
                        ),
                        design.OxwaldListTile(
                          title: 'Настройки',
                          showChevron: true,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      await expectLater(
        find.byType(flutter.MaterialApp),
        matchesGoldenFile(goldenPath('components_${size.width.toInt()}')),
      );
    });
  }

  testWidgets('adaptive modal remains available at compact width', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const flutter.Size(390, 844);
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      flutter.MaterialApp(
        theme: OxwaldTheme.designTheme(),
        home: flutter.Scaffold(
          body: flutter.Builder(
            builder: (context) => flutter.FilledButton(
              onPressed: () => design.OxwaldAdaptiveModal.show<void>(
                context: context,
                title: 'Совместимый диалог',
                builder: (_) => const flutter.Text('Содержимое'),
              ),
              child: const flutter.Text('Открыть'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Открыть'));
    await tester.pumpAndSettle();
    expect(find.text('Совместимый диалог'), findsOneWidget);
    expect(find.text('Содержимое'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

void _ignoreSelection(int _) {}
