import 'package:fitness_pro/core/theme/app_colors.dart';
import 'package:fitness_pro/core/theme/app_palette.dart';
import 'package:fitness_pro/domain/entities/birth_info_entity.dart';
import 'package:fitness_pro/domain/usecases/get_birth_info_usecase.dart';
import 'package:fitness_pro/domain/usecases/get_bmi_usecase.dart';
import 'package:fitness_pro/domain/usecases/save_birth_info_usecase.dart';
import 'package:fitness_pro/domain/usecases/save_bmi_usecase.dart';
import 'package:fitness_pro/presentation/blocs/age/age_cubit.dart';
import 'package:fitness_pro/presentation/blocs/bmi/bmi_cubit.dart';
import 'package:fitness_pro/presentation/widgets/age/age_calculator_card.dart';
import 'package:fitness_pro/presentation/widgets/bmi/bmi_card.dart';
import 'package:fitness_pro/presentation/widgets/bmi/body_stats.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fake_repositories.dart';

late BmiCubit _bmi;

Future<void> _pump(
  WidgetTester tester, {
  required FakeAgeRepository age,
  required FakeBmiRepository bmi,
  required Widget child,
}) async {
  _bmi = BmiCubit(GetBmiUseCase(bmi), SaveBmiUseCase(bmi))..load();
  await tester.pumpWidget(MaterialApp(
    theme: ThemeData(
      colorScheme: const ColorScheme.light(primary: AppColors.purple),
      extensions: const [AppPalette.light],
    ),
    home: Scaffold(
      body: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) =>
                AgeCubit(GetBirthInfoUseCase(age), SaveBirthInfoUseCase(age))
                  ..load(),
          ),
          BlocProvider.value(value: _bmi),
        ],
        child: SingleChildScrollView(child: child),
      ),
    ),
  ));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('age card shows only the years; details open on tap',
      (tester) async {
    final now = DateTime.now();
    final age = FakeAgeRepository()
      ..info =
          BirthInfoEntity(birthDateTime: DateTime(now.year - 25, 1, 1, 8, 30));
    await _pump(tester,
        age: age, bmi: FakeBmiRepository(), child: const AgeCalculatorCard());

    expect(find.textContaining('years old'), findsOneWidget);
    expect(find.textContaining('Born 1 Jan ${now.year - 25}'), findsOneWidget,
        reason: 'the birth date given at sign-up is shown too');
    expect(find.text('Seconds'), findsNothing);
    expect(find.text('Since birth'), findsNothing);

    await tester.tap(find.text('Tap to see details'));
    // The sheet ticks every second, so don't wait for it to settle.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('Seconds'), findsOneWidget);
    expect(find.text('Since birth'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('BMI card shows only the BMI; details open on tap',
      (tester) async {
    final bmi = FakeBmiRepository();
    await bmi.save(heightCm: 175, weightKg: 70, gender: 'MALE');
    await _pump(tester,
        age: FakeAgeRepository(), bmi: bmi, child: const BmiCard());

    expect(find.text('22.9', findRichText: true), findsNothing);
    expect(find.textContaining('22.9', findRichText: true), findsOneWidget);
    expect(find.text('Healthy range'), findsNothing);

    await tester.tap(find.text('Tap to see details'));
    await tester.pumpAndSettle();

    expect(find.text('Healthy range'), findsOneWidget);
    expect(find.text('BMI progress'), findsOneWidget);
  });

  testWidgets('body stats and weight progress follow saved BMI readings',
      (tester) async {
    final bmi = FakeBmiRepository();
    await bmi.save(heightCm: 175, weightKg: 74, gender: 'MALE');
    await _pump(
      tester,
      age: FakeAgeRepository(),
      bmi: bmi,
      child: const Column(children: [BodyStatsRow(), WeightProgressCard()]),
    );

    expect(find.textContaining('175', findRichText: true), findsOneWidget);
    expect(find.text('1 reading'), findsOneWidget);
    // Body stats tile, graph start and graph current.
    expect(find.text('74 kg'), findsNWidgets(3));

    // A new reading in the BMI calculator updates both right away.
    await _bmi.save(heightCm: 175, weightKg: 70.5, gender: 'MALE');
    await tester.pumpAndSettle();

    expect(find.text('2 readings'), findsOneWidget);
    expect(find.text('74 kg'), findsOneWidget); // start
    expect(find.text('70.5 kg'), findsNWidgets(2)); // tile + current
    expect(find.text('↓ 3.5 kg'), findsOneWidget);
  });
}
