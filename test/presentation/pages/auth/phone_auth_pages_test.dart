import 'package:fitness_pro/core/network/api_exception.dart';
import 'package:fitness_pro/core/theme/AppTheme.dart';
import 'package:fitness_pro/domain/usecases/signin_usecase.dart';
import 'package:fitness_pro/domain/usecases/signout_usecase.dart';
import 'package:fitness_pro/domain/usecases/signup_usecase.dart';
import 'package:fitness_pro/presentation/blocs/admin/gym_options_cubit.dart';
import 'package:fitness_pro/presentation/blocs/auth/auth_bloc.dart';
import 'package:fitness_pro/domain/usecases/reset_password_with_date_of_birth_usecase.dart';
import 'package:fitness_pro/presentation/blocs/forgot_password/forgot_password_cubit.dart';
import 'package:fitness_pro/presentation/pages/auth/forgot_password_page.dart';
import 'package:fitness_pro/presentation/pages/auth/signin_page.dart';
import 'package:fitness_pro/presentation/pages/auth/signup_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:fitness_pro/core/router/app_routes.dart';

import '../../../helpers/fake_repositories.dart';

/// The sign-in hero animates forever, so pump a fixed time instead of settling.
Future<void> settle(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 600));
}

/// Members sign up with a phone number and sign in with it.
void main() {
  late FakeAuthRepository repo;

  setUp(() {
    // Sign-in fails, so the page stays put (no router needed) and shows why.
    repo = FakeAuthRepository()..error = const ApiException('nope');
  });

  Future<void> pump(WidgetTester tester, Widget page) async {
    tester.view.physicalSize = const Size(900, 1800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final router = GoRouter(routes: [
      GoRoute(path: '/', builder: (_, __) => page),
      GoRoute(
          path: AppRoutes.signin,
          builder: (_, __) => const Scaffold(body: Text('Sign-in page'))),
    ]);
    addTearDown(router.dispose);
    await tester.pumpWidget(BlocProvider(
      create: (_) => AuthBloc(SignupUseCase(repo), SigninUseCase(repo),
          SignoutUseCase(repo, FakeReminderScheduler())),
      child: MaterialApp.router(theme: AppTheme.light, routerConfig: router),
    ));
    await settle(tester);
  }

  Finder field(String label) => find.descendant(
        of: find
            .ancestor(of: find.text(label), matching: find.byType(Column))
            .first,
        matching: find.byType(TextField),
      );

  testWidgets('sign-in sends the phone in its stored form', (tester) async {
    await pump(tester, const SigninPage());
    expect(find.text('PHONE NUMBER'), findsOneWidget);

    await tester.enterText(field('PHONE NUMBER'), '+880 1712-345678');
    await tester.enterText(field('PASSWORD'), 'secret123');
    await tester.tap(find.text('Sign in').first);
    await settle(tester);

    expect(repo.calls, ['signin']);
    expect(repo.lastArgs['username'], '01712345678');
  });

  Widget signup() => BlocProvider(
        create: (_) => GymOptionsCubit(FakeAdminRepository())..load(),
        child: const SignupPage(),
      );

  Future<void> fillSignup(WidgetTester tester, String phone,
      {bool pickDate = true,
      String name = 'karim',
      String email = 'karim@example.com',
      String password = 'secret123'}) async {
    await tester.enterText(field('NAME'), name);
    await tester.enterText(field('EMAIL (OPTIONAL)'), email);
    await tester.enterText(field('PHONE NUMBER'), phone);
    if (pickDate) await pickDateOfBirth(tester);
    await tester.enterText(field('PASSWORD'), password);
    final button = find.text('Create account').last;
    await tester.ensureVisible(button);
    await tester.tap(button);
    await settle(tester);
  }

  testWidgets('sign-up refuses a phone that is not a mobile number',
      (tester) async {
    await pump(tester, signup());
    await fillSignup(tester, '12345');

    expect(find.text('Enter a valid mobile number, e.g. 01712345678.'),
        findsOneWidget);
    expect(repo.calls, isEmpty);
  });

  testWidgets('sign-up sends the phone and the date of birth', (tester) async {
    await pump(tester, signup());
    await fillSignup(tester, '01712 345678');

    expect(repo.calls, ['signup']);
    expect(repo.lastArgs['phone'], '01712345678');
    expect(repo.lastArgs['dateOfBirth'], pickedDate);
  });

  testWidgets('sign-up needs the date of birth', (tester) async {
    await pump(tester, signup());
    await fillSignup(tester, '01712345678', pickDate: false);

    expect(find.text('Please fill all fields'), findsOneWidget);
    expect(repo.calls, isEmpty);
  });

  testWidgets('sign-up needs no email, and a blank one is sent as none',
      (tester) async {
    await pump(tester, signup());
    await fillSignup(tester, '01712345678', email: '   ');

    expect(repo.calls, ['signup']);
    expect(repo.lastArgs['email'], isNull);
  });

  testWidgets('sign-up sends a full name, which others may share',
      (tester) async {
    await pump(tester, signup());
    await fillSignup(tester, '01712345678', name: '  Md. Abdul Karim ');

    expect(repo.calls, ['signup']);
    expect(repo.lastArgs['username'], 'Md. Abdul Karim');
    expect(repo.lastArgs['email'], 'karim@example.com');
  });

  testWidgets('sign-up takes a 4-character password but not a shorter one',
      (tester) async {
    await pump(tester, signup());
    await fillSignup(tester, '01712345678', password: '123');

    expect(
        find.text('Password must be at least 4 characters.'), findsOneWidget);
    expect(repo.calls, isEmpty);

    await fillSignup(tester, '01712345678', password: '1234', pickDate: false);

    expect(repo.calls, ['signup']);
    expect(repo.lastArgs['password'], '1234');
  });

  group('forgot password', () {
    Widget page() => BlocProvider(
          create: (_) =>
              ForgotPasswordCubit(ResetPasswordWithDateOfBirthUseCase(repo)),
          child: const ForgotPasswordPage(),
        );

    Future<void> fill(WidgetTester tester,
        {String password = 'newpass1', String confirm = 'newpass1'}) async {
      await tester.enterText(field('PHONE NUMBER'), '+880 1712-345678');
      await pickDateOfBirth(tester);
      await tester.enterText(field('NEW PASSWORD'), password);
      await tester.enterText(field('CONFIRM PASSWORD'), confirm);
      final button = find.text('Set new password');
      await tester.ensureVisible(button);
      await tester.tap(button);
      await settle(tester);
    }

    testWidgets('sends the phone, date and new password, then goes to sign-in',
        (tester) async {
      repo.error = null;
      await pump(tester, page());
      await fill(tester);

      expect(repo.calls, ['resetPassword']);
      expect(repo.lastArgs, {
        'phone': '01712345678',
        'dateOfBirth': pickedDate,
        'newPassword': 'newpass1',
      });
      expect(find.text('Password changed.'), findsOneWidget);
      expect(find.text('Sign-in page'), findsOneWidget);
    });

    testWidgets('a 4-character new password is enough, a shorter one is not',
        (tester) async {
      repo.error = null;
      await pump(tester, page());
      await fill(tester, password: '123', confirm: '123');

      expect(
          find.text('Password must be at least 4 characters.'), findsOneWidget);
      expect(repo.calls, isEmpty);

      await fill(tester, password: '1234', confirm: '1234');

      expect(repo.calls, ['resetPassword']);
      expect(repo.lastArgs['newPassword'], '1234');
    });

    testWidgets('the two passwords must match', (tester) async {
      await pump(tester, page());
      await fill(tester, confirm: 'other123');

      expect(find.text('The two passwords do not match.'), findsOneWidget);
      expect(repo.calls, isEmpty);
    });

    testWidgets('a refused reset shows why', (tester) async {
      repo.error = const ApiException('No match');
      await pump(tester, page());
      await fill(tester);

      expect(find.text('No match'), findsOneWidget);
    });
  });
}

/// The picker opens 20 years back on 1 January; OK takes that date.
final pickedDate = DateTime(DateTime.now().year - 20, 1, 1);

Future<void> pickDateOfBirth(WidgetTester tester) async {
  final field = find.text('DATE OF BIRTH');
  await tester.ensureVisible(field);
  await tester.tap(find
      .descendant(
          of: find.ancestor(of: field, matching: find.byType(Column)).first,
          matching: find.byType(TextField))
      .first);
  await settle(tester);
  await tester.tap(find.text('OK'));
  await settle(tester);
}
