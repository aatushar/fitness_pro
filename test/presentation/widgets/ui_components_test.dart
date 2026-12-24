import 'dart:async';

import 'package:fitness_pro/core/layout/responsive.dart';
import 'package:fitness_pro/core/theme/AppTheme.dart';
import 'package:fitness_pro/core/theme/app_colors.dart';
import 'package:fitness_pro/core/theme/app_palette.dart';
import 'package:fitness_pro/presentation/widgets/dashboard/dashboard_cards.dart';
import 'package:fitness_pro/presentation/widgets/dashboard/dashboard_header.dart';
import 'package:fitness_pro/presentation/widgets/dashboard/dashboard_scaffold.dart';
import 'package:fitness_pro/presentation/widgets/section_title.dart';
import 'package:fitness_pro/presentation/widgets/ui/app_buttons.dart';
import 'package:fitness_pro/presentation/widgets/ui/state_views.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _host(Widget child, {Brightness brightness = Brightness.light}) =>
    MaterialApp(
      theme: AppTheme.build(brightness),
      home: Scaffold(body: Center(child: child)),
    );

void main() {
  group('PrimaryButton', () {
    testWidgets('shows a spinner and ignores taps while its action runs',
        (tester) async {
      var presses = 0;
      final done = Completer<void>();
      await tester.pumpWidget(_host(PrimaryButton(
        label: 'Save',
        onPressed: () {
          presses++;
          return done.future;
        },
      )));

      await tester.tap(find.text('Save'));
      await tester.pump();
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(tester.widget<ElevatedButton>(find.byType(ElevatedButton)).onPressed,
          isNull);

      await tester.tap(find.text('Save'), warnIfMissed: false);
      expect(presses, 1);

      done.complete();
      await tester.pump();
      expect(find.byType(CircularProgressIndicator), findsNothing);
      await tester.tap(find.text('Save'));
      expect(presses, 2);
    });

    testWidgets('is disabled without an action, and while loading',
        (tester) async {
      await tester.pumpWidget(_host(const Column(children: [
        PrimaryButton(label: 'Off', onPressed: null),
        SecondaryButton(label: 'Busy', onPressed: _noop, loading: true),
      ])));

      expect(
          tester
              .widget<ElevatedButton>(find.widgetWithText(ElevatedButton, 'Off'))
              .onPressed,
          isNull);
      expect(
          tester
              .widget<OutlinedButton>(find.widgetWithText(OutlinedButton, 'Busy'))
              .onPressed,
          isNull);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });
  });

  group('state views', () {
    testWidgets('ErrorState retries', (tester) async {
      var retries = 0;
      await tester.pumpWidget(_host(Column(children: [
        ErrorState(message: 'Could not load.', onRetry: () => retries++),
        ErrorState(
            compact: true, message: 'Stale.', onRetry: () => retries++),
      ])));

      expect(find.text('Could not load.'), findsOneWidget);
      await tester.tap(find.text('Try again'));
      await tester.tap(find.text('Retry'));
      expect(retries, 2);
    });

    testWidgets('EmptyState explains and offers its action', (tester) async {
      var added = false;
      await tester.pumpWidget(_host(EmptyState(
        icon: Icons.people_outline,
        title: 'No members yet.',
        message: 'Add the first one.',
        actionLabel: 'Add member',
        onAction: () => added = true,
      )));

      expect(find.text('No members yet.'), findsOneWidget);
      expect(find.text('Add the first one.'), findsOneWidget);
      await tester.tap(find.text('Add member'));
      expect(added, isTrue);
    });

    testWidgets('the skeleton pulses, but holds still for reduced motion',
        (tester) async {
      Widget skeleton(bool reduceMotion) => MaterialApp(
            theme: AppTheme.build(Brightness.light),
            home: Builder(
              builder: (context) => MediaQuery(
                data: MediaQuery.of(context)
                    .copyWith(disableAnimations: reduceMotion),
                child: const Scaffold(
                    body: SkeletonPulse(child: SkeletonBox(height: 40))),
              ),
            ),
          );

      await tester.pumpWidget(skeleton(false));
      await tester.pump(const Duration(milliseconds: 300));
      expect(tester.binding.hasScheduledFrame, isTrue);

      await tester.pumpWidget(skeleton(true));
      await tester.pumpAndSettle();
      expect(tester.binding.hasScheduledFrame, isFalse);
    });
  });

  group('dashboard pieces', () {
    testWidgets('a status chip pairs the colour dot with a readable label',
        (tester) async {
      await tester.pumpWidget(_host(
          const StatusChip(label: 'Expired', tone: ChipTone.danger),
          brightness: Brightness.dark));

      final label = tester.widget<Text>(find.text('Expired'));
      expect(label.style!.color, AppPalette.dark.textPrimary);
      final dot = tester.widgetList<Container>(find.byType(Container)).where(
          (c) => (c.decoration as BoxDecoration?)?.color == AppColors.danger);
      expect(dot, hasLength(1));
    });

    testWidgets('the breakdown lists every part with its share',
        (tester) async {
      await tester.pumpWidget(_host(const SizedBox(
        width: 360,
        child: BreakdownBar(parts: [
          BreakdownPart('Active', 3, AppColors.success, Icons.check),
          BreakdownPart('Expired', 1, AppColors.danger, Icons.close),
          BreakdownPart('No plan', 0, Colors.grey, Icons.remove),
        ]),
      )));

      expect(find.text('75%'), findsOneWidget);
      expect(find.text('25%'), findsOneWidget);
      expect(find.text('0%'), findsOneWidget);
      // Only parts with members get a segment in the bar, and each one is
      // painted the bar's full height at its share of the width (2px gap).
      final segments = find.descendant(
          of: find.byType(ClipRRect), matching: find.byType(ColoredBox));
      final sizes = [
        for (final e in segments.evaluate()) (e.renderObject! as RenderBox).size,
      ];
      expect(sizes, hasLength(2));
      expect(sizes.map((s) => s.height), [8, 8]);
      expect(sizes[0].width, closeTo(358 * 3 / 4, 0.01));
      expect(sizes[1].width, closeTo(358 / 4, 0.01));
    });

    testWidgets('a section title link sits at the right and runs its action',
        (tester) async {
      var opened = false;
      await tester.pumpWidget(_host(SizedBox(
        width: 360,
        child: SectionTitle('Renewals due',
            actionLabel: 'See all', onAction: () => opened = true),
      )));

      expect(tester.getRect(find.byType(TextButton)).right,
          tester.getRect(find.byType(SectionTitle)).right);
      await tester.tap(find.text('See all'));
      expect(opened, isTrue);
    });

    testWidgets('a list row gives the name the room and the chip the edge',
        (tester) async {
      await tester.pumpWidget(_host(const SizedBox(
        width: 360,
        child: DashboardListTile(
          leading: InitialsAvatar(initials: 'R', color: AppColors.purple),
          title: 'Rahim Uddin',
          subtitle: 'Expired on 18 Dec 2026',
          trailing: StatusChip(label: 'Expired', tone: ChipTone.danger),
        ),
      )));

      final row = tester.getRect(find.byType(DashboardListTile));
      final chip = tester.getRect(find.byType(StatusChip));
      // Only the card's inner padding separates the chip from the edge.
      expect(row.right - chip.right, lessThanOrEqualTo(16));
    });

    testWidgets('a grid row shares one height and keeps equal widths',
        (tester) async {
      await tester.pumpWidget(_host(SizedBox(
        width: 300,
        child: ResponsiveGrid(
          minItemWidth: 140,
          minColumns: 2,
          spacing: 10,
          children: [
            Container(key: const Key('short'), height: 40),
            Container(key: const Key('tall'), height: 90),
            Container(key: const Key('last'), height: 20),
          ],
        ),
      )));

      expect(tester.getSize(find.byKey(const Key('short'))).height, 90);
      expect(tester.getSize(find.byKey(const Key('short'))).width, 145);
      // The odd one out keeps a column's width, not the whole row.
      expect(tester.getSize(find.byKey(const Key('last'))).width, 145);
    });
  });

  test('greeting follows the time of day', () {
    String at(int hour) => DashboardHeader.greetingFor(DateTime(2026, 12, 24, hour));
    expect(at(6), 'Good morning');
    expect(at(11), 'Good morning');
    expect(at(12), 'Good afternoon');
    expect(at(16), 'Good afternoon');
    expect(at(17), 'Good evening');
    expect(at(2), 'Good evening');
  });

  test('columns: as many as fit, within the limits', () {
    int cols(double width) => ResponsiveGrid.columnsFor(width,
        minItemWidth: 140, spacing: 12, minColumns: 2, maxColumns: 3);
    expect(cols(260), 2);
    expect(cols(350), 2);
    expect(cols(460), 3);
    expect(cols(1100), 3);
  });

  test('navigation style for each kind of screen', () {
    expect(DashboardNavMode.of(const Size(320, 568)), DashboardNavMode.bottomBar);
    expect(DashboardNavMode.of(const Size(390, 844)), DashboardNavMode.bottomBar);
    expect(DashboardNavMode.of(const Size(820, 1180)), DashboardNavMode.bottomBar);
    expect(DashboardNavMode.of(const Size(844, 390)), DashboardNavMode.rail);
    expect(DashboardNavMode.of(const Size(1180, 820)), DashboardNavMode.sidebar);
    expect(DashboardNavMode.of(const Size(1440, 900)), DashboardNavMode.sidebar);
  });
}

void _noop() {}
