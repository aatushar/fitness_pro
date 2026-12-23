import 'dart:convert';

/// Repairs Bangla text that came from the server (typed on someone else's
/// device or stored by another system), so it renders and compares cleanly:
///
/// * mojibake — UTF-8 bytes that were decoded as Latin-1 (e.g. "à¦¬") are
///   decoded again as UTF-8;
/// * invisible characters (BOM, zero-width space, soft hyphen) are removed —
///   ZWJ/ZWNJ are kept because Bangla conjuncts need them;
/// * decomposed pairs are composed into their single code points
///   (য়, ড়, ঢ়, ো, ৌ, ৎ).
///
/// Use it from a model's `fromJson` (see `data/models/`), never in widgets.
String normalizeBangla(String text) {
  var s = _repairMojibake(text);
  s = s.replaceAll(_invisible, '');
  _compositions.forEach((decomposed, composed) {
    s = s.replaceAll(decomposed, composed);
  });
  return s;
}

String? normalizeBanglaOrNull(String? text) =>
    text == null ? null : normalizeBangla(text);

final _invisible = RegExp(String.fromCharCodes([0x5B, 0xFEFF, 0x200B, 0x00AD, 0x5D]));

// Code points, so the decomposed forms aren't silently composed by an editor.
final _compositions = <String, String>{
  String.fromCharCodes([0x09AF, 0x09BC]): String.fromCharCode(0x09DF), // য়
  String.fromCharCodes([0x09A1, 0x09BC]): String.fromCharCode(0x09DC), // ড়
  String.fromCharCodes([0x09A2, 0x09BC]): String.fromCharCode(0x09DD), // ঢ়
  String.fromCharCodes([0x09C7, 0x09BE]): String.fromCharCode(0x09CB), // ো
  String.fromCharCodes([0x09C7, 0x09D7]): String.fromCharCode(0x09CC), // ৌ
  String.fromCharCodes([0x09A4, 0x09CD, 0x200D]): String.fromCharCode(0x09CE), // ৎ
};

/// "à¦" / "à§" is how the UTF-8 lead bytes of Bangla look as Latin-1.
final _mojibake = RegExp('\u00E0[\u00A6\u00A7]');

String _repairMojibake(String text) {
  if (!_mojibake.hasMatch(text)) return text;
  final units = text.codeUnits;
  if (units.any((u) => u > 0xFF)) return text; // not pure Latin-1: leave it
  try {
    return utf8.decode(units);
  } on FormatException {
    return text;
  }
}
