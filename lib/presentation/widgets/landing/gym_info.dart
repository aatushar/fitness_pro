/// The gym's public details, shown on the website.
///
/// Replace the `{{…}}` placeholders with the real details. While one is left,
/// debug builds show it marked so it isn't forgotten; release builds hide
/// that line instead of showing a placeholder to visitors.
class GymInfo {
  GymInfo._();

  /// As written on the gym's Facebook page.
  static const name = 'Pears body building centre';

  /// The nav bar's two line wordmark: [shortName] over [tagline].
  static const shortName = 'Pears';
  static const tagline = 'Body building centre';

  static const city = 'Dhaka';
  static const cityBn = 'ঢাকা';

  static const facebookUrl = 'https://www.facebook.com/pearsbb.centre.pg';

  // DEMO details so the page looks complete: replace them with the gym's
  // real ones before going live.
  static const address = 'House 12, Road 5, Dhanmondi, Dhaka 1205';
  static const phone = '+880 1700-000000';
  static const email = 'info@pearsgym.example';
  static const openingHours = 'Sat–Thu 6 AM – 10 PM · Fri 3 PM – 10 PM';

  /// The member app the gym uses.
  static const appName = 'Fitness Pro';

  /// The Android app, served by this website itself: the file lives in
  /// web/downloads/ (tool/build_android_download.ps1 builds and copies it).
  /// Empty hides the button.
  static const androidApkUrl = 'downloads/fitness-pro.apk';

  /// Store pages; while empty the store button reads "Coming soon".
  static const googlePlayUrl = '';
  static const appStoreUrl = '';

  /// False while [value] is still a `{{placeholder}}`.
  static bool isSet(String value) =>
      value.trim().isNotEmpty && !value.trim().startsWith('{{');
}
