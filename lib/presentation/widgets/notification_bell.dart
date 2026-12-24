import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/router/app_routes.dart';
import '../../core/router/push_once.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_palette.dart';
import '../blocs/notifications/notifications_cubit.dart';
import '../../core/l10n/app_strings.dart';

/// Bell icon in a bordered square. Shows a dot while there are unread
/// notifications and opens the notifications page. Needs a
/// [NotificationsCubit] above it (provided at the dashboard route).
class NotificationBell extends StatelessWidget {
  /// Frosted white style, for use on a photo or a gradient.
  final bool onImage;

  const NotificationBell({super.key, this.onImage = false});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final unread = context.select<NotificationsCubit, int>(
      (cubit) => cubit.state.unreadCount,
    );

    return Semantics(
      button: true,
      label: unread > 0 ? AppStrings.t(context, 'Notifications, $unread unread', 'নোটিফিকেশন, $unread টি অপঠিত') : 'Notifications'.tr(context),
      child: GestureDetector(
        onTap: () async {
          final cubit = context.read<NotificationsCubit>();
          await context.pushOnce(AppRoutes.notifications);
          // Whatever was read on that page should clear the dot here.
          cubit.load();
        },
        child: Container(
          width: 40, height: 40,
          decoration: BoxDecoration(
            color: onImage
                ? Colors.white.withValues(alpha: 0.14)
                : Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
                color: onImage
                    ? Colors.white.withValues(alpha: 0.22)
                    : palette.border),
          ),
          child: Stack(alignment: Alignment.center, children: [
            Icon(Icons.notifications_none_rounded,
                color: onImage ? Colors.white : AppColors.purple, size: 20),
            if (unread > 0)
              Positioned(
                top: 8, right: 8,
                child: Container(
                  width: 8, height: 8,
                  decoration: BoxDecoration(
                    color: AppColors.danger,
                    shape: BoxShape.circle,
                    border: Border.all(
                        color: onImage
                            ? AppColors.gymBgBottom
                            : Theme.of(context).colorScheme.surface,
                        width: 1.5),
                  ),
                ),
              ),
          ]),
        ),
      ),
    );
  }
}
