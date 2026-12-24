import 'package:fitness_pro/domain/entities/managed_user_entity.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  ManagedUserEntity user({String email = '', String? phone}) =>
      ManagedUserEntity(
        userId: 1,
        username: 'Karim',
        email: email,
        phone: phone,
        status: 'ACTIVE',
      );

  test('a list line shows the email, or the phone when there is no email', () {
    expect(user(email: 'karim@example.com', phone: '01712345678').contact,
        'karim@example.com');
    expect(user(phone: '01712345678').contact, '01712345678');
    expect(user().contact, '');
  });
}
