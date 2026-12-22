import 'dart:convert';

final _invisible = RegExp('[﻿​⁠­]');

/// Cleans text typed on another device before a widget shows it: repairs UTF-8
/// (e.g. Bangla) that was decoded as Latin-1 on the way, and strips BOMs,
/// zero-width spaces and soft hyphens. ZWJ/ZWNJ are kept: Bangla needs them.
String? serverText(Object? value) {
  if (value == null) return null;
  var text = value.toString();
  if (text.contains('à¦') || text.contains('à§')) {
    try {
      text = utf8.decode(latin1.encode(text));
    } on FormatException {
      // Not mojibake after all; keep it as sent.
    } on ArgumentError {
      // Has characters Latin-1 can't hold, so it was never Latin-1 decoded.
    }
  }
  return text.replaceAll(_invisible, '').trim();
}

String serverTextRequired(Object? value) => serverText(value) ?? '';

List<String> serverTextList(Object? value) => value is List
    ? value
        .map(serverText)
        .whereType<String>()
        .where((s) => s.isNotEmpty)
        .toList()
    : const [];
