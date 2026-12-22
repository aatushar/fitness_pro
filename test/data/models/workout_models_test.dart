import 'dart:convert';

import 'package:fitness_pro/data/models/day_workout_model.dart';
import 'package:fitness_pro/data/models/exercise_model.dart';
import 'package:fitness_pro/data/models/member_workout_progress_model.dart';
import 'package:fitness_pro/data/models/month_workout_model.dart';
import 'package:fitness_pro/data/models/week_workout_model.dart';
import 'package:fitness_pro/data/models/workout_day_model.dart';
import 'package:fitness_pro/data/models/workout_exercise_model.dart';
import 'package:fitness_pro/data/models/workout_plan_model.dart';
import 'package:fitness_pro/data/models/workout_progress_model.dart';
import 'package:fitness_pro/domain/entities/day_workout_entity.dart';
import 'package:fitness_pro/domain/entities/workout_exercise_entity.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('ExerciseModel.fromJson maps every field, and repairs mojibake text',
      () {
    // Simulates the real bug: UTF-8 bytes decoded as Latin-1 on the way from the server.
    const original = 'স্কোয়াট';
    final mojibake = latin1.decode(utf8.encode(original));

    final entity = ExerciseModel.fromJson({
      'id': 1,
      'name': mojibake,
      'muscleGroup': 'Chest',
      'targetMuscles': 'Chest, Shoulders',
      'equipment': 'Barbell',
      'description': 'A compound lift.',
      'instructions': ['Step one.', 'Step two.'],
      'safetyTips': ['Use a spotter.'],
      'youtubeUrl': 'https://www.youtube.com/watch?v=abc12345678',
      'youtubeVideoId': 'abc12345678',
      'modelUrl': 'https://cdn.example.com/m.glb',
      'imageUrl': 'https://cdn.example.com/p.png',
      'custom': true,
      'editable': true,
    }).toEntity();

    expect(entity.id, 1);
    expect(entity.name, original);
    expect(entity.muscleGroup, 'Chest');
    expect(entity.instructions, ['Step one.', 'Step two.']);
    expect(entity.safetyTips, ['Use a spotter.']);
    expect(entity.hasVideo, isTrue);
    expect(entity.hasModel, isTrue);
    expect(entity.custom, isTrue);
    expect(entity.editable, isTrue);
  });

  test('ExerciseModel.fromJson with no media and no instructions', () {
    final entity = ExerciseModel.fromJson({
      'id': 2,
      'name': 'Jumping Jack',
      'muscleGroup': 'Cardio',
    }).toEntity();

    expect(entity.hasVideo, isFalse);
    expect(entity.hasModel, isFalse);
    expect(entity.instructions, isEmpty);
    expect(entity.safetyTips, isEmpty);
  });

  test(
      'WorkoutExerciseModel.fromJson carries the library snapshot and completion',
      () {
    final entity = WorkoutExerciseModel.fromJson({
      'exerciseId': 10,
      'libraryExerciseId': 1,
      'name': 'Bench Press',
      'muscleGroup': 'Chest',
      'equipment': 'Barbell',
      'sets': 4,
      'reps': '10',
      'weightKg': 60.5,
      'restSeconds': 90,
      'durationSeconds': null,
      'notes': 'Go slow.',
      'imageUrl': 'https://cdn.example.com/p.png',
      'completed': true,
    }).toEntity();

    expect(entity.exerciseId, 10);
    expect(entity.libraryExerciseId, 1);
    expect(entity.weightKg, 60.5);
    expect(entity.completed, isTrue);
  });

  test(
      'WorkoutExerciseEntity.toRequestJson omits name/muscleGroup/equipment for a library exercise',
      () {
    const libraryExercise = WorkoutExerciseEntity(
      exerciseId: 10,
      libraryExerciseId: 1,
      name: 'Bench Press',
      muscleGroup: 'Chest',
      equipment: 'Barbell',
      sets: 4,
      reps: '10',
    );
    final json = libraryExercise.toRequestJson();

    expect(json['exerciseId'], 10);
    expect(json['libraryExerciseId'], 1);
    expect(json.containsKey('name'), isFalse);
    expect(json.containsKey('muscleGroup'), isFalse);
  });

  test(
      'WorkoutExerciseEntity.toRequestJson keeps name/muscleGroup for a free-text exercise',
      () {
    const custom =
        WorkoutExerciseEntity(name: 'Sled Push', muscleGroup: 'Legs', sets: 3);
    final json = custom.toRequestJson();

    expect(json.containsKey('exerciseId'), isFalse);
    expect(json['libraryExerciseId'], isNull);
    expect(json['name'], 'Sled Push');
    expect(json['muscleGroup'], 'Legs');
  });

  test('WorkoutDayModel (editor day) round-trips date, locked and exercises',
      () {
    final entity = WorkoutDayModel.fromJson({
      'date': '2026-12-21',
      'dayOfWeek': 'MONDAY',
      'restDay': false,
      'dayTitle': 'Push Day',
      'locked': true,
      'completedCount': 1,
      'totalCount': 2,
      'exercises': [
        {'exerciseId': 1, 'name': 'Push-Up', 'completed': true},
      ],
    }).toEntity();

    expect(entity.date, DateTime(2026, 12, 21));
    expect(entity.locked, isTrue);
    expect(entity.dayTitle, 'Push Day');
    expect(entity.exercises, hasLength(1));

    final request = entity.toRequestJson();
    expect(request['date'], '2026-12-21');
    expect(request['restDay'], isFalse);
  });

  test('WorkoutPlanModel.fromJson maps startDate/endDate/today', () {
    final entity = WorkoutPlanModel.fromJson({
      'planId': 5,
      'memberId': 1,
      'memberName': 'Nafis',
      'title': 'Strength Builder',
      'startDate': '2026-12-01',
      'endDate': '2026-12-31',
      'today': '2026-12-21',
      'days': [],
    }).toEntity();

    expect(entity.startDate, DateTime(2026, 12, 1));
    expect(entity.endDate, DateTime(2026, 12, 31));
    expect(entity.today, DateTime(2026, 12, 21));
  });

  test('DayWorkoutModel.fromJson maps the WORKOUT/REST/NONE status', () {
    WorkoutDayStatus statusFor(String status) => DayWorkoutModel.fromJson({
          'date': '2026-12-21',
          'dayOfWeek': 'MONDAY',
          'hasPlan': true,
          'restDay': status == 'REST',
          'status': status,
        }).toEntity().status;

    expect(statusFor('WORKOUT'), WorkoutDayStatus.workout);
    expect(statusFor('REST'), WorkoutDayStatus.rest);
    expect(statusFor('NONE'), WorkoutDayStatus.none);
  });

  test('WeekWorkoutEntity days still expose a derived dayOfWeek', () {
    final entity = WeekWorkoutModel.fromJson({
      'hasPlan': true,
      'weekStart': '2026-12-14',
      'weekEnd': '2026-12-20',
      'days': [
        {'date': '2026-12-14', 'dayOfWeek': 'MONDAY', 'hasPlan': true},
      ],
    }).toEntity();

    expect(entity.days.single.dayOfWeek, 'MONDAY');
  });

  test('WorkoutProgressModel.fromJson maps nested day/week/month periods', () {
    final entity = WorkoutProgressModel.fromJson({
      'date': '2026-12-21',
      'day': {
        'from': '2026-12-21',
        'to': '2026-12-21',
        'completed': 1,
        'total': 2,
        'percent': 50
      },
      'week': {
        'from': '2026-12-14',
        'to': '2026-12-20',
        'completed': 3,
        'total': 6,
        'percent': 50
      },
      'month': {
        'from': '2026-12-01',
        'to': '2026-12-31',
        'completed': 10,
        'total': 20,
        'percent': 50
      },
      'totalScheduled': 20,
      'totalCompleted': 10,
      'totalPending': 10,
      'missed': 2,
    }).toEntity();

    expect(entity.day.percent, 50);
    expect(entity.week.total, 6);
    expect(entity.missed, 2);
  });

  test('MonthWorkoutModel.fromJson nests days and progress', () {
    final entity = MonthWorkoutModel.fromJson({
      'hasPlan': true,
      'planTitle': 'Strength Builder',
      'month': '2026-12',
      'monthStart': '2026-12-01',
      'monthEnd': '2026-12-31',
      'today': '2026-12-21',
      'days': [
        {
          'date': '2026-12-21',
          'dayOfWeek': 'MONDAY',
          'hasPlan': true,
          'status': 'WORKOUT'
        },
      ],
      'progress': {
        'date': '2026-12-21',
        'day': {
          'from': '2026-12-21',
          'to': '2026-12-21',
          'completed': 0,
          'total': 0,
          'percent': 0
        },
        'week': {
          'from': '2026-12-14',
          'to': '2026-12-20',
          'completed': 0,
          'total': 0,
          'percent': 0
        },
        'month': {
          'from': '2026-12-01',
          'to': '2026-12-31',
          'completed': 0,
          'total': 0,
          'percent': 0
        },
      },
    }).toEntity();

    expect(entity.today, DateTime(2026, 12, 21));
    expect(entity.days.single.status, WorkoutDayStatus.workout);
  });

  test('MemberWorkoutProgressModel.fromJson maps a trainer-facing summary row',
      () {
    final entity = MemberWorkoutProgressModel.fromJson({
      'memberId': 4,
      'memberName': 'Rakib',
      'hasPlan': true,
      'planTitle': 'Strength Builder',
      'month': {
        'from': '2026-12-01',
        'to': '2026-12-31',
        'completed': 5,
        'total': 12,
        'percent': 41
      },
      'missed': 3,
      'lastCompletedAt': '2026-12-20T18:00:00',
    }).toEntity();

    expect(entity.memberName, 'Rakib');
    expect(entity.month.percent, 41);
    expect(entity.missed, 3);
    expect(entity.lastCompletedAt, DateTime(2026, 12, 20, 18));
  });
}
