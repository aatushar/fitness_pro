import 'package:fitness_pro/core/format/phone_number.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('every way of writing a mobile number becomes 01XXXXXXXXX', () {
    for (final raw in [
      '01712345678',
      '+8801712345678',
      '8801712345678',
      ' +880 1712-345678 ',
      '(017) 1234 5678',
      '০১৭১২৩৪৫৬৭৮',
    ]) {
      expect(normalizeMobile(raw), '01712345678', reason: raw);
    }
  });

  test('anything else is not a mobile number', () {
    for (final raw in [
      '',
      'rahim',
      'rahim@example.com',
      '0171234567',
      '017123456789',
      '01212345678',
      '0171x345678',
    ]) {
      expect(normalizeMobile(raw), isNull, reason: raw);
    }
  });
}
