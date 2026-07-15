// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

LoginResponseModel _$LoginResponseModelFromJson(Map<String, dynamic> json) {
  return _LoginResponseModel.fromJson(json);
}

/// @nodoc
mixin _$LoginResponseModel {
  @JsonKey(name: 'center')
  List<CenterData?>? get center => throw _privateConstructorUsedError;
  @JsonKey(name: 'cashier')
  List<CashierData?>? get cashier => throw _privateConstructorUsedError;
  @JsonKey(name: 'token')
  String? get token => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LoginResponseModelCopyWith<LoginResponseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LoginResponseModelCopyWith<$Res> {
  factory $LoginResponseModelCopyWith(
          LoginResponseModel value, $Res Function(LoginResponseModel) then) =
      _$LoginResponseModelCopyWithImpl<$Res, LoginResponseModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'center') List<CenterData?>? center,
      @JsonKey(name: 'cashier') List<CashierData?>? cashier,
      @JsonKey(name: 'token') String? token});
}

/// @nodoc
class _$LoginResponseModelCopyWithImpl<$Res, $Val extends LoginResponseModel>
    implements $LoginResponseModelCopyWith<$Res> {
  _$LoginResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? center = freezed,
    Object? cashier = freezed,
    Object? token = freezed,
  }) {
    return _then(_value.copyWith(
      center: freezed == center
          ? _value.center
          : center // ignore: cast_nullable_to_non_nullable
              as List<CenterData?>?,
      cashier: freezed == cashier
          ? _value.cashier
          : cashier // ignore: cast_nullable_to_non_nullable
              as List<CashierData?>?,
      token: freezed == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LoginResponseModelImplCopyWith<$Res>
    implements $LoginResponseModelCopyWith<$Res> {
  factory _$$LoginResponseModelImplCopyWith(_$LoginResponseModelImpl value,
          $Res Function(_$LoginResponseModelImpl) then) =
      __$$LoginResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'center') List<CenterData?>? center,
      @JsonKey(name: 'cashier') List<CashierData?>? cashier,
      @JsonKey(name: 'token') String? token});
}

/// @nodoc
class __$$LoginResponseModelImplCopyWithImpl<$Res>
    extends _$LoginResponseModelCopyWithImpl<$Res, _$LoginResponseModelImpl>
    implements _$$LoginResponseModelImplCopyWith<$Res> {
  __$$LoginResponseModelImplCopyWithImpl(_$LoginResponseModelImpl _value,
      $Res Function(_$LoginResponseModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? center = freezed,
    Object? cashier = freezed,
    Object? token = freezed,
  }) {
    return _then(_$LoginResponseModelImpl(
      center: freezed == center
          ? _value._center
          : center // ignore: cast_nullable_to_non_nullable
              as List<CenterData?>?,
      cashier: freezed == cashier
          ? _value._cashier
          : cashier // ignore: cast_nullable_to_non_nullable
              as List<CashierData?>?,
      token: freezed == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LoginResponseModelImpl implements _LoginResponseModel {
  const _$LoginResponseModelImpl(
      {@JsonKey(name: 'center') final List<CenterData?>? center,
      @JsonKey(name: 'cashier') final List<CashierData?>? cashier,
      @JsonKey(name: 'token') this.token})
      : _center = center,
        _cashier = cashier;

  factory _$LoginResponseModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$LoginResponseModelImplFromJson(json);

  final List<CenterData?>? _center;
  @override
  @JsonKey(name: 'center')
  List<CenterData?>? get center {
    final value = _center;
    if (value == null) return null;
    if (_center is EqualUnmodifiableListView) return _center;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<CashierData?>? _cashier;
  @override
  @JsonKey(name: 'cashier')
  List<CashierData?>? get cashier {
    final value = _cashier;
    if (value == null) return null;
    if (_cashier is EqualUnmodifiableListView) return _cashier;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: 'token')
  final String? token;

  @override
  String toString() {
    return 'LoginResponseModel(center: $center, cashier: $cashier, token: $token)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoginResponseModelImpl &&
            const DeepCollectionEquality().equals(other._center, _center) &&
            const DeepCollectionEquality().equals(other._cashier, _cashier) &&
            (identical(other.token, token) || other.token == token));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_center),
      const DeepCollectionEquality().hash(_cashier),
      token);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoginResponseModelImplCopyWith<_$LoginResponseModelImpl> get copyWith =>
      __$$LoginResponseModelImplCopyWithImpl<_$LoginResponseModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LoginResponseModelImplToJson(
      this,
    );
  }
}

abstract class _LoginResponseModel implements LoginResponseModel {
  const factory _LoginResponseModel(
      {@JsonKey(name: 'center') final List<CenterData?>? center,
      @JsonKey(name: 'cashier') final List<CashierData?>? cashier,
      @JsonKey(name: 'token') final String? token}) = _$LoginResponseModelImpl;

  factory _LoginResponseModel.fromJson(Map<String, dynamic> json) =
      _$LoginResponseModelImpl.fromJson;

  @override
  @JsonKey(name: 'center')
  List<CenterData?>? get center;
  @override
  @JsonKey(name: 'cashier')
  List<CashierData?>? get cashier;
  @override
  @JsonKey(name: 'token')
  String? get token;
  @override
  @JsonKey(ignore: true)
  _$$LoginResponseModelImplCopyWith<_$LoginResponseModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CashierData _$CashierDataFromJson(Map<String, dynamic> json) {
  return _CashierData.fromJson(json);
}

/// @nodoc
mixin _$CashierData {
  @JsonKey(name: 'id')
  int? get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'name')
  LocalizedName? get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'photo_url')
  String? get photoUrl => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CashierDataCopyWith<CashierData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CashierDataCopyWith<$Res> {
  factory $CashierDataCopyWith(
          CashierData value, $Res Function(CashierData) then) =
      _$CashierDataCopyWithImpl<$Res, CashierData>;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') int? id,
      @JsonKey(name: 'name') LocalizedName? name,
      @JsonKey(name: 'photo_url') String? photoUrl});

  $LocalizedNameCopyWith<$Res>? get name;
}

/// @nodoc
class _$CashierDataCopyWithImpl<$Res, $Val extends CashierData>
    implements $CashierDataCopyWith<$Res> {
  _$CashierDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? photoUrl = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as LocalizedName?,
      photoUrl: freezed == photoUrl
          ? _value.photoUrl
          : photoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $LocalizedNameCopyWith<$Res>? get name {
    if (_value.name == null) {
      return null;
    }

    return $LocalizedNameCopyWith<$Res>(_value.name!, (value) {
      return _then(_value.copyWith(name: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CashierDataImplCopyWith<$Res>
    implements $CashierDataCopyWith<$Res> {
  factory _$$CashierDataImplCopyWith(
          _$CashierDataImpl value, $Res Function(_$CashierDataImpl) then) =
      __$$CashierDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') int? id,
      @JsonKey(name: 'name') LocalizedName? name,
      @JsonKey(name: 'photo_url') String? photoUrl});

  @override
  $LocalizedNameCopyWith<$Res>? get name;
}

/// @nodoc
class __$$CashierDataImplCopyWithImpl<$Res>
    extends _$CashierDataCopyWithImpl<$Res, _$CashierDataImpl>
    implements _$$CashierDataImplCopyWith<$Res> {
  __$$CashierDataImplCopyWithImpl(
      _$CashierDataImpl _value, $Res Function(_$CashierDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? photoUrl = freezed,
  }) {
    return _then(_$CashierDataImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as LocalizedName?,
      photoUrl: freezed == photoUrl
          ? _value.photoUrl
          : photoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CashierDataImpl implements _CashierData {
  const _$CashierDataImpl(
      {@JsonKey(name: 'id') this.id,
      @JsonKey(name: 'name') this.name,
      @JsonKey(name: 'photo_url') this.photoUrl});

  factory _$CashierDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$CashierDataImplFromJson(json);

  @override
  @JsonKey(name: 'id')
  final int? id;
  @override
  @JsonKey(name: 'name')
  final LocalizedName? name;
  @override
  @JsonKey(name: 'photo_url')
  final String? photoUrl;

  @override
  String toString() {
    return 'CashierData(id: $id, name: $name, photoUrl: $photoUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CashierDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.photoUrl, photoUrl) ||
                other.photoUrl == photoUrl));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, photoUrl);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CashierDataImplCopyWith<_$CashierDataImpl> get copyWith =>
      __$$CashierDataImplCopyWithImpl<_$CashierDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CashierDataImplToJson(
      this,
    );
  }
}

abstract class _CashierData implements CashierData {
  const factory _CashierData(
      {@JsonKey(name: 'id') final int? id,
      @JsonKey(name: 'name') final LocalizedName? name,
      @JsonKey(name: 'photo_url') final String? photoUrl}) = _$CashierDataImpl;

  factory _CashierData.fromJson(Map<String, dynamic> json) =
      _$CashierDataImpl.fromJson;

  @override
  @JsonKey(name: 'id')
  int? get id;
  @override
  @JsonKey(name: 'name')
  LocalizedName? get name;
  @override
  @JsonKey(name: 'photo_url')
  String? get photoUrl;
  @override
  @JsonKey(ignore: true)
  _$$CashierDataImplCopyWith<_$CashierDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LocalizedName _$LocalizedNameFromJson(Map<String, dynamic> json) {
  return _LocalizedName.fromJson(json);
}

/// @nodoc
mixin _$LocalizedName {
  @JsonKey(name: 'en')
  String? get en => throw _privateConstructorUsedError;
  @JsonKey(name: 'ar')
  String? get ar => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LocalizedNameCopyWith<LocalizedName> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LocalizedNameCopyWith<$Res> {
  factory $LocalizedNameCopyWith(
          LocalizedName value, $Res Function(LocalizedName) then) =
      _$LocalizedNameCopyWithImpl<$Res, LocalizedName>;
  @useResult
  $Res call({@JsonKey(name: 'en') String? en, @JsonKey(name: 'ar') String? ar});
}

/// @nodoc
class _$LocalizedNameCopyWithImpl<$Res, $Val extends LocalizedName>
    implements $LocalizedNameCopyWith<$Res> {
  _$LocalizedNameCopyWithImpl(this._value, this._then);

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
abstract class _$$LocalizedNameImplCopyWith<$Res>
    implements $LocalizedNameCopyWith<$Res> {
  factory _$$LocalizedNameImplCopyWith(
          _$LocalizedNameImpl value, $Res Function(_$LocalizedNameImpl) then) =
      __$$LocalizedNameImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(name: 'en') String? en, @JsonKey(name: 'ar') String? ar});
}

/// @nodoc
class __$$LocalizedNameImplCopyWithImpl<$Res>
    extends _$LocalizedNameCopyWithImpl<$Res, _$LocalizedNameImpl>
    implements _$$LocalizedNameImplCopyWith<$Res> {
  __$$LocalizedNameImplCopyWithImpl(
      _$LocalizedNameImpl _value, $Res Function(_$LocalizedNameImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? en = freezed,
    Object? ar = freezed,
  }) {
    return _then(_$LocalizedNameImpl(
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
class _$LocalizedNameImpl implements _LocalizedName {
  const _$LocalizedNameImpl(
      {@JsonKey(name: 'en') this.en, @JsonKey(name: 'ar') this.ar});

  factory _$LocalizedNameImpl.fromJson(Map<String, dynamic> json) =>
      _$$LocalizedNameImplFromJson(json);

  @override
  @JsonKey(name: 'en')
  final String? en;
  @override
  @JsonKey(name: 'ar')
  final String? ar;

  @override
  String toString() {
    return 'LocalizedName(en: $en, ar: $ar)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LocalizedNameImpl &&
            (identical(other.en, en) || other.en == en) &&
            (identical(other.ar, ar) || other.ar == ar));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, en, ar);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LocalizedNameImplCopyWith<_$LocalizedNameImpl> get copyWith =>
      __$$LocalizedNameImplCopyWithImpl<_$LocalizedNameImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LocalizedNameImplToJson(
      this,
    );
  }
}

abstract class _LocalizedName implements LocalizedName {
  const factory _LocalizedName(
      {@JsonKey(name: 'en') final String? en,
      @JsonKey(name: 'ar') final String? ar}) = _$LocalizedNameImpl;

  factory _LocalizedName.fromJson(Map<String, dynamic> json) =
      _$LocalizedNameImpl.fromJson;

  @override
  @JsonKey(name: 'en')
  String? get en;
  @override
  @JsonKey(name: 'ar')
  String? get ar;
  @override
  @JsonKey(ignore: true)
  _$$LocalizedNameImplCopyWith<_$LocalizedNameImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CenterData _$CenterDataFromJson(Map<String, dynamic> json) {
  return _CenterData.fromJson(json);
}

/// @nodoc
mixin _$CenterData {
  @JsonKey(name: 'id')
  int? get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'name')
  LocalizedName? get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'deleted_at')
  String? get deletedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CenterDataCopyWith<CenterData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CenterDataCopyWith<$Res> {
  factory $CenterDataCopyWith(
          CenterData value, $Res Function(CenterData) then) =
      _$CenterDataCopyWithImpl<$Res, CenterData>;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') int? id,
      @JsonKey(name: 'name') LocalizedName? name,
      @JsonKey(name: 'deleted_at') String? deletedAt});

  $LocalizedNameCopyWith<$Res>? get name;
}

/// @nodoc
class _$CenterDataCopyWithImpl<$Res, $Val extends CenterData>
    implements $CenterDataCopyWith<$Res> {
  _$CenterDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? deletedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as LocalizedName?,
      deletedAt: freezed == deletedAt
          ? _value.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $LocalizedNameCopyWith<$Res>? get name {
    if (_value.name == null) {
      return null;
    }

    return $LocalizedNameCopyWith<$Res>(_value.name!, (value) {
      return _then(_value.copyWith(name: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CenterDataImplCopyWith<$Res>
    implements $CenterDataCopyWith<$Res> {
  factory _$$CenterDataImplCopyWith(
          _$CenterDataImpl value, $Res Function(_$CenterDataImpl) then) =
      __$$CenterDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') int? id,
      @JsonKey(name: 'name') LocalizedName? name,
      @JsonKey(name: 'deleted_at') String? deletedAt});

  @override
  $LocalizedNameCopyWith<$Res>? get name;
}

/// @nodoc
class __$$CenterDataImplCopyWithImpl<$Res>
    extends _$CenterDataCopyWithImpl<$Res, _$CenterDataImpl>
    implements _$$CenterDataImplCopyWith<$Res> {
  __$$CenterDataImplCopyWithImpl(
      _$CenterDataImpl _value, $Res Function(_$CenterDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? deletedAt = freezed,
  }) {
    return _then(_$CenterDataImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as LocalizedName?,
      deletedAt: freezed == deletedAt
          ? _value.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CenterDataImpl implements _CenterData {
  const _$CenterDataImpl(
      {@JsonKey(name: 'id') this.id,
      @JsonKey(name: 'name') this.name,
      @JsonKey(name: 'deleted_at') this.deletedAt});

  factory _$CenterDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$CenterDataImplFromJson(json);

  @override
  @JsonKey(name: 'id')
  final int? id;
  @override
  @JsonKey(name: 'name')
  final LocalizedName? name;
  @override
  @JsonKey(name: 'deleted_at')
  final String? deletedAt;

  @override
  String toString() {
    return 'CenterData(id: $id, name: $name, deletedAt: $deletedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CenterDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.deletedAt, deletedAt) ||
                other.deletedAt == deletedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, deletedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CenterDataImplCopyWith<_$CenterDataImpl> get copyWith =>
      __$$CenterDataImplCopyWithImpl<_$CenterDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CenterDataImplToJson(
      this,
    );
  }
}

abstract class _CenterData implements CenterData {
  const factory _CenterData(
      {@JsonKey(name: 'id') final int? id,
      @JsonKey(name: 'name') final LocalizedName? name,
      @JsonKey(name: 'deleted_at') final String? deletedAt}) = _$CenterDataImpl;

  factory _CenterData.fromJson(Map<String, dynamic> json) =
      _$CenterDataImpl.fromJson;

  @override
  @JsonKey(name: 'id')
  int? get id;
  @override
  @JsonKey(name: 'name')
  LocalizedName? get name;
  @override
  @JsonKey(name: 'deleted_at')
  String? get deletedAt;
  @override
  @JsonKey(ignore: true)
  _$$CenterDataImplCopyWith<_$CenterDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
