import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import '../../../core/theme/app_colors.dart';

/// Spacing scale for the website. Only these values are used.
class Space {
  Space._();
  static const s25 = 2.0;
  static const s50 = 4.0;
  static const s75 = 8.0;
  static const s100 = 12.0;
  static const s200 = 16.0;
  static const s300 = 24.0;
  static const s400 = 32.0;
  static const s500 = 40.0;
  static const s600 = 48.0;
  static const s700 = 64.0;
  static const s800 = 80.0;
  static const s900 = 96.0;
}

/// Weighted, decelerating motion used by every website animation.
const siteCurve = Cubic(0.22, 1, 0.36, 1);
const siteMove = Duration(milliseconds: 500);
const siteFade = Duration(milliseconds: 300);

/// Named text styles; every size sits on the standard type scale
/// (12 · 14 · 16 · 18 · 20 · 24 · 30 · 36 · 48 · 60) with its line height.
class SiteText {
  SiteText._();

  static TextStyle _s(double size, double height, FontWeight w,
          [Color color = AppColors.siteWhite]) =>
      TextStyle(
          fontSize: size, height: height / size, fontWeight: w, color: color);

  static final heading1 = _s(60, 60, FontWeight.w600);
  static final heading2 = _s(48, 48, FontWeight.w600);
  static final heading3 = _s(36, 40, FontWeight.w600);
  static final heading4 = _s(30, 36, FontWeight.w600);
  static final heading5 = _s(24, 32, FontWeight.w600);
  static final heading6 = _s(20, 28, FontWeight.w600);
  static final title1 = _s(20, 28, FontWeight.w500);
  static final title2 = _s(18, 28, FontWeight.w500);
  static final title3 = _s(16, 24, FontWeight.w500);
  static final title4 = _s(14, 20, FontWeight.w500);
  static final body3 = _s(16, 24, FontWeight.w400, AppColors.siteMuted);
  static final body5 = _s(14, 20, FontWeight.w500, AppColors.siteMuted);
  static final body6 = _s(14, 20, FontWeight.w400, AppColors.siteMuted);
  static final buttonMd = _s(16, 24, FontWeight.w600);
  static final buttonSm = _s(14, 20, FontWeight.w600);
  static final caption3 = _s(12, 16, FontWeight.w600, AppColors.siteMuted);
  static final caption5 = _s(12, 16, FontWeight.w400, AppColors.siteMuted);
}

/// Width classes for the website layout.
class SiteBreakpoints {
  SiteBreakpoints._();
  static const compact = 640.0;
  static const wide = 1024.0;
  static const contentMax = 1200.0;
  static const proseMax = 680.0;
}

extension SiteLayout on BuildContext {
  double get siteWidth => MediaQuery.sizeOf(this).width;
  bool get siteCompact => siteWidth < SiteBreakpoints.compact;
  bool get siteWide => siteWidth >= SiteBreakpoints.wide;
  bool get reduceMotion => MediaQuery.disableAnimationsOf(this);

  /// The nav links fit in one bar only on wide screens at normal text size;
  /// larger system text moves them into the menu sooner.
  bool get siteNavCompact =>
      siteWidth / MediaQuery.textScalerOf(this).scale(1) <
      SiteBreakpoints.wide + Space.s400 * 4;

  /// Horizontal page padding: 16 on phones, 32 on tablets, 48 on desktop.
  double get sitePad => siteCompact
      ? Space.s200
      : siteWide
          ? Space.s600
          : Space.s400;
}

/// Centres a section's content, capped at the content width, with page padding.
class SiteSection extends StatelessWidget {
  final Widget child;
  final Color color;
  final double vertical;

  const SiteSection({
    super.key,
    required this.child,
    this.color = AppColors.siteBlack,
    this.vertical = Space.s900,
  });

  @override
  Widget build(BuildContext context) {
    final v = context.siteCompact ? Space.s700 : vertical;
    return ColoredBox(
      color: color,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: context.sitePad, vertical: v),
        child: Center(
          child: ConstrainedBox(
            constraints:
                const BoxConstraints(maxWidth: SiteBreakpoints.contentMax),
            child: child,
          ),
        ),
      ),
    );
  }
}

/// Small label above a section heading, e.g. "How it works".
class SiteEyebrow extends StatelessWidget {
  final String text;
  const SiteEyebrow(this.text, {super.key});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: Space.s100),
        child: Text(text,
            style: SiteText.caption3.copyWith(color: AppColors.purpleLight)),
      );
}

/// Section heading, stepping down on phones (Heading 2 → Heading 4), set by
/// [BalancedText] so no word is left alone on a line.
class SiteHeading extends StatelessWidget {
  final String text;
  final TextAlign align;
  const SiteHeading(this.text, {super.key, this.align = TextAlign.start});

  @override
  Widget build(BuildContext context) => BalancedText(
        text,
        align: align,
        style: context.siteCompact ? SiteText.heading4 : SiteText.heading2,
      );
}

/// Text that keeps a word from sitting alone on a line wherever the words
/// allow it: headings and titles are balanced, body copy is set [pretty].
/// See [balanceLines].
class BalancedText extends StatelessWidget {
  final String text;
  final TextStyle style;
  final TextAlign align;
  final bool pretty;
  const BalancedText(this.text,
      {super.key,
      required this.style,
      this.align = TextAlign.start,
      this.pretty = false});

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, box) {
        final set =
            balanceLines(context, text, style, box.maxWidth, pretty: pretty);
        return ConstrainedBox(
          constraints: BoxConstraints(maxWidth: set.width),
          child: Text(set.text, textAlign: align, style: style),
        );
      });
}

/// How to set [text] in [maxWidth] so no word is left alone on a line, as
/// far as the words allow.
///
/// The line breaks written into [text] are kept when every one of its lines
/// fits on one line. Otherwise they would mix with the wrapping and strand a
/// word, so the lines are joined into one paragraph. A heading then gets the
/// narrowest width that still needs no extra line, which evens its lines out.
/// Body copy set [pretty] keeps its full width unless its last line would
/// hold a single word, and then narrows only as far as it takes to bring a
/// second word down.
({String text, double width}) balanceLines(
    BuildContext context, String text, TextStyle style, double maxWidth,
    {bool pretty = false}) {
  if (!maxWidth.isFinite) return (text: text, width: maxWidth);
  final painter = _painterFor(context);
  final drawn = _drawnStyle(context, style);
  int linesAt(String s, double width) {
    painter
      ..text = TextSpan(text: s, style: drawn)
      ..layout(maxWidth: width);
    return painter.computeLineMetrics().length;
  }

  try {
    final written = text.split('\n');
    if (written.every((line) => linesAt(line, maxWidth) <= 1)) {
      return (text: text, width: maxWidth);
    }
    final joined = written.join(' ');
    final lines = linesAt(joined, maxWidth);
    var narrow = 0.0, wide = maxWidth;
    for (var i = 0; i < 10; i++) {
      final mid = (narrow + wide) / 2;
      if (linesAt(joined, mid) > lines) {
        narrow = mid;
      } else {
        wide = mid;
      }
    }
    // A pixel to spare, so rounding never pushes a word to a new line.
    final balanced = math.min(maxWidth, wide.ceilToDouble() + 1);
    if (!pretty) return (text: joined, width: balanced);

    // The last line holds two words or more exactly when the text without
    // its last word still needs every line.
    final cut = joined.lastIndexOf(' ');
    if (cut < 0) return (text: joined, width: maxWidth);
    final head = joined.substring(0, cut);
    bool settled(double width) =>
        linesAt(joined, width) == lines && linesAt(head, width) == lines;
    if (settled(maxWidth) || !settled(balanced)) {
      return (text: joined, width: maxWidth);
    }
    var fits = balanced, strands = maxWidth;
    for (var i = 0; i < 10; i++) {
      final mid = (fits + strands) / 2;
      if (settled(mid)) {
        fits = mid;
      } else {
        strands = mid;
      }
    }
    return (text: joined, width: fits);
  } finally {
    painter.dispose();
  }
}

/// The width of a space in [style], for words laid out as separate widgets
/// that should break into lines the way a paragraph would.
double siteSpaceWidth(BuildContext context, TextStyle style) {
  final painter = _painterFor(context);
  final drawn = _drawnStyle(context, style);
  double widthOf(String s) {
    painter
      ..text = TextSpan(text: s, style: drawn)
      ..layout();
    return painter.width;
  }

  try {
    return widthOf('x x') - widthOf('xx');
  } finally {
    painter.dispose();
  }
}

/// [style] as Text will draw it, for measuring.
TextStyle _drawnStyle(BuildContext context, TextStyle style) {
  final drawn = DefaultTextStyle.of(context).style.merge(style);
  return MediaQuery.boldTextOf(context)
      ? drawn.merge(const TextStyle(fontWeight: FontWeight.bold))
      : drawn;
}

TextPainter _painterFor(BuildContext context) => TextPainter(
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
      locale: Localizations.maybeLocaleOf(context),
    );

/// Primary website button: brand purple, with hover, press and focus states.
class SiteButton extends StatefulWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool large;
  final bool outlined;

  const SiteButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.large = false,
    this.outlined = false,
  });

  @override
  State<SiteButton> createState() => _SiteButtonState();
}

class _SiteButtonState extends State<SiteButton> {
  bool _hover = false;
  bool _pressed = false;
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onPressed != null;
    final Color bg = !enabled
        ? AppColors.siteCardHigh
        : widget.outlined
            ? (_hover ? AppColors.siteCardHigh : AppColors.siteCard)
            : (_hover ? AppColors.purpleDark : AppColors.purple);
    final Color fg = enabled ? AppColors.siteWhite : AppColors.siteMuted;
    final style = (widget.large ? SiteText.buttonMd : SiteText.buttonSm)
        .copyWith(color: fg);

    return Semantics(
      button: true,
      enabled: enabled,
      label: widget.label,
      excludeSemantics: true,
      child: FocusableActionDetector(
        enabled: enabled,
        mouseCursor:
            enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
        onShowHoverHighlight: (v) => setState(() => _hover = v),
        onShowFocusHighlight: (v) => setState(() => _focused = v),
        actions: {
          ActivateIntent: CallbackAction<ActivateIntent>(
              onInvoke: (_) => widget.onPressed?.call()),
        },
        child: GestureDetector(
          onTapDown: enabled ? (_) => setState(() => _pressed = true) : null,
          onTapUp: enabled ? (_) => setState(() => _pressed = false) : null,
          onTapCancel: () => setState(() => _pressed = false),
          onTap: widget.onPressed,
          child: AnimatedScale(
            scale: _pressed ? 0.98 : 1,
            duration: siteFade,
            curve: siteCurve,
            child: AnimatedContainer(
              duration: siteFade,
              curve: siteCurve,
              padding: EdgeInsets.symmetric(
                vertical: widget.large ? Space.s100 : Space.s75,
                horizontal: widget.large ? Space.s300 : Space.s100,
              ),
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(Space.s75),
                border: Border.all(
                  color: _focused
                      ? AppColors.siteWhite
                      : widget.outlined
                          ? AppColors.siteBorder
                          : Colors.transparent,
                  width: _focused ? 2 : 1,
                ),
              ),
              // Centred, so a button stretched to full width keeps its label
              // in the middle.
              child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Text(widget.label,
                          style: style, textAlign: TextAlign.center),
                    ),
                    if (widget.icon != null) ...[
                      const SizedBox(width: Space.s75),
                      Icon(widget.icon,
                          size: widget.large ? 20 : 16, color: fg),
                    ],
                  ]),
            ),
          ),
        ),
      ),
    );
  }
}

/// Rises 32px and fades in the first time it scrolls into view; never again.
/// With reduced motion it only fades.
///
/// [RevealOnScroll.builder] hands the moment over instead, for a section with
/// its own entrance: `shown` turns true once and stays true.
class RevealOnScroll extends StatefulWidget {
  final Widget? child;
  final Widget Function(BuildContext context, bool shown)? builder;
  final Duration delay;
  const RevealOnScroll(
      {super.key, required Widget this.child, this.delay = Duration.zero})
      : builder = null;

  const RevealOnScroll.builder(
      {super.key,
      required Widget Function(BuildContext, bool) this.builder,
      this.delay = Duration.zero})
      : child = null;

  @override
  State<RevealOnScroll> createState() => _RevealOnScrollState();
}

class _RevealOnScrollState extends State<RevealOnScroll> {
  ScrollPosition? _position;
  bool _shown = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final position = Scrollable.maybeOf(context)?.position;
    if (position != _position) {
      _position?.removeListener(_check);
      _position = position;
      _position?.addListener(_check);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  /// Runs on scroll ticks, which Flutter already delivers once per frame.
  void _check() {
    if (_shown || !mounted) return;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize || !box.attached) return;
    final top = box.localToGlobal(Offset.zero).dy;
    final viewport = MediaQuery.sizeOf(context).height;
    if (top < viewport * 0.9) {
      _position?.removeListener(_check);
      Future<void>.delayed(widget.delay, () {
        if (mounted) setState(() => _shown = true);
      });
    }
  }

  @override
  void dispose() {
    _position?.removeListener(_check);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final builder = widget.builder;
    if (builder != null) return builder(context, _shown);
    final reduce = context.reduceMotion;
    return AnimatedOpacity(
      opacity: _shown ? 1 : 0,
      duration: const Duration(milliseconds: 700),
      curve: siteCurve,
      child: AnimatedContainer(
        transform:
            Matrix4.translationValues(0, _shown || reduce ? 0 : Space.s400, 0),
        duration: const Duration(milliseconds: 700),
        curve: siteCurve,
        child: widget.child,
      ),
    );
  }
}

/// Cards in rows of up to [columns], each at least [minItemWidth] wide.
///
/// The rows are balanced (four cards in three columns become two rows of
/// two), the cards in a row share its height, and a short last row widens
/// its cards to the full width, so the grid never ends in an empty slot.
class SiteGrid extends MultiChildRenderObjectWidget {
  final int columns;
  final double minItemWidth;
  const SiteGrid({
    super.key,
    required super.children,
    this.columns = 3,
    this.minItemWidth = 280,
  });

  @override
  RenderSiteGrid createRenderObject(BuildContext context) =>
      RenderSiteGrid(columns: columns, minItemWidth: minItemWidth);

  @override
  void updateRenderObject(BuildContext context, RenderSiteGrid renderObject) =>
      renderObject
        ..columns = columns
        ..minItemWidth = minItemWidth;
}

class _SiteGridSlot extends ContainerBoxParentData<RenderBox> {}

/// Lays out [SiteGrid]: measures each row, then lays every card in it out
/// again at the tallest card's height.
class RenderSiteGrid extends RenderBox
    with
        ContainerRenderObjectMixin<RenderBox, _SiteGridSlot>,
        RenderBoxContainerDefaultsMixin<RenderBox, _SiteGridSlot> {
  static const _gap = Space.s300;

  RenderSiteGrid({required int columns, required double minItemWidth})
      : _columns = columns,
        _minItemWidth = minItemWidth;

  int _columns;
  set columns(int value) {
    if (value == _columns) return;
    _columns = value;
    markNeedsLayout();
  }

  double _minItemWidth;
  set minItemWidth(double value) {
    if (value == _minItemWidth) return;
    _minItemWidth = value;
    markNeedsLayout();
  }

  @override
  void setupParentData(RenderBox child) {
    if (child.parentData is! _SiteGridSlot) child.parentData = _SiteGridSlot();
  }

  @override
  void performLayout() {
    final width = constraints.hasBoundedWidth
        ? constraints.maxWidth
        : _columns * (_minItemWidth + _gap) - _gap;
    final cards = <RenderBox>[];
    for (var c = firstChild; c != null; c = childAfter(c)) {
      cards.add(c);
    }
    final fit = ((width + _gap) / (_minItemWidth + _gap)).floor();
    final rows =
        cards.isEmpty ? 0 : (cards.length / fit.clamp(1, _columns)).ceil();
    final perRow = rows == 0 ? 0 : (cards.length / rows).ceil();

    var y = 0.0;
    for (var start = 0; start < cards.length; start += perRow) {
      final row = cards.sublist(start, math.min(start + perRow, cards.length));
      final w = (width - _gap * (row.length - 1)) / row.length;
      // Measure the row, then lay every card out again at the tallest one.
      var height = 0.0;
      for (final card in row) {
        card.layout(BoxConstraints.tightFor(width: w), parentUsesSize: true);
        height = math.max(height, card.size.height);
      }
      // A minimum height, not a tight one: a tightly constrained card is its
      // own relayout boundary, so when its text grows later (a web font
      // loading, the language changing) it would relayout alone at the old
      // height and overflow. This way the grid measures the row again.
      var x = 0.0;
      for (final card in row) {
        card.layout(
          BoxConstraints(minWidth: w, maxWidth: w, minHeight: height),
          parentUsesSize: true,
        );
        height = math.max(height, card.size.height);
        (card.parentData! as _SiteGridSlot).offset = Offset(x, y);
        x += w + _gap;
      }
      y += height + _gap;
    }
    size = constraints.constrain(Size(width, math.max(0, y - _gap)));
  }

  @override
  void paint(PaintingContext context, Offset offset) =>
      defaultPaint(context, offset);

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) =>
      defaultHitTestChildren(result, position: position);
}
