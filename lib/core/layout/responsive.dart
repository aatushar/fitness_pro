import 'package:flutter/material.dart';

class Breakpoints {
  Breakpoints._();

  static const double compact = 600;
  static const double medium  = 1024;

  /// Max width for single-column forms (sign in / sign up).
  static const double formMaxWidth    = 480;

  /// Max width for scrolling content pages (profile, lists).
  static const double contentMaxWidth = 840;

  /// Max width for a dashboard, which splits into two columns when wide.
  static const double dashboardMaxWidth = 1200;

  /// Content at least this wide gets two columns instead of one long one.
  static const double twoColumns = 760;

  static bool isCompact(BuildContext context) =>
      MediaQuery.sizeOf(context).width < compact;
}

/// Centers [child] and caps its width so forms and content
/// don't stretch edge to edge on tablets and desktop browsers.
class ResponsiveCenter extends StatelessWidget {
  final double maxWidth;
  final Widget child;

  const ResponsiveCenter({
    super.key,
    this.maxWidth = Breakpoints.contentMaxWidth,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}

/// Lays [children] out in as many equal columns as fit, each at least
/// [minItemWidth] wide, between [minColumns] and [maxColumns]. Tiles in a
/// row share the tallest one's height, so a grid never looks ragged.
class ResponsiveGrid extends StatelessWidget {
  final List<Widget> children;
  final double minItemWidth;
  final int minColumns;
  final int maxColumns;
  final double spacing;

  const ResponsiveGrid({
    super.key,
    required this.children,
    this.minItemWidth = 150,
    this.minColumns = 1,
    this.maxColumns = 4,
    this.spacing = 12,
  });

  /// How many columns [width] holds.
  static int columnsFor(
    double width, {
    required double minItemWidth,
    required double spacing,
    int minColumns = 1,
    int maxColumns = 4,
  }) {
    final fit = ((width + spacing) / (minItemWidth + spacing)).floor();
    return fit.clamp(minColumns, maxColumns);
  }

  @override
  Widget build(BuildContext context) {
    if (children.isEmpty) return const SizedBox.shrink();
    return LayoutBuilder(builder: (context, constraints) {
      final columns = columnsFor(
        constraints.maxWidth,
        minItemWidth: minItemWidth,
        spacing: spacing,
        minColumns: minColumns,
        maxColumns: maxColumns,
      );
      final rows = <Widget>[];
      for (var start = 0; start < children.length; start += columns) {
        final cells = <Widget>[];
        for (var c = 0; c < columns; c++) {
          if (c > 0) cells.add(SizedBox(width: spacing));
          final i = start + c;
          // An empty cell keeps the last row's tiles the same width.
          cells.add(Expanded(
              child: i < children.length ? children[i] : const SizedBox()));
        }
        if (rows.isNotEmpty) rows.add(SizedBox(height: spacing));
        rows.add(IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: cells,
          ),
        ));
      }
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: rows,
      );
    });
  }
}
