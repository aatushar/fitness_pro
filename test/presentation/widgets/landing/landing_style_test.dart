import 'package:fitness_pro/presentation/widgets/landing/landing_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// The test font draws every glyph as a square one font size wide, so widths
// here are exact: "aaaa bbbb" in 10px text is 90px.
const _style = TextStyle(fontSize: 10, height: 1);

Future<BuildContext> _context(WidgetTester tester) async {
  late BuildContext context;
  await tester.pumpWidget(Directionality(
    textDirection: TextDirection.ltr,
    child: Builder(builder: (c) {
      context = c;
      return const SizedBox();
    }),
  ));
  return context;
}

int _lines(String text, double width) {
  final painter = TextPainter(
    text: TextSpan(text: text, style: _style),
    textDirection: TextDirection.ltr,
  )..layout(maxWidth: width);
  final lines = painter.computeLineMetrics().length;
  painter.dispose();
  return lines;
}

/// Equal to [x] but for floating point noise.
Matcher _about(double x) => closeTo(x, 1e-6);

/// Whether the last line of [text] set in [width] holds a single word.
bool _strands(String text, double width) =>
    _lines(text.substring(0, text.lastIndexOf(' ')), width) <
    _lines(text, width);

void main() {
  group('balanceLines', () {
    testWidgets('keeps the written line breaks while every line fits',
        (tester) async {
      final set =
          balanceLines(await _context(tester), 'aaa bbb\ncc dd', _style, 100);

      expect(set.text, 'aaa bbb\ncc dd');
      expect(set.width, 100);
    });

    testWidgets('leaves text that fits on one line alone', (tester) async {
      final set = balanceLines(await _context(tester), 'aaaa', _style, 200);

      expect(set, (text: 'aaaa', width: 200.0));
    });

    testWidgets('joins written lines that would wrap and evens them out',
        (tester) async {
      // At 120px "aaaa bbbb cccc" wraps and leaves "cccc" with "dddd".
      final set = balanceLines(
          await _context(tester), 'aaaa bbbb cccc\ndddd', _style, 120);

      expect(set.text, 'aaaa bbbb cccc dddd');
      expect(set.width, inInclusiveRange(90, 92));
      expect(_lines(set.text, set.width), 2);
    });

    testWidgets('a heading never ends on a word alone when it can help it',
        (tester) async {
      const text = 'aaaa bbbb cccc dddd eeee';
      expect(_strands(text, 200), isTrue, reason: 'eeee sits alone at 200px');

      final set = balanceLines(await _context(tester), text, _style, 200);

      expect(_lines(text, set.width), 2);
      expect(_strands(text, set.width), isFalse);
      expect(set.width, lessThan(150), reason: 'balanced, so both lines even');
    });

    testWidgets('pretty body copy keeps its width when nothing is stranded',
        (tester) async {
      final set = balanceLines(
          await _context(tester), 'aaaa bbbb cccc dddd eeee ffff', _style, 200,
          pretty: true);

      expect(set.width, 200);
    });

    testWidgets('pretty body copy narrows only to bring a second word down',
        (tester) async {
      const text = 'aaaa bbbb cccc dddd eeee';
      final set =
          balanceLines(await _context(tester), text, _style, 200, pretty: true);

      expect(_strands(text, set.width), isFalse);
      expect(_lines(text, set.width), 2);
      // "dddd" moves down once the first line is under 190px, and no further.
      expect(set.width, inExclusiveRange(185, 190));
    });

    testWidgets('an unbounded width is left alone', (tester) async {
      final set = balanceLines(
          await _context(tester), 'aaaa bbbb', _style, double.infinity);

      expect(set.text, 'aaaa bbbb');
      expect(set.width, double.infinity);
    });
  });

  testWidgets('siteSpaceWidth measures one space of the style', (tester) async {
    expect(siteSpaceWidth(await _context(tester), _style), 10);
  });

  group('SiteGrid', () {
    Future<List<Rect>> layOut(WidgetTester tester, double width,
        {required List<double> heights}) async {
      await tester.pumpWidget(Directionality(
        textDirection: TextDirection.ltr,
        child: Align(
          alignment: Alignment.topLeft,
          child: SizedBox(
            width: width,
            child: SiteGrid(minItemWidth: 200, children: [
              for (var i = 0; i < heights.length; i++)
                SizedBox(key: ValueKey(i), height: heights[i]),
            ]),
          ),
        ),
      ));
      return [
        for (var i = 0; i < heights.length; i++)
          tester.getRect(find.byKey(ValueKey(i))),
      ];
    }

    testWidgets('cards in a row take the height of the tallest one',
        (tester) async {
      final cards = await layOut(tester, 760, heights: [50, 80, 60]);

      const w = (760 - 2 * Space.s300) / 3;
      expect([for (final c in cards) c.height], [80, 80, 80]);
      expect([for (final c in cards) c.width], everyElement(_about(w)));
      expect(
          [for (final c in cards) c.left],
          pairwiseCompare(<double>[0, w + Space.s300, 2 * (w + Space.s300)],
              (double a, double b) => (a - b).abs() < 1e-6, 'about'));
    });

    testWidgets(
        'a card that grows on its own (a web font loading) grows its row '
        'instead of overflowing', (tester) async {
      // Only the card rebuilds, as when a font arrives after the first frame.
      final grow = ValueNotifier<double>(50);
      addTearDown(grow.dispose);
      await tester.pumpWidget(Directionality(
        textDirection: TextDirection.ltr,
        child: Align(
          alignment: Alignment.topLeft,
          child: SizedBox(
            width: 760,
            child: SiteGrid(minItemWidth: 200, children: [
              ValueListenableBuilder<double>(
                valueListenable: grow,
                builder: (_, h, __) => Column(
                    key: const ValueKey(0),
                    children: [SizedBox(height: h)]),
              ),
              const SizedBox(key: ValueKey(1), height: 80),
            ]),
          ),
        ),
      ));
      expect(tester.getSize(find.byType(SiteGrid)).height, 80);

      grow.value = 120;
      await tester.pump();

      expect(tester.takeException(), isNull);
      expect(tester.getSize(find.byKey(const ValueKey(0))).height, 120);
      expect(tester.getSize(find.byKey(const ValueKey(1))).height, 120);
      expect(tester.getSize(find.byType(SiteGrid)).height, 120);
    });

    testWidgets('a short last row widens its cards to the full width',
        (tester) async {
      final cards = await layOut(tester, 760, heights: [50, 80, 60, 40, 30]);

      const w = (760 - Space.s300) / 2;
      expect(cards[3], const Rect.fromLTWH(0, 80 + Space.s300, w, 40));
      expect(cards[4],
          const Rect.fromLTWH(w + Space.s300, 80 + Space.s300, w, 40));
      expect(
          tester.getSize(find.byType(SiteGrid)).height, 80 + Space.s300 + 40);
    });

    testWidgets('rows are balanced: four cards in three columns are 2 and 2',
        (tester) async {
      final cards = await layOut(tester, 760, heights: [40, 40, 40, 40]);

      expect([for (final c in cards) c.top], [0, 0, 64, 64]);
      expect(cards.first.width, (760 - Space.s300) / 2);
    });

    testWidgets('a narrow screen gets one column', (tester) async {
      final cards = await layOut(tester, 300, heights: [40, 60]);

      expect(cards[0], const Rect.fromLTWH(0, 0, 300, 40));
      expect(cards[1], const Rect.fromLTWH(0, 40 + Space.s300, 300, 60));
    });

    testWidgets('no cards take no space', (tester) async {
      await layOut(tester, 760, heights: []);

      expect(tester.getSize(find.byType(SiteGrid)), const Size(760, 0));
    });
  });
}
