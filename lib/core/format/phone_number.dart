/// Bangladeshi mobile numbers, which members sign up and sign in with.
///
/// Mirrors the server's `PhoneNumbers.normalize`: "+880 1712-345678",
/// "8801712345678", "০১৭১২৩৪৫৬৭৮" and "01712345678" are all `01712345678`.
library;

final _mobile = RegExp(r'^01[3-9]\d{8}$');
final _allowed = RegExp(r'^\+?[0-9 ()\-]+$');

/// The `01XXXXXXXXX` form of [raw], or null when it is not a mobile number.
String? normalizeMobile(String raw) {
  final buffer = StringBuffer();
  for (final rune in raw.trim().runes) {
    // Bangla digits ০-৯ (U+09E6–U+09EF) become 0-9.
    buffer.writeCharCode(
        rune >= 0x09E6 && rune <= 0x09EF ? 0x30 + rune - 0x09E6 : rune);
  }
  final s = buffer.toString();
  if (!_allowed.hasMatch(s)) return null;
  var digits = s.replaceAll(RegExp(r'\D'), '');
  if (digits.startsWith('880')) digits = digits.substring(2);
  return _mobile.hasMatch(digits) ? digits : null;
}
