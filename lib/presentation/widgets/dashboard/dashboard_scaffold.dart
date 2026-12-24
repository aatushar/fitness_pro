import 'package:flutter/material.dart';
import '../../../core/layout/responsive.dart';
import '../../../core/router/push_once.dart';
import '../../../core/theme/app_tokens.dart';
import '../app_bottom_nav.dart';
import '../notifications/notification_permission_banner.dart';

/// One block of a dashboard (a card, a section). On phones every block
/// stacks in list order; once the screen is wide enough for two columns,
/// [side] blocks move to the narrower right-hand column.
class DashboardBlock {
  final Widget child;
  final bool side;
  const DashboardBlock(this.child, {this.side = false});
}

/// How the navigation is shown for a screen [size]: a floating bottom bar
/// on phones and portrait tablets, a slim rail on landscape phones (too
/// short for a bar) and a sidebar on desktop and landscape tablets.
enum DashboardNavMode {
  bottomBar,
  rail,
  sidebar;

  static DashboardNavMode of(Size size) {
    if (size.width >= Breakpoints.medium && size.height >= 500) return sidebar;
    if (size.width >= Breakpoints.compact && size.height < 500) return rail;
    return bottomBar;
  }
}

/// Shared page shell for every role dashboard: the [header] banner, then
/// the [blocks] in one or two columns, inside a width-capped scrolling page,
/// with the role's navigation.
///
/// The first of [navItems] is the dashboard itself (no route); each other
/// item opens its page on top, so back always returns here. While that page
/// is open its item stays selected; coming back selects the first again.
class DashboardScaffold extends StatefulWidget {
  final List<AppNavItem> navItems;
  final Widget header;
  final List<DashboardBlock> blocks;

  /// When set, pulling the page down calls this to reload its data.
  final Future<void> Function()? onRefresh;

  const DashboardScaffold({
    super.key,
    required this.navItems,
    required this.header,
    required this.blocks,
    this.onRefresh,
  });

  @override
  State<DashboardScaffold> createState() => _DashboardScaffoldState();
}

class _DashboardScaffoldState extends State<DashboardScaffold>
    with SingleTickerProviderStateMixin {
  int _currentIndex = 0;
  final _scroll = ScrollController();

  // One controller drives every block: each starts a little after the one
  // above it, so the page builds itself from the top down.
  late final AnimationController _entrance = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..forward();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Reduced motion: show everything in place at once.
    if (MediaQuery.disableAnimationsOf(context)) _entrance.value = 1;
  }

  @override
  void dispose() {
    _entrance.dispose();
    _scroll.dispose();
    super.dispose();
  }

  Widget _entering(int index, Widget child) {
    final start = (index * 0.05).clamp(0.0, 0.45);
    final curve = _entrance.drive(CurveTween(
      curve: Interval(start, (start + 0.5).clamp(0.0, 1.0),
          curve: Curves.easeOutCubic),
    ));
    return FadeTransition(
      opacity: curve,
      child: SlideTransition(
        position: Tween(begin: const Offset(0, 0.06), end: Offset.zero)
            .animate(curve),
        child: child,
      ),
    );
  }

  Future<void> _onNavTap(int index) async {
    final route = widget.navItems[index].route;
    if (route == null) {
      // Already here: back to the top.
      setState(() => _currentIndex = index);
      if (_scroll.hasClients && _scroll.offset > 0) {
        _scroll.animateTo(0,
            duration: AppDurations.slow, curve: Curves.easeOutCubic);
      }
      return;
    }
    setState(() => _currentIndex = index);
    await context.pushOnce(route);
    if (mounted) setState(() => _currentIndex = 0);
  }

  Widget _column(List<(int, Widget)> blocks, double gap) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (n, (i, child)) in blocks.indexed) ...[
            if (n > 0) SizedBox(height: gap),
            _entering(i + 1, child),
          ],
        ],
      );

  Widget _content(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final padding = width >= Breakpoints.compact ? AppSpacing.xxl : AppSpacing.xl;
    // With the floating bar, the page scrolls on behind it; this keeps the
    // last block clear of it.
    final bottom = MediaQuery.paddingOf(context).bottom;

    return SingleChildScrollView(
      controller: _scroll,
      // Lets the pull-down gesture work even when the page fits the screen.
      physics: widget.onRefresh == null
          ? null
          : const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(
          padding, AppSpacing.lg, padding, AppSpacing.xxl + bottom),
      child: ResponsiveCenter(
        maxWidth: Breakpoints.dashboardMaxWidth,
        child: LayoutBuilder(builder: (context, box) {
          final twoColumns = box.maxWidth >= Breakpoints.twoColumns &&
              widget.blocks.any((b) => b.side);
          final gap = twoColumns ? AppSpacing.section : AppSpacing.xl;
          final indexed = [
            for (final (i, b) in widget.blocks.indexed) (i, b.child),
          ];

          final Widget body;
          if (twoColumns) {
            body = Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 3,
                  child: _column([
                    for (final (i, b) in widget.blocks.indexed)
                      if (!b.side) (i, b.child),
                  ], gap),
                ),
                SizedBox(width: gap),
                Expanded(
                  flex: 2,
                  child: _column([
                    for (final (i, b) in widget.blocks.indexed)
                      if (b.side) (i, b.child),
                  ], gap),
                ),
              ],
            );
          } else {
            body = _column(indexed, gap);
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _entering(0, widget.header),
              SizedBox(height: gap),
              // Hidden unless this device's notifications are off; it
              // brings its own space below.
              const NotificationPermissionBanner(),
              body,
            ],
          );
        }),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final mode = DashboardNavMode.of(MediaQuery.sizeOf(context));
    // Built below the Scaffold, so its padding includes the floating bar.
    final content = Builder(
      builder: (context) => widget.onRefresh == null
          ? _content(context)
          : RefreshIndicator(
              onRefresh: widget.onRefresh!,
              child: _content(context),
            ),
    );

    if (mode == DashboardNavMode.bottomBar) {
      return Scaffold(
        // The page scrolls on under the floating bar.
        extendBody: true,
        body: SafeArea(bottom: false, child: content),
        bottomNavigationBar: AppBottomNav(
          items: widget.navItems,
          currentIndex: _currentIndex,
          onTap: _onNavTap,
        ),
      );
    }
    return Scaffold(
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppSideNav(
            items: widget.navItems,
            currentIndex: _currentIndex,
            onTap: _onNavTap,
            extended: mode == DashboardNavMode.sidebar,
          ),
          Expanded(
            // The side nav already keeps clear of a notch on the left.
            child: MediaQuery.removePadding(
              context: context,
              removeLeft: true,
              child: SafeArea(child: content),
            ),
          ),
        ],
      ),
    );
  }
}
