// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'exercise_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ExerciseModel _$ExerciseModelFromJson(Map<String, dynamic> json) {
  return _ExerciseModel.fromJson(json);
}

/// @nodoc
mixin _$ExerciseModel {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get muscleGroup => throw _privateConstructorUsedError;
  String? get targetMuscles => throw _privateConstructorUsedError;
  String? get equipment => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  List<String> get instructions => throw _privateConstructorUsedError;
  List<String> get safetyTips => throw _privateConstructorUsedError;
  String? get youtubeUrl => throw _privateConstructorUsedError;
  String? get youtubeVideoId => throw _privateConstructorUsedError;
  String? get modelUrl => throw _privateConstructorUsedError;
  String? get imageUrl => throw _privateConstructorUsedError;
  bool get custom => throw _privateConstructorUsedError;
  bool get editable => throw _privateConstructorUsedError;

  /// Serializes this ExerciseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ExerciseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExerciseModelCopyWith<ExerciseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExerciseModelCopyWith<$Res> {
  factory $ExerciseModelCopyWith(
          ExerciseModel value, $Res Function(ExerciseModel) then) =
      _$ExerciseModelCopyWithImpl<$Res, ExerciseModel>;
  @useResult
  $Res call(
      {int id,
      String name,
      String muscleGroup,
      String? targetMuscles,
      String? equipment,
      String? description,
      List<String> instructions,
      List<String> safetyTips,
      String? youtubeUrl,
      String? youtubeVideoId,
      String? modelUrl,
      String? imageUrl,
      bool custom,
      bool editable});
}

/// @nodoc
class _$ExerciseModelCopyWithImpl<$Res, $Val extends ExerciseModel>
    implements $ExerciseModelCopyWith<$Res> {
  _$ExerciseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ExerciseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? muscleGroup = null,
    Object? targetMuscles = freezed,
    Object? equipment = freezed,
    Object? description = freezed,
    Object? instructions = null,
    Object? safetyTips = null,
    Object? youtubeUrl = freezed,
    Object? youtubeVideoId = freezed,
    Object? modelUrl = freezed,
    Object? imageUrl = freezed,
    Object? custom = null,
    Object? editable = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      muscleGroup: null == muscleGroup
          ? _value.muscleGroup
          : muscleGroup // ignore: cast_nullable_to_non_nullable
              as String,
      targetMuscles: freezed == targetMuscles
          ? _value.targetMuscles
          : targetMuscles // ignore: cast_nullable_to_non_nullable
              as String?,
      equipment: freezed == equipment
          ? _value.equipment
          : equipment // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      instructions: null == instructions
          ? _value.instructions
          : instructions // ignore: cast_nullable_to_non_nullable
              as List<String>,
      safetyTips: null == safetyTips
          ? _value.safetyTips
          : safetyTips // ignore: cast_nullable_to_non_nullable
              as List<String>,
      youtubeUrl: freezed == youtubeUrl
          ? _value.youtubeUrl
          : youtubeUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      youtubeVideoId: freezed == youtubeVideoId
          ? _value.youtubeVideoId
          : youtubeVideoId // ignore: cast_nullable_to_non_nullable
              as String?,
      modelUrl: freezed == modelUrl
          ? _value.modelUrl
          : modelUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      custom: null == custom
          ? _value.custom
          : custom // ignore: cast_nullable_to_non_nullable
              as bool,
      editable: null == editable
          ? _value.editable
          : editable // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ExerciseModelImplCopyWith<$Res>
    implements $ExerciseModelCopyWith<$Res> {
  factory _$$ExerciseModelImplCopyWith(
          _$ExerciseModelImpl value, $Res Function(_$ExerciseModelImpl) then) =
      __$$ExerciseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String name,
      String muscleGroup,
      String? targetMuscles,
      String? equipment,
      String? description,
      List<String> instructions,
      List<String> safetyTips,
      String? youtubeUrl,
      String? youtubeVideoId,
      String? modelUrl,
      String? imageUrl,
      bool custom,
      bool editable});
}

/// @nodoc
class __$$ExerciseModelImplCopyWithImpl<$Res>
    extends _$ExerciseModelCopyWithImpl<$Res, _$ExerciseModelImpl>
    implements _$$ExerciseModelImplCopyWith<$Res> {
  __$$ExerciseModelImplCopyWithImpl(
      _$ExerciseModelImpl _value, $Res Function(_$ExerciseModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ExerciseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? muscleGroup = null,
    Object? targetMuscles = freezed,
    Object? equipment = freezed,
    Object? description = freezed,
    Object? instructions = null,
    Object? safetyTips = null,
    Object? youtubeUrl = freezed,
    Object? youtubeVideoId = freezed,
    Object? modelUrl = freezed,
    Object? imageUrl = freezed,
    Object? custom = null,
    Object? editable = null,
  }) {
    return _then(_$ExerciseModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      muscleGroup: null == muscleGroup
          ? _value.muscleGroup
          : muscleGroup // ignore: cast_nullable_to_non_nullable
              as String,
      targetMuscles: freezed == targetMuscles
          ? _value.targetMuscles
          : targetMuscles // ignore: cast_nullable_to_non_nullable
              as String?,
      equipment: freezed == equipment
          ? _value.equipment
          : equipment // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      instructions: null == instructions
          ? _value._instructions
          : instructions // ignore: cast_nullable_to_non_nullable
              as List<String>,
      safetyTips: null == safetyTips
          ? _value._safetyTips
          : safetyTips // ignore: cast_nullable_to_non_nullable
              as List<String>,
      youtubeUrl: freezed == youtubeUrl
          ? _value.youtubeUrl
          : youtubeUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      youtubeVideoId: freezed == youtubeVideoId
          ? _value.youtubeVideoId
          : youtubeVideoId // ignore: cast_nullable_to_non_nullable
              as String?,
      modelUrl: freezed == modelUrl
          ? _value.modelUrl
          : modelUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      custom: null == custom
          ? _value.custom
          : custom // ignore: cast_nullable_to_non_nullable
              as bool,
      editable: null == editable
          ? _value.editable
          : editable // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ExerciseModelImpl implements _ExerciseModel {
  const _$ExerciseModelImpl(
      {required this.id,
      required this.name,
      required this.muscleGroup,
      this.targetMuscles,
      this.equipment,
      this.description,
      final List<String> instructions = const [],
      final List<String> safetyTips = const [],
      this.youtubeUrl,
      this.youtubeVideoId,
      this.modelUrl,
      this.imageUrl,
      this.custom = false,
      this.editable = false})
      : _instructions = instructions,
        _safetyTips = safetyTips;

  factory _$ExerciseModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExerciseModelImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final String muscleGroup;
  @override
  final String? targetMuscles;
  @override
  final String? equipment;
  @override
  final String? description;
  final List<String> _instructions;
  @override
  @JsonKey()
  List<String> get instructions {
    if (_instructions is EqualUnmodifiableListView) return _instructions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_instructions);
  }

  final List<String> _safetyTips;
  @override
  @JsonKey()
  List<String> get safetyTips {
    if (_safetyTips is EqualUnmodifiableListView) return _safetyTips;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_safetyTips);
  }

  @override
  final String? youtubeUrl;
  @override
  final String? youtubeVideoId;
  @override
  final String? modelUrl;
  @override
  final String? imageUrl;
  @override
  @JsonKey()
  final bool custom;
  @override
  @JsonKey()
  final bool editable;

  @override
  String toString() {
    return 'ExerciseModel(id: $id, name: $name, muscleGroup: $muscleGroup, targetMuscles: $targetMuscles, equipment: $equipment, description: $description, instructions: $instructions, safetyTips: $safetyTips, youtubeUrl: $youtubeUrl, youtubeVideoId: $youtubeVideoId, modelUrl: $modelUrl, imageUrl: $imageUrl, custom: $custom, editable: $editable)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExerciseModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.muscleGroup, muscleGroup) ||
                other.muscleGroup == muscleGroup) &&
            (identical(other.targetMuscles, targetMuscles) ||
                other.targetMuscles == targetMuscles) &&
            (identical(other.equipment, equipment) ||
                other.equipment == equipment) &&
            (identical(other.description, description) ||
                other.description == description) &&
            const DeepCollectionEquality()
                .equals(other._instructions, _instructions) &&
            const DeepCollectionEquality()
                .equals(other._safetyTips, _safetyTips) &&
            (identical(other.youtubeUrl, youtubeUrl) ||
                other.youtubeUrl == youtubeUrl) &&
            (identical(other.youtubeVideoId, youtubeVideoId) ||
                other.youtubeVideoId == youtubeVideoId) &&
            (identical(other.modelUrl, modelUrl) ||
                other.modelUrl == modelUrl) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.custom, custom) || other.custom == custom) &&
            (identical(other.editable, editable) ||
                other.editable == editable));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      muscleGroup,
      targetMuscles,
      equipment,
      description,
      const DeepCollectionEquality().hash(_instructions),
      const DeepCollectionEquality().hash(_safetyTips),
      youtubeUrl,
      youtubeVideoId,
      modelUrl,
      imageUrl,
      custom,
      editable);

  /// Create a copy of ExerciseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExerciseModelImplCopyWith<_$ExerciseModelImpl> get copyWith =>
      __$$ExerciseModelImplCopyWithImpl<_$ExerciseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ExerciseModelImplToJson(
      this,
    );
  }
}

abstract class _ExerciseModel implements ExerciseModel {
  const factory _ExerciseModel(
      {required final int id,
      required final String name,
      required final String muscleGroup,
      final String? targetMuscles,
      final String? equipment,
      final String? description,
      final List<String> instructions,
      final List<String> safetyTips,
      final String? youtubeUrl,
      final String? youtubeVideoId,
      final String? modelUrl,
      final String? imageUrl,
      final bool custom,
      final bool editable}) = _$ExerciseModelImpl;

  factory _ExerciseModel.fromJson(Map<String, dynamic> json) =
      _$ExerciseModelImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  String get muscleGroup;
  @override
  String? get targetMuscles;
  @override
  String? get equipment;
  @override
  String? get description;
  @override
  List<String> get instructions;
  @override
  List<String> get safetyTips;
  @override
  String? get youtubeUrl;
  @override
  String? get youtubeVideoId;
  @override
  String? get modelUrl;
  @override
  String? get imageUrl;
  @override
  bool get custom;
  @override
  bool get editable;

  /// Create a copy of ExerciseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExerciseModelImplCopyWith<_$ExerciseModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
