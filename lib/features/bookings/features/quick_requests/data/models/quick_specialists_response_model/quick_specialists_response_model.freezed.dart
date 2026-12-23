// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quick_specialists_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

QuickSpecialistsResponseModel _$QuickSpecialistsResponseModelFromJson(
    Map<String, dynamic> json) {
  return _QuickSpecialistsResponseModel.fromJson(json);
}

/// @nodoc
mixin _$QuickSpecialistsResponseModel {
  String? get message => throw _privateConstructorUsedError;
  QuickSpecialistsDataModel? get data => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $QuickSpecialistsResponseModelCopyWith<QuickSpecialistsResponseModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuickSpecialistsResponseModelCopyWith<$Res> {
  factory $QuickSpecialistsResponseModelCopyWith(
          QuickSpecialistsResponseModel value,
          $Res Function(QuickSpecialistsResponseModel) then) =
      _$QuickSpecialistsResponseModelCopyWithImpl<$Res,
          QuickSpecialistsResponseModel>;
  @useResult
  $Res call({String? message, QuickSpecialistsDataModel? data});

  $QuickSpecialistsDataModelCopyWith<$Res>? get data;
}

/// @nodoc
class _$QuickSpecialistsResponseModelCopyWithImpl<$Res,
        $Val extends QuickSpecialistsResponseModel>
    implements $QuickSpecialistsResponseModelCopyWith<$Res> {
  _$QuickSpecialistsResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
    Object? data = freezed,
  }) {
    return _then(_value.copyWith(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as QuickSpecialistsDataModel?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $QuickSpecialistsDataModelCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $QuickSpecialistsDataModelCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$QuickSpecialistsResponseModelImplCopyWith<$Res>
    implements $QuickSpecialistsResponseModelCopyWith<$Res> {
  factory _$$QuickSpecialistsResponseModelImplCopyWith(
          _$QuickSpecialistsResponseModelImpl value,
          $Res Function(_$QuickSpecialistsResponseModelImpl) then) =
      __$$QuickSpecialistsResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? message, QuickSpecialistsDataModel? data});

  @override
  $QuickSpecialistsDataModelCopyWith<$Res>? get data;
}

/// @nodoc
class __$$QuickSpecialistsResponseModelImplCopyWithImpl<$Res>
    extends _$QuickSpecialistsResponseModelCopyWithImpl<$Res,
        _$QuickSpecialistsResponseModelImpl>
    implements _$$QuickSpecialistsResponseModelImplCopyWith<$Res> {
  __$$QuickSpecialistsResponseModelImplCopyWithImpl(
      _$QuickSpecialistsResponseModelImpl _value,
      $Res Function(_$QuickSpecialistsResponseModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
    Object? data = freezed,
  }) {
    return _then(_$QuickSpecialistsResponseModelImpl(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as QuickSpecialistsDataModel?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$QuickSpecialistsResponseModelImpl
    implements _QuickSpecialistsResponseModel {
  const _$QuickSpecialistsResponseModelImpl({this.message, this.data});

  factory _$QuickSpecialistsResponseModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$QuickSpecialistsResponseModelImplFromJson(json);

  @override
  final String? message;
  @override
  final QuickSpecialistsDataModel? data;

  @override
  String toString() {
    return 'QuickSpecialistsResponseModel(message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuickSpecialistsResponseModelImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, message, data);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$QuickSpecialistsResponseModelImplCopyWith<
          _$QuickSpecialistsResponseModelImpl>
      get copyWith => __$$QuickSpecialistsResponseModelImplCopyWithImpl<
          _$QuickSpecialistsResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QuickSpecialistsResponseModelImplToJson(
      this,
    );
  }
}

abstract class _QuickSpecialistsResponseModel
    implements QuickSpecialistsResponseModel {
  const factory _QuickSpecialistsResponseModel(
          {final String? message, final QuickSpecialistsDataModel? data}) =
      _$QuickSpecialistsResponseModelImpl;

  factory _QuickSpecialistsResponseModel.fromJson(Map<String, dynamic> json) =
      _$QuickSpecialistsResponseModelImpl.fromJson;

  @override
  String? get message;
  @override
  QuickSpecialistsDataModel? get data;
  @override
  @JsonKey(ignore: true)
  _$$QuickSpecialistsResponseModelImplCopyWith<
          _$QuickSpecialistsResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

QuickSpecialistsDataModel _$QuickSpecialistsDataModelFromJson(
    Map<String, dynamic> json) {
  return _QuickSpecialistsDataModel.fromJson(json);
}

/// @nodoc
mixin _$QuickSpecialistsDataModel {
  List<QuickSpecialistModel?>? get specialists =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $QuickSpecialistsDataModelCopyWith<QuickSpecialistsDataModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuickSpecialistsDataModelCopyWith<$Res> {
  factory $QuickSpecialistsDataModelCopyWith(QuickSpecialistsDataModel value,
          $Res Function(QuickSpecialistsDataModel) then) =
      _$QuickSpecialistsDataModelCopyWithImpl<$Res, QuickSpecialistsDataModel>;
  @useResult
  $Res call({List<QuickSpecialistModel?>? specialists});
}

/// @nodoc
class _$QuickSpecialistsDataModelCopyWithImpl<$Res,
        $Val extends QuickSpecialistsDataModel>
    implements $QuickSpecialistsDataModelCopyWith<$Res> {
  _$QuickSpecialistsDataModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? specialists = freezed,
  }) {
    return _then(_value.copyWith(
      specialists: freezed == specialists
          ? _value.specialists
          : specialists // ignore: cast_nullable_to_non_nullable
              as List<QuickSpecialistModel?>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$QuickSpecialistsDataModelImplCopyWith<$Res>
    implements $QuickSpecialistsDataModelCopyWith<$Res> {
  factory _$$QuickSpecialistsDataModelImplCopyWith(
          _$QuickSpecialistsDataModelImpl value,
          $Res Function(_$QuickSpecialistsDataModelImpl) then) =
      __$$QuickSpecialistsDataModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<QuickSpecialistModel?>? specialists});
}

/// @nodoc
class __$$QuickSpecialistsDataModelImplCopyWithImpl<$Res>
    extends _$QuickSpecialistsDataModelCopyWithImpl<$Res,
        _$QuickSpecialistsDataModelImpl>
    implements _$$QuickSpecialistsDataModelImplCopyWith<$Res> {
  __$$QuickSpecialistsDataModelImplCopyWithImpl(
      _$QuickSpecialistsDataModelImpl _value,
      $Res Function(_$QuickSpecialistsDataModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? specialists = freezed,
  }) {
    return _then(_$QuickSpecialistsDataModelImpl(
      specialists: freezed == specialists
          ? _value._specialists
          : specialists // ignore: cast_nullable_to_non_nullable
              as List<QuickSpecialistModel?>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$QuickSpecialistsDataModelImpl implements _QuickSpecialistsDataModel {
  const _$QuickSpecialistsDataModelImpl(
      {final List<QuickSpecialistModel?>? specialists})
      : _specialists = specialists;

  factory _$QuickSpecialistsDataModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuickSpecialistsDataModelImplFromJson(json);

  final List<QuickSpecialistModel?>? _specialists;
  @override
  List<QuickSpecialistModel?>? get specialists {
    final value = _specialists;
    if (value == null) return null;
    if (_specialists is EqualUnmodifiableListView) return _specialists;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'QuickSpecialistsDataModel(specialists: $specialists)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuickSpecialistsDataModelImpl &&
            const DeepCollectionEquality()
                .equals(other._specialists, _specialists));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_specialists));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$QuickSpecialistsDataModelImplCopyWith<_$QuickSpecialistsDataModelImpl>
      get copyWith => __$$QuickSpecialistsDataModelImplCopyWithImpl<
          _$QuickSpecialistsDataModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QuickSpecialistsDataModelImplToJson(
      this,
    );
  }
}

abstract class _QuickSpecialistsDataModel implements QuickSpecialistsDataModel {
  const factory _QuickSpecialistsDataModel(
          {final List<QuickSpecialistModel?>? specialists}) =
      _$QuickSpecialistsDataModelImpl;

  factory _QuickSpecialistsDataModel.fromJson(Map<String, dynamic> json) =
      _$QuickSpecialistsDataModelImpl.fromJson;

  @override
  List<QuickSpecialistModel?>? get specialists;
  @override
  @JsonKey(ignore: true)
  _$$QuickSpecialistsDataModelImplCopyWith<_$QuickSpecialistsDataModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

QuickSpecialistModel _$QuickSpecialistModelFromJson(Map<String, dynamic> json) {
  return _QuickSpecialistModel.fromJson(json);
}

/// @nodoc
mixin _$QuickSpecialistModel {
  @JsonKey(fromJson: parseFlexibleInt)
  int? get id => throw _privateConstructorUsedError;
  LocalizationModel? get name => throw _privateConstructorUsedError;
  String? get photo => throw _privateConstructorUsedError;
  String? get availability => throw _privateConstructorUsedError;
  @JsonKey(name: 'available_from')
  String? get availableFrom => throw _privateConstructorUsedError;
  List<String>? get slots => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $QuickSpecialistModelCopyWith<QuickSpecialistModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuickSpecialistModelCopyWith<$Res> {
  factory $QuickSpecialistModelCopyWith(QuickSpecialistModel value,
          $Res Function(QuickSpecialistModel) then) =
      _$QuickSpecialistModelCopyWithImpl<$Res, QuickSpecialistModel>;
  @useResult
  $Res call(
      {@JsonKey(fromJson: parseFlexibleInt) int? id,
      LocalizationModel? name,
      String? photo,
      String? availability,
      @JsonKey(name: 'available_from') String? availableFrom,
      List<String>? slots});

  $LocalizationModelCopyWith<$Res>? get name;
}

/// @nodoc
class _$QuickSpecialistModelCopyWithImpl<$Res,
        $Val extends QuickSpecialistModel>
    implements $QuickSpecialistModelCopyWith<$Res> {
  _$QuickSpecialistModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? photo = freezed,
    Object? availability = freezed,
    Object? availableFrom = freezed,
    Object? slots = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as LocalizationModel?,
      photo: freezed == photo
          ? _value.photo
          : photo // ignore: cast_nullable_to_non_nullable
              as String?,
      availability: freezed == availability
          ? _value.availability
          : availability // ignore: cast_nullable_to_non_nullable
              as String?,
      availableFrom: freezed == availableFrom
          ? _value.availableFrom
          : availableFrom // ignore: cast_nullable_to_non_nullable
              as String?,
      slots: freezed == slots
          ? _value.slots
          : slots // ignore: cast_nullable_to_non_nullable
              as List<String>?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $LocalizationModelCopyWith<$Res>? get name {
    if (_value.name == null) {
      return null;
    }

    return $LocalizationModelCopyWith<$Res>(_value.name!, (value) {
      return _then(_value.copyWith(name: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$QuickSpecialistModelImplCopyWith<$Res>
    implements $QuickSpecialistModelCopyWith<$Res> {
  factory _$$QuickSpecialistModelImplCopyWith(_$QuickSpecialistModelImpl value,
          $Res Function(_$QuickSpecialistModelImpl) then) =
      __$$QuickSpecialistModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(fromJson: parseFlexibleInt) int? id,
      LocalizationModel? name,
      String? photo,
      String? availability,
      @JsonKey(name: 'available_from') String? availableFrom,
      List<String>? slots});

  @override
  $LocalizationModelCopyWith<$Res>? get name;
}

/// @nodoc
class __$$QuickSpecialistModelImplCopyWithImpl<$Res>
    extends _$QuickSpecialistModelCopyWithImpl<$Res, _$QuickSpecialistModelImpl>
    implements _$$QuickSpecialistModelImplCopyWith<$Res> {
  __$$QuickSpecialistModelImplCopyWithImpl(_$QuickSpecialistModelImpl _value,
      $Res Function(_$QuickSpecialistModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? photo = freezed,
    Object? availability = freezed,
    Object? availableFrom = freezed,
    Object? slots = freezed,
  }) {
    return _then(_$QuickSpecialistModelImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as LocalizationModel?,
      photo: freezed == photo
          ? _value.photo
          : photo // ignore: cast_nullable_to_non_nullable
              as String?,
      availability: freezed == availability
          ? _value.availability
          : availability // ignore: cast_nullable_to_non_nullable
              as String?,
      availableFrom: freezed == availableFrom
          ? _value.availableFrom
          : availableFrom // ignore: cast_nullable_to_non_nullable
              as String?,
      slots: freezed == slots
          ? _value._slots
          : slots // ignore: cast_nullable_to_non_nullable
              as List<String>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$QuickSpecialistModelImpl implements _QuickSpecialistModel {
  const _$QuickSpecialistModelImpl(
      {@JsonKey(fromJson: parseFlexibleInt) this.id,
      this.name,
      this.photo,
      this.availability,
      @JsonKey(name: 'available_from') this.availableFrom,
      final List<String>? slots})
      : _slots = slots;

  factory _$QuickSpecialistModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuickSpecialistModelImplFromJson(json);

  @override
  @JsonKey(fromJson: parseFlexibleInt)
  final int? id;
  @override
  final LocalizationModel? name;
  @override
  final String? photo;
  @override
  final String? availability;
  @override
  @JsonKey(name: 'available_from')
  final String? availableFrom;
  final List<String>? _slots;
  @override
  List<String>? get slots {
    final value = _slots;
    if (value == null) return null;
    if (_slots is EqualUnmodifiableListView) return _slots;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'QuickSpecialistModel(id: $id, name: $name, photo: $photo, availability: $availability, availableFrom: $availableFrom, slots: $slots)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuickSpecialistModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.photo, photo) || other.photo == photo) &&
            (identical(other.availability, availability) ||
                other.availability == availability) &&
            (identical(other.availableFrom, availableFrom) ||
                other.availableFrom == availableFrom) &&
            const DeepCollectionEquality().equals(other._slots, _slots));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, photo, availability,
      availableFrom, const DeepCollectionEquality().hash(_slots));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$QuickSpecialistModelImplCopyWith<_$QuickSpecialistModelImpl>
      get copyWith =>
          __$$QuickSpecialistModelImplCopyWithImpl<_$QuickSpecialistModelImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QuickSpecialistModelImplToJson(
      this,
    );
  }
}

abstract class _QuickSpecialistModel implements QuickSpecialistModel {
  const factory _QuickSpecialistModel(
      {@JsonKey(fromJson: parseFlexibleInt) final int? id,
      final LocalizationModel? name,
      final String? photo,
      final String? availability,
      @JsonKey(name: 'available_from') final String? availableFrom,
      final List<String>? slots}) = _$QuickSpecialistModelImpl;

  factory _QuickSpecialistModel.fromJson(Map<String, dynamic> json) =
      _$QuickSpecialistModelImpl.fromJson;

  @override
  @JsonKey(fromJson: parseFlexibleInt)
  int? get id;
  @override
  LocalizationModel? get name;
  @override
  String? get photo;
  @override
  String? get availability;
  @override
  @JsonKey(name: 'available_from')
  String? get availableFrom;
  @override
  List<String>? get slots;
  @override
  @JsonKey(ignore: true)
  _$$QuickSpecialistModelImplCopyWith<_$QuickSpecialistModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
