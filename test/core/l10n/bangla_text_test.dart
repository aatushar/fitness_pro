import 'dart:convert';

import 'package:fitness_pro/core/l10n/bangla_text.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('leaves clean Bangla and English alone', () {
    expect(normalizeBangla('ভাত, মাছ'), 'ভাত, মাছ');
    expect(normalizeBangla('2 eggs'), '2 eggs');
  });

  test('repairs UTF-8 that was decoded as Latin-1', () {
    final mojibake = latin1.decode(utf8.encode('ডিম'));
    expect(mojibake, isNot('ডিম'));
    expect(normalizeBangla(mojibake), 'ডিম');
  });

  test('composes decomposed vowel signs and nukta letters', () {
    final kaO = String.fromCharCodes([0x0995, 0x09C7, 0x09BE]); // ক + ে + া
    expect(normalizeBangla(kaO), 'কো');
    final rra = String.fromCharCodes([0x09A1, 0x09BC]); // ড + ়
    expect(normalizeBangla(rra), 'ড়');
  });

  test('removes invisible characters but keeps ZWJ/ZWNJ', () {
    final zwj = String.fromCharCode(0x200D);
    expect(normalizeBangla('\uFEFFদুধ\u200B'), 'দুধ');
    expect(normalizeBangla('র$zwj্য'), 'র$zwj্য');
  });
}
