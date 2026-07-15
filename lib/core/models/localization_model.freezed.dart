// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'localization_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

LocalizationModel _$LocalizationModelFromJson(Map<String, dynamic> json) {
  return _LocalizationModel.fromJson(json);
}

/// @nodoc
mixin _$LocalizationModel {
  @JsonKey(name: "en")
  String? get en => throw _privateConstructorUsedError;
  @JsonKey(name: "ar")
  String? get ar => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LocalizationModelCopyWith<LocalizationModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LocalizationModelCopyWith<$Res> {
  factory $LocalizationModelCopyWith(
          LocalizationModel value, $Res Function(LocalizationModel) then) =
      _$LocalizationModelCopyWithImpl<$Res, LocalizationModel>;
  @useResult
  $Res call({@JsonKey(name: "en") String? en, @JsonKey(name: "ar") String? ar});
}

/// @nodoc
class _$LocalizationModelCopyWithImpl<$Res, $Val extends LocalizationModel>
    implements $LocalizationModelCopyWith<$Res> {
  _$LocalizationModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? en = freezed,
    Object? ar = freezed,
  }) {
    return _then(_value.copyWith(
      en: freezed == en
          ? _value.en
          : en // ignore: cast_nullable_to_non_nullable
              as String?,
      ar: freezed == ar
          ? _value.ar
          : ar // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LocalizationModelImplCopyWith<$Res>
    implements $LocalizationModelCopyWith<$Res> {
  factory _$$LocalizationModelImplCopyWith(_$LocalizationModelImpl value,
          $Res Function(_$LocalizationModelImpl) then) =
      __$$LocalizationModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(name: "en") String? en, @JsonKey(name: "ar") String? ar});
}

/// @nodoc
class __$$LocalizationModelImplCopyWithImpl<$Res>
    extends _$LocalizationModelCopyWithImpl<$Res, _$LocalizationModelImpl>
    implements _$$LocalizationModelImplCopyWith<$Res> {
  __$$LocalizationModelImplCopyWithImpl(_$LocalizationModelImpl _value,
      $Res Function(_$LocalizationModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? en = freezed,
    Object? ar = freezed,
  }) {
    return _then(_$LocalizationModelImpl(
      en: freezed == en
          ? _value.en
          : en // ignore: cast_nullable_to_non_nullable
              as String?,
      ar: freezed == ar
          ? _value.ar
          : ar // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LocalizationModelImpl implements _LocalizationModel {
  const _$LocalizationModelImpl(
      {@JsonKey(name: "en") this.en, @JsonKey(name: "ar") this.ar});

  factory _$LocalizationModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$LocalizationModelImplFromJson(json);

  @override
  @JsonKey(name: "en")
  final String? en;
  @override
  @JsonKey(name: "ar")
  final String? ar;

  @override
  String toString() {
    return 'LocalizationModel(en: $en, ar: $ar)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LocalizationModelImpl &&
            (identical(other.en, en) || other.en == en) &&
            (identical(other.ar, ar) || other.ar == ar));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, en, ar);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LocalizationModelImplCopyWith<_$LocalizationModelImpl> get copyWith =>
      __$$LocalizationModelImplCopyWithImpl<_$LocalizationModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LocalizationModelImplToJson(
      this,
    );
  }
}

abstract class _LocalizationModel implements LocalizationModel {
  const factory _LocalizationModel(
      {@JsonKey(name: "en") final String? en,
      @JsonKey(name: "ar") final String? ar}) = _$LocalizationModelImpl;

  factory _LocalizationModel.fromJson(Map<String, dynamic> json) =
      _$LocalizationModelImpl.fromJson;

  @override
  @JsonKey(name: "en")
  String? get en;
  @override
  @JsonKey(name: "ar")
  String? get ar;
  @override
  @JsonKey(ignore: true)
  _$$LocalizationModelImplCopyWith<_$LocalizationModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
