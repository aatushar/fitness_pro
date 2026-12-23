import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/theme/app_palette.dart';

/// Opens a scrollable bottom sheet with a title and [builder]'s content,
/// capped in width and centred on wide screens.
///
/// A bottom sheet is a new route, so page-scoped blocs aren't visible inside
/// it: pass the ones its content reads in [providers], e.g.
/// `BlocProvider.value(value: context.read<BmiCubit>())`.
Future<void> showDetailsSheet(
  BuildContext context, {
  required String title,
  required WidgetBuilder builder,
  List<BlocProvider> providers = const [],
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (sheetContext) {
      final body = Builder(builder: (context) {
        final palette = context.palette;
        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: palette.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 14),
                  builder(context),
                ],
              ),
            ),
          ),
        );
      });
      return providers.isEmpty
          ? body
          : MultiBlocProvider(providers: providers, child: body);
    },
  );
}

/// A tappable summary inside a dashboard card: [child] on the left, a
/// "Tap to see details" hint under it and a chevron on the right.
class TapForDetails extends StatelessWidget {
  final Widget child;
  final String hint;
  final VoidCallback onTap;

  const TapForDetails({
    super.key,
    required this.child,
    required this.hint,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Semantics(
      button: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  child,
                  const SizedBox(height: 4),
                  Text(hint,
                      style: TextStyle(fontSize: 11, color: palette.textMuted)),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(Icons.chevron_right_rounded, color: palette.textMuted),
          ]),
        ),
      ),
    );
  }
}
