import 'package:fitness_pro/domain/entities/diet_plan_entity.dart';
import 'package:fitness_pro/domain/usecases/delete_member_diet_plan_usecase.dart';
import 'package:fitness_pro/domain/usecases/get_member_diet_plan_usecase.dart';
import 'package:fitness_pro/domain/usecases/get_my_diet_day_usecase.dart';
import 'package:fitness_pro/domain/usecases/get_my_diet_plan_usecase.dart';
import 'package:fitness_pro/domain/usecases/save_member_diet_plan_usecase.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fake_repositories.dart';

void main() {
  late FakeDietRepository repo;
  setUp(() => repo = FakeDietRepository());

  final plan = DietPlanEntity(
    memberId: 12,
    memberName: 'rahim',
    title: 'Lean',
    planType: DietPlanType.daily,
    startDate: DateTime(2026, 12, 1),
  );

  test('member use cases read the chart and today', () async {
    expect(await GetMyDietPlanUseCase(repo)(), isNull);
    expect((await GetMyDietDayUseCase(repo)()).hasPlan, isFalse);
    expect(repo.calls, ['getMyPlan', 'getMyDay']);
  });

  test('trainer use cases get, save and delete a member chart', () async {
    expect(await GetMemberDietPlanUseCase(repo)(12), isNull);
    final saved = await SaveMemberDietPlanUseCase(repo)(plan);
    expect(saved.id, 1);
    await DeleteMemberDietPlanUseCase(repo)(12);
    expect(repo.calls, ['getMemberPlan:12', 'save:12', 'delete:12']);
    expect(repo.plan, isNull);
  });
}
