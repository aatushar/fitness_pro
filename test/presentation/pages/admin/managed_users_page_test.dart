import 'package:fitness_pro/core/theme/AppTheme.dart';
import 'package:fitness_pro/presentation/blocs/admin/admin_users_cubit.dart';
import 'package:fitness_pro/presentation/pages/admin/managed_users_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/fake_repositories.dart';

void main() {
  Future<FakeAdminRepository> pumpPage(WidgetTester tester,
      {bool manage = true}) async {
    final repo = FakeAdminRepository();
    await tester.pumpWidget(MaterialApp(
      theme: AppTheme.light,
      home: BlocProvider(
        create: (_) => AdminUsersCubit(repo)..load(),
        child: ManagedUsersPage(manage: manage),
      ),
    ));
    await tester.pumpAndSettle();
    return repo;
  }

  testWidgets('the manager sees how many sign-ups wait and can filter to them',
      (tester) async {
    await pumpPage(tester);
    expect(find.text('Waiting approval (1)'), findsOneWidget);
    expect(find.text('rakib'), findsOneWidget);

    await tester.tap(find.text('Waiting approval (1)'));
    await tester.pumpAndSettle();

    expect(find.text('nusrat'), findsOneWidget);
    expect(find.text('rakib'), findsNothing);
    expect(find.text('Pending'), findsOneWidget);
  });

  testWidgets('Approve activates the pending sign-up', (tester) async {
    final repo = await pumpPage(tester);
    expect(find.byTooltip('Approve'), findsOneWidget,
        reason: 'only the pending user has the quick approve button');

    await tester.tap(find.byTooltip('Approve'));
    await tester.pumpAndSettle();

    expect(repo.calls, contains('status:3:ACTIVE'));
    expect(find.text('nusrat can sign in now.'), findsOneWidget);
  });

  testWidgets('a trainer cannot approve', (tester) async {
    await pumpPage(tester, manage: false);
    expect(find.byTooltip('Approve'), findsNothing);
  });
}
