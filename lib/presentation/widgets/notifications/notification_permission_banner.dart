import 'package:flutter/material.dart';
import '../../../core/di/injection.dart';
import '../../../core/l10n/app_strings.dart';
import '../../../core/storage/notification_prompt_storage.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_palette.dart';
import '../../../data/services/push_notification_service.dart';
import '../dashboard/dashboard_cards.dart';

/// Dismissible reminder shown at the top of every dashboard while OS/browser
/// notifications are off, so subscription and workout-plan push alerts
/// can't reach this device. "Enable" shows the OS permission dialog, or opens
/// the app's notification settings once the OS won't show it again; the
/// banner re-checks when the app resumes and hides once notifications are on.
/// Dismissing hides it for a few days instead of forever. Shows nothing if
/// dependencies aren't available (e.g. in an isolated widget test).
class NotificationPermissionBanner extends StatefulWidget {
  const NotificationPermissionBanner({super.key});

  @override
  State<NotificationPermissionBanner> createState() =>
      _NotificationPermissionBannerState();
}

class _NotificationPermissionBannerState
    extends State<NotificationPermissionBanner> with WidgetsBindingObserver {
  bool _visible = false;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _check();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// Back from the system settings screen: hide once notifications are on.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && _visible) _check();
  }

  Future<void> _check() async {
    try {
      final authorized = await sl<PushNotificationService>().isAuthorized;
      if (authorized) {
        if (_visible && mounted) setState(() => _visible = false);
        return;
      }
      final shouldShow =
          await sl<NotificationPromptStorage>().shouldShowBanner();
      if (shouldShow && mounted) setState(() => _visible = true);
    } catch (_) {
      // DI not ready — nothing to show.
    }
  }

  Future<void> _dismiss() async {
    setState(() => _visible = false);
    try {
      await sl<NotificationPromptStorage>().dismissBanner();
    } catch (_) {
      // Nothing to persist; the banner just won't show this session.
    }
  }

  Future<void> _enable() async {
    setState(() => _busy = true);
    try {
      final enabled =
          await sl<PushNotificationService>().enableNotifications();
      if (enabled && mounted) setState(() => _visible = false);
    } catch (_) {
      // Stays visible; the user can try again.
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_visible) return const SizedBox.shrink();
    final palette = context.palette;
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: SurfaceCard(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const IconBadge(
                icon: Icons.notifications_active_outlined,
                color: AppColors.purple),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Enable notifications to get subscription reminders'
                        .tr(context),
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: palette.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      FilledButton(
                        onPressed: _busy ? null : _enable,
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.purple,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                        ),
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: _busy
                              ? const SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                      strokeWidth: 2, color: Colors.white),
                                )
                              : Text('Enable'.tr(context)),
                        ),
                      ),
                      TextButton(
                        onPressed: _busy ? null : _dismiss,
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text('Dismiss'.tr(context)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
