// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'my_ticket_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MyTicketResponseModel _$MyTicketResponseModelFromJson(
    Map<String, dynamic> json) {
  return _MyTicketResponseModel.fromJson(json);
}

/// @nodoc
mixin _$MyTicketResponseModel {
  @JsonKey(name: "ticket")
  List<TicketData?>? get ticket => throw _privateConstructorUsedError;
  @JsonKey(name: "code")
  int? get code => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MyTicketResponseModelCopyWith<MyTicketResponseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MyTicketResponseModelCopyWith<$Res> {
  factory $MyTicketResponseModelCopyWith(MyTicketResponseModel value,
          $Res Function(MyTicketResponseModel) then) =
      _$MyTicketResponseModelCopyWithImpl<$Res, MyTicketResponseModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "ticket") List<TicketData?>? ticket,
      @JsonKey(name: "code") int? code});
}

/// @nodoc
class _$MyTicketResponseModelCopyWithImpl<$Res,
        $Val extends MyTicketResponseModel>
    implements $MyTicketResponseModelCopyWith<$Res> {
  _$MyTicketResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ticket = freezed,
    Object? code = freezed,
  }) {
    return _then(_value.copyWith(
      ticket: freezed == ticket
          ? _value.ticket
          : ticket // ignore: cast_nullable_to_non_nullable
              as List<TicketData?>?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MyTicketResponseModelImplCopyWith<$Res>
    implements $MyTicketResponseModelCopyWith<$Res> {
  factory _$$MyTicketResponseModelImplCopyWith(
          _$MyTicketResponseModelImpl value,
          $Res Function(_$MyTicketResponseModelImpl) then) =
      __$$MyTicketResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "ticket") List<TicketData?>? ticket,
      @JsonKey(name: "code") int? code});
}

/// @nodoc
class __$$MyTicketResponseModelImplCopyWithImpl<$Res>
    extends _$MyTicketResponseModelCopyWithImpl<$Res,
        _$MyTicketResponseModelImpl>
    implements _$$MyTicketResponseModelImplCopyWith<$Res> {
  __$$MyTicketResponseModelImplCopyWithImpl(_$MyTicketResponseModelImpl _value,
      $Res Function(_$MyTicketResponseModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ticket = freezed,
    Object? code = freezed,
  }) {
    return _then(_$MyTicketResponseModelImpl(
      ticket: freezed == ticket
          ? _value._ticket
          : ticket // ignore: cast_nullable_to_non_nullable
              as List<TicketData?>?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MyTicketResponseModelImpl implements _MyTicketResponseModel {
  const _$MyTicketResponseModelImpl(
      {@JsonKey(name: "ticket") final List<TicketData?>? ticket,
      @JsonKey(name: "code") this.code})
      : _ticket = ticket;

  factory _$MyTicketResponseModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MyTicketResponseModelImplFromJson(json);

  final List<TicketData?>? _ticket;
  @override
  @JsonKey(name: "ticket")
  List<TicketData?>? get ticket {
    final value = _ticket;
    if (value == null) return null;
    if (_ticket is EqualUnmodifiableListView) return _ticket;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: "code")
  final int? code;

  @override
  String toString() {
    return 'MyTicketResponseModel(ticket: $ticket, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MyTicketResponseModelImpl &&
            const DeepCollectionEquality().equals(other._ticket, _ticket) &&
            (identical(other.code, code) || other.code == code));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_ticket), code);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MyTicketResponseModelImplCopyWith<_$MyTicketResponseModelImpl>
      get copyWith => __$$MyTicketResponseModelImplCopyWithImpl<
          _$MyTicketResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MyTicketResponseModelImplToJson(
      this,
    );
  }
}

abstract class _MyTicketResponseModel implements MyTicketResponseModel {
  const factory _MyTicketResponseModel(
      {@JsonKey(name: "ticket") final List<TicketData?>? ticket,
      @JsonKey(name: "code") final int? code}) = _$MyTicketResponseModelImpl;

  factory _MyTicketResponseModel.fromJson(Map<String, dynamic> json) =
      _$MyTicketResponseModelImpl.fromJson;

  @override
  @JsonKey(name: "ticket")
  List<TicketData?>? get ticket;
  @override
  @JsonKey(name: "code")
  int? get code;
  @override
  @JsonKey(ignore: true)
  _$$MyTicketResponseModelImplCopyWith<_$MyTicketResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

TicketData _$TicketDataFromJson(Map<String, dynamic> json) {
  return _TicketData.fromJson(json);
}

/// @nodoc
mixin _$TicketData {
  @JsonKey(name: "id")
  int? get id => throw _privateConstructorUsedError;
  @JsonKey(name: "user_id")
  int? get userId => throw _privateConstructorUsedError;
  @JsonKey(name: "customer_service_id")
  int? get customerServiceId => throw _privateConstructorUsedError;
  @JsonKey(name: "order_id")
  int? get orderId => throw _privateConstructorUsedError;
  @JsonKey(name: "ticket_title")
  String? get ticketTitle => throw _privateConstructorUsedError;
  @JsonKey(name: "ticket_date")
  String? get ticketDate => throw _privateConstructorUsedError;
  @JsonKey(name: "status")
  int? get status => throw _privateConstructorUsedError;
  @JsonKey(name: "app_source")
  String? get appSource => throw _privateConstructorUsedError;
  @JsonKey(name: "reason_id")
  int? get reasonId => throw _privateConstructorUsedError;
  @JsonKey(name: "comment")
  String? get comment => throw _privateConstructorUsedError;
  @JsonKey(name: "created_at")
  String? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: "updated_at")
  String? get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: "status_text")
  String? get statusText => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TicketDataCopyWith<TicketData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TicketDataCopyWith<$Res> {
  factory $TicketDataCopyWith(
          TicketData value, $Res Function(TicketData) then) =
      _$TicketDataCopyWithImpl<$Res, TicketData>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int? id,
      @JsonKey(name: "user_id") int? userId,
      @JsonKey(name: "customer_service_id") int? customerServiceId,
      @JsonKey(name: "order_id") int? orderId,
      @JsonKey(name: "ticket_title") String? ticketTitle,
      @JsonKey(name: "ticket_date") String? ticketDate,
      @JsonKey(name: "status") int? status,
      @JsonKey(name: "app_source") String? appSource,
      @JsonKey(name: "reason_id") int? reasonId,
      @JsonKey(name: "comment") String? comment,
      @JsonKey(name: "created_at") String? createdAt,
      @JsonKey(name: "updated_at") String? updatedAt,
      @JsonKey(name: "status_text") String? statusText});
}

/// @nodoc
class _$TicketDataCopyWithImpl<$Res, $Val extends TicketData>
    implements $TicketDataCopyWith<$Res> {
  _$TicketDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? userId = freezed,
    Object? customerServiceId = freezed,
    Object? orderId = freezed,
    Object? ticketTitle = freezed,
    Object? ticketDate = freezed,
    Object? status = freezed,
    Object? appSource = freezed,
    Object? reasonId = freezed,
    Object? comment = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? statusText = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int?,
      customerServiceId: freezed == customerServiceId
          ? _value.customerServiceId
          : customerServiceId // ignore: cast_nullable_to_non_nullable
              as int?,
      orderId: freezed == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as int?,
      ticketTitle: freezed == ticketTitle
          ? _value.ticketTitle
          : ticketTitle // ignore: cast_nullable_to_non_nullable
              as String?,
      ticketDate: freezed == ticketDate
          ? _value.ticketDate
          : ticketDate // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      appSource: freezed == appSource
          ? _value.appSource
          : appSource // ignore: cast_nullable_to_non_nullable
              as String?,
      reasonId: freezed == reasonId
          ? _value.reasonId
          : reasonId // ignore: cast_nullable_to_non_nullable
              as int?,
      comment: freezed == comment
          ? _value.comment
          : comment // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      statusText: freezed == statusText
          ? _value.statusText
          : statusText // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TicketDataImplCopyWith<$Res>
    implements $TicketDataCopyWith<$Res> {
  factory _$$TicketDataImplCopyWith(
          _$TicketDataImpl value, $Res Function(_$TicketDataImpl) then) =
      __$$TicketDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int? id,
      @JsonKey(name: "user_id") int? userId,
      @JsonKey(name: "customer_service_id") int? customerServiceId,
      @JsonKey(name: "order_id") int? orderId,
      @JsonKey(name: "ticket_title") String? ticketTitle,
      @JsonKey(name: "ticket_date") String? ticketDate,
      @JsonKey(name: "status") int? status,
      @JsonKey(name: "app_source") String? appSource,
      @JsonKey(name: "reason_id") int? reasonId,
      @JsonKey(name: "comment") String? comment,
      @JsonKey(name: "created_at") String? createdAt,
      @JsonKey(name: "updated_at") String? updatedAt,
      @JsonKey(name: "status_text") String? statusText});
}

/// @nodoc
class __$$TicketDataImplCopyWithImpl<$Res>
    extends _$TicketDataCopyWithImpl<$Res, _$TicketDataImpl>
    implements _$$TicketDataImplCopyWith<$Res> {
  __$$TicketDataImplCopyWithImpl(
      _$TicketDataImpl _value, $Res Function(_$TicketDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? userId = freezed,
    Object? customerServiceId = freezed,
    Object? orderId = freezed,
    Object? ticketTitle = freezed,
    Object? ticketDate = freezed,
    Object? status = freezed,
    Object? appSource = freezed,
    Object? reasonId = freezed,
    Object? comment = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? statusText = freezed,
  }) {
    return _then(_$TicketDataImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int?,
      customerServiceId: freezed == customerServiceId
          ? _value.customerServiceId
          : customerServiceId // ignore: cast_nullable_to_non_nullable
              as int?,
      orderId: freezed == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as int?,
      ticketTitle: freezed == ticketTitle
          ? _value.ticketTitle
          : ticketTitle // ignore: cast_nullable_to_non_nullable
              as String?,
      ticketDate: freezed == ticketDate
          ? _value.ticketDate
          : ticketDate // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      appSource: freezed == appSource
          ? _value.appSource
          : appSource // ignore: cast_nullable_to_non_nullable
              as String?,
      reasonId: freezed == reasonId
          ? _value.reasonId
          : reasonId // ignore: cast_nullable_to_non_nullable
              as int?,
      comment: freezed == comment
          ? _value.comment
          : comment // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      statusText: freezed == statusText
          ? _value.statusText
          : statusText // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TicketDataImpl implements _TicketData {
  const _$TicketDataImpl(
      {@JsonKey(name: "id") this.id,
      @JsonKey(name: "user_id") this.userId,
      @JsonKey(name: "customer_service_id") this.customerServiceId,
      @JsonKey(name: "order_id") this.orderId,
      @JsonKey(name: "ticket_title") this.ticketTitle,
      @JsonKey(name: "ticket_date") this.ticketDate,
      @JsonKey(name: "status") this.status,
      @JsonKey(name: "app_source") this.appSource,
      @JsonKey(name: "reason_id") this.reasonId,
      @JsonKey(name: "comment") this.comment,
      @JsonKey(name: "created_at") this.createdAt,
      @JsonKey(name: "updated_at") this.updatedAt,
      @JsonKey(name: "status_text") this.statusText});

  factory _$TicketDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$TicketDataImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int? id;
  @override
  @JsonKey(name: "user_id")
  final int? userId;
  @override
  @JsonKey(name: "customer_service_id")
  final int? customerServiceId;
  @override
  @JsonKey(name: "order_id")
  final int? orderId;
  @override
  @JsonKey(name: "ticket_title")
  final String? ticketTitle;
  @override
  @JsonKey(name: "ticket_date")
  final String? ticketDate;
  @override
  @JsonKey(name: "status")
  final int? status;
  @override
  @JsonKey(name: "app_source")
  final String? appSource;
  @override
  @JsonKey(name: "reason_id")
  final int? reasonId;
  @override
  @JsonKey(name: "comment")
  final String? comment;
  @override
  @JsonKey(name: "created_at")
  final String? createdAt;
  @override
  @JsonKey(name: "updated_at")
  final String? updatedAt;
  @override
  @JsonKey(name: "status_text")
  final String? statusText;

  @override
  String toString() {
    return 'TicketData(id: $id, userId: $userId, customerServiceId: $customerServiceId, orderId: $orderId, ticketTitle: $ticketTitle, ticketDate: $ticketDate, status: $status, appSource: $appSource, reasonId: $reasonId, comment: $comment, createdAt: $createdAt, updatedAt: $updatedAt, statusText: $statusText)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TicketDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.customerServiceId, customerServiceId) ||
                other.customerServiceId == customerServiceId) &&
            (identical(other.orderId, orderId) || other.orderId == orderId) &&
            (identical(other.ticketTitle, ticketTitle) ||
                other.ticketTitle == ticketTitle) &&
            (identical(other.ticketDate, ticketDate) ||
                other.ticketDate == ticketDate) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.appSource, appSource) ||
                other.appSource == appSource) &&
            (identical(other.reasonId, reasonId) ||
                other.reasonId == reasonId) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.statusText, statusText) ||
                other.statusText == statusText));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      userId,
      customerServiceId,
      orderId,
      ticketTitle,
      ticketDate,
      status,
      appSource,
      reasonId,
      comment,
      createdAt,
      updatedAt,
      statusText);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TicketDataImplCopyWith<_$TicketDataImpl> get copyWith =>
      __$$TicketDataImplCopyWithImpl<_$TicketDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TicketDataImplToJson(
      this,
    );
  }
}

abstract class _TicketData implements TicketData {
  const factory _TicketData(
          {@JsonKey(name: "id") final int? id,
          @JsonKey(name: "user_id") final int? userId,
          @JsonKey(name: "customer_service_id") final int? customerServiceId,
          @JsonKey(name: "order_id") final int? orderId,
          @JsonKey(name: "ticket_title") final String? ticketTitle,
          @JsonKey(name: "ticket_date") final String? ticketDate,
          @JsonKey(name: "status") final int? status,
          @JsonKey(name: "app_source") final String? appSource,
          @JsonKey(name: "reason_id") final int? reasonId,
          @JsonKey(name: "comment") final String? comment,
          @JsonKey(name: "created_at") final String? createdAt,
          @JsonKey(name: "updated_at") final String? updatedAt,
          @JsonKey(name: "status_text") final String? statusText}) =
      _$TicketDataImpl;

  factory _TicketData.fromJson(Map<String, dynamic> json) =
      _$TicketDataImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int? get id;
  @override
  @JsonKey(name: "user_id")
  int? get userId;
  @override
  @JsonKey(name: "customer_service_id")
  int? get customerServiceId;
  @override
  @JsonKey(name: "order_id")
  int? get orderId;
  @override
  @JsonKey(name: "ticket_title")
  String? get ticketTitle;
  @override
  @JsonKey(name: "ticket_date")
  String? get ticketDate;
  @override
  @JsonKey(name: "status")
  int? get status;
  @override
  @JsonKey(name: "app_source")
  String? get appSource;
  @override
  @JsonKey(name: "reason_id")
  int? get reasonId;
  @override
  @JsonKey(name: "comment")
  String? get comment;
  @override
  @JsonKey(name: "created_at")
  String? get createdAt;
  @override
  @JsonKey(name: "updated_at")
  String? get updatedAt;
  @override
  @JsonKey(name: "status_text")
  String? get statusText;
  @override
  @JsonKey(ignore: true)
  _$$TicketDataImplCopyWith<_$TicketDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
