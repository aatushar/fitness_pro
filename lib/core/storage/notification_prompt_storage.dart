import 'package:shared_preferences/shared_preferences.dart';

/// Tracks the "enable notifications" prompts shown around sign-in and on the
/// member dashboard: the post-login dialog fires once per sign-in, and the
/// dashboard banner (once dismissed) stays hidden for a few days instead of
/// nagging on every visit.
class NotificationPromptStorage {
  static const _justSignedInKey = 'notif_just_signed_in';
  static const _bannerDismissedAtKey = 'notif_banner_dismissed_at';
  static const bannerReshowAfter = Duration(days: 3);

  Future<SharedPreferences> get _prefs => SharedPreferences.getInstance();

  Future<void> markJustSignedIn() async {
    final prefs = await _prefs;
    await prefs.setBool(_justSignedInKey, true);
  }

  /// Whether a sign-in just happened; clears the flag so it only fires once.
  Future<bool> consumeJustSignedIn() async {
    final prefs = await _prefs;
    final value = prefs.getBool(_justSignedInKey) ?? false;
    if (value) await prefs.setBool(_justSignedInKey, false);
    return value;
  }

  Future<void> dismissBanner() async {
    final prefs = await _prefs;
    await prefs.setInt(
        _bannerDismissedAtKey, DateTime.now().millisecondsSinceEpoch);
  }

  Future<bool> shouldShowBanner() async {
    final prefs = await _prefs;
    final dismissedAt = prefs.getInt(_bannerDismissedAtKey);
    if (dismissedAt == null) return true;
    final since = DateTime.now()
        .difference(DateTime.fromMillisecondsSinceEpoch(dismissedAt));
    return since >= bannerReshowAfter;
  }
}
