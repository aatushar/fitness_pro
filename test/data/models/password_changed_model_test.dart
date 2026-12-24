import 'package:fitness_pro/data/models/password_changed_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('reads the fresh tokens a password change returns', () {
    final m = PasswordChangedModel.fromJson({
      'message': 'Password changed.',
      'accessToken': 'new-access',
      'refreshToken': 'new-refresh',
      'tokenType': 'Bearer',
      'expiresIn': 900,
    });
    expect(m.accessToken, 'new-access');
    expect(m.refreshToken, 'new-refresh');
  });

  test('an older backend that sends only a message gives no tokens', () {
    final m = PasswordChangedModel.fromJson({'message': 'Password changed.'});
    expect(m.accessToken, isNull);
    expect(m.refreshToken, isNull);
  });
}
