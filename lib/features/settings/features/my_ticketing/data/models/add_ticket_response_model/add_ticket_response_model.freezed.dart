// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_ticket_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AddTicketResponseModel _$AddTicketResponseModelFromJson(
    Map<String, dynamic> json) {
  return _AddTicketResponseModel.fromJson(json);
}

/// @nodoc
mixin _$AddTicketResponseModel {
  @JsonKey(name: "message")
  MessageData? get message => throw _privateConstructorUsedError;
  @JsonKey(name: "code")
  int? get code => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AddTicketResponseModelCopyWith<AddTicketResponseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AddTicketResponseModelCopyWith<$Res> {
  factory $AddTicketResponseModelCopyWith(AddTicketResponseModel value,
          $Res Function(AddTicketResponseModel) then) =
      _$AddTicketResponseModelCopyWithImpl<$Res, AddTicketResponseModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "message") MessageData? message,
      @JsonKey(name: "code") int? code});

  $MessageDataCopyWith<$Res>? get message;
}

/// @nodoc
class _$AddTicketResponseModelCopyWithImpl<$Res,
        $Val extends AddTicketResponseModel>
    implements $AddTicketResponseModelCopyWith<$Res> {
  _$AddTicketResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
    Object? code = freezed,
  }) {
    return _then(_value.copyWith(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as MessageData?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $MessageDataCopyWith<$Res>? get message {
    if (_value.message == null) {
      return null;
    }

    return $MessageDataCopyWith<$Res>(_value.message!, (value) {
      return _then(_value.copyWith(message: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AddTicketResponseModelImplCopyWith<$Res>
    implements $AddTicketResponseModelCopyWith<$Res> {
  factory _$$AddTicketResponseModelImplCopyWith(
          _$AddTicketResponseModelImpl value,
          $Res Function(_$AddTicketResponseModelImpl) then) =
      __$$AddTicketResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "message") MessageData? message,
      @JsonKey(name: "code") int? code});

  @override
  $MessageDataCopyWith<$Res>? get message;
}

/// @nodoc
class __$$AddTicketResponseModelImplCopyWithImpl<$Res>
    extends _$AddTicketResponseModelCopyWithImpl<$Res,
        _$AddTicketResponseModelImpl>
    implements _$$AddTicketResponseModelImplCopyWith<$Res> {
  __$$AddTicketResponseModelImplCopyWithImpl(
      _$AddTicketResponseModelImpl _value,
      $Res Function(_$AddTicketResponseModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
    Object? code = freezed,
  }) {
    return _then(_$AddTicketResponseModelImpl(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as MessageData?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AddTicketResponseModelImpl implements _AddTicketResponseModel {
  const _$AddTicketResponseModelImpl(
      {@JsonKey(name: "message") this.message,
      @JsonKey(name: "code") this.code});

  factory _$AddTicketResponseModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AddTicketResponseModelImplFromJson(json);

  @override
  @JsonKey(name: "message")
  final MessageData? message;
  @override
  @JsonKey(name: "code")
  final int? code;

  @override
  String toString() {
    return 'AddTicketResponseModel(message: $message, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AddTicketResponseModelImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.code, code) || other.code == code));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, message, code);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AddTicketResponseModelImplCopyWith<_$AddTicketResponseModelImpl>
      get copyWith => __$$AddTicketResponseModelImplCopyWithImpl<
          _$AddTicketResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AddTicketResponseModelImplToJson(
      this,
    );
  }
}

abstract class _AddTicketResponseModel implements AddTicketResponseModel {
  const factory _AddTicketResponseModel(
      {@JsonKey(name: "message") final MessageData? message,
      @JsonKey(name: "code") final int? code}) = _$AddTicketResponseModelImpl;

  factory _AddTicketResponseModel.fromJson(Map<String, dynamic> json) =
      _$AddTicketResponseModelImpl.fromJson;

  @override
  @JsonKey(name: "message")
  MessageData? get message;
  @override
  @JsonKey(name: "code")
  int? get code;
  @override
  @JsonKey(ignore: true)
  _$$AddTicketResponseModelImplCopyWith<_$AddTicketResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

MessageData _$MessageDataFromJson(Map<String, dynamic> json) {
  return _MessageData.fromJson(json);
}

/// @nodoc
mixin _$MessageData {
  @JsonKey(name: "new_ticket")
  NewTicketData? get newTicket => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MessageDataCopyWith<MessageData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MessageDataCopyWith<$Res> {
  factory $MessageDataCopyWith(
          MessageData value, $Res Function(MessageData) then) =
      _$MessageDataCopyWithImpl<$Res, MessageData>;
  @useResult
  $Res call({@JsonKey(name: "new_ticket") NewTicketData? newTicket});

  $NewTicketDataCopyWith<$Res>? get newTicket;
}

/// @nodoc
class _$MessageDataCopyWithImpl<$Res, $Val extends MessageData>
    implements $MessageDataCopyWith<$Res> {
  _$MessageDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? newTicket = freezed,
  }) {
    return _then(_value.copyWith(
      newTicket: freezed == newTicket
          ? _value.newTicket
          : newTicket // ignore: cast_nullable_to_non_nullable
              as NewTicketData?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $NewTicketDataCopyWith<$Res>? get newTicket {
    if (_value.newTicket == null) {
      return null;
    }

    return $NewTicketDataCopyWith<$Res>(_value.newTicket!, (value) {
      return _then(_value.copyWith(newTicket: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$MessageDataImplCopyWith<$Res>
    implements $MessageDataCopyWith<$Res> {
  factory _$$MessageDataImplCopyWith(
          _$MessageDataImpl value, $Res Function(_$MessageDataImpl) then) =
      __$$MessageDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(name: "new_ticket") NewTicketData? newTicket});

  @override
  $NewTicketDataCopyWith<$Res>? get newTicket;
}

/// @nodoc
class __$$MessageDataImplCopyWithImpl<$Res>
    extends _$MessageDataCopyWithImpl<$Res, _$MessageDataImpl>
    implements _$$MessageDataImplCopyWith<$Res> {
  __$$MessageDataImplCopyWithImpl(
      _$MessageDataImpl _value, $Res Function(_$MessageDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? newTicket = freezed,
  }) {
    return _then(_$MessageDataImpl(
      newTicket: freezed == newTicket
          ? _value.newTicket
          : newTicket // ignore: cast_nullable_to_non_nullable
              as NewTicketData?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MessageDataImpl implements _MessageData {
  const _$MessageDataImpl({@JsonKey(name: "new_ticket") this.newTicket});

  factory _$MessageDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$MessageDataImplFromJson(json);

  @override
  @JsonKey(name: "new_ticket")
  final NewTicketData? newTicket;

  @override
  String toString() {
    return 'MessageData(newTicket: $newTicket)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MessageDataImpl &&
            (identical(other.newTicket, newTicket) ||
                other.newTicket == newTicket));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, newTicket);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MessageDataImplCopyWith<_$MessageDataImpl> get copyWith =>
      __$$MessageDataImplCopyWithImpl<_$MessageDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MessageDataImplToJson(
      this,
    );
  }
}

abstract class _MessageData implements MessageData {
  const factory _MessageData(
          {@JsonKey(name: "new_ticket") final NewTicketData? newTicket}) =
      _$MessageDataImpl;

  factory _MessageData.fromJson(Map<String, dynamic> json) =
      _$MessageDataImpl.fromJson;

  @override
  @JsonKey(name: "new_ticket")
  NewTicketData? get newTicket;
  @override
  @JsonKey(ignore: true)
  _$$MessageDataImplCopyWith<_$MessageDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

NewTicketData _$NewTicketDataFromJson(Map<String, dynamic> json) {
  return _NewTicketData.fromJson(json);
}

/// @nodoc
mixin _$NewTicketData {
  @JsonKey(name: "id")
  int? get id => throw _privateConstructorUsedError;
  @JsonKey(name: "user_id")
  String? get userId => throw _privateConstructorUsedError;
  @JsonKey(name: "ticket_title")
  String? get ticketTitle => throw _privateConstructorUsedError;
  @JsonKey(name: "status")
  int? get status => throw _privateConstructorUsedError;
  @JsonKey(name: "customer_service_id")
  int? get customerServiceId => throw _privateConstructorUsedError;
  @JsonKey(name: "ticket_date")
  String? get ticketDate => throw _privateConstructorUsedError;
  @JsonKey(name: "order_id")
  String? get orderId => throw _privateConstructorUsedError;
  @JsonKey(name: "app_source")
  String? get appSource => throw _privateConstructorUsedError;
  @JsonKey(name: "reason_id")
  int? get reasonId => throw _privateConstructorUsedError;
  @JsonKey(name: "updated_at")
  String? get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: "created_at")
  String? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: "status_text")
  String? get statusText => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $NewTicketDataCopyWith<NewTicketData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NewTicketDataCopyWith<$Res> {
  factory $NewTicketDataCopyWith(
          NewTicketData value, $Res Function(NewTicketData) then) =
      _$NewTicketDataCopyWithImpl<$Res, NewTicketData>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int? id,
      @JsonKey(name: "user_id") String? userId,
      @JsonKey(name: "ticket_title") String? ticketTitle,
      @JsonKey(name: "status") int? status,
      @JsonKey(name: "customer_service_id") int? customerServiceId,
      @JsonKey(name: "ticket_date") String? ticketDate,
      @JsonKey(name: "order_id") String? orderId,
      @JsonKey(name: "app_source") String? appSource,
      @JsonKey(name: "reason_id") int? reasonId,
      @JsonKey(name: "updated_at") String? updatedAt,
      @JsonKey(name: "created_at") String? createdAt,
      @JsonKey(name: "status_text") String? statusText});
}

/// @nodoc
class _$NewTicketDataCopyWithImpl<$Res, $Val extends NewTicketData>
    implements $NewTicketDataCopyWith<$Res> {
  _$NewTicketDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? userId = freezed,
    Object? ticketTitle = freezed,
    Object? status = freezed,
    Object? customerServiceId = freezed,
    Object? ticketDate = freezed,
    Object? orderId = freezed,
    Object? appSource = freezed,
    Object? reasonId = freezed,
    Object? updatedAt = freezed,
    Object? createdAt = freezed,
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
              as String?,
      ticketTitle: freezed == ticketTitle
          ? _value.ticketTitle
          : ticketTitle // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      customerServiceId: freezed == customerServiceId
          ? _value.customerServiceId
          : customerServiceId // ignore: cast_nullable_to_non_nullable
              as int?,
      ticketDate: freezed == ticketDate
          ? _value.ticketDate
          : ticketDate // ignore: cast_nullable_to_non_nullable
              as String?,
      orderId: freezed == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String?,
      appSource: freezed == appSource
          ? _value.appSource
          : appSource // ignore: cast_nullable_to_non_nullable
              as String?,
      reasonId: freezed == reasonId
          ? _value.reasonId
          : reasonId // ignore: cast_nullable_to_non_nullable
              as int?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      statusText: freezed == statusText
          ? _value.statusText
          : statusText // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$NewTicketDataImplCopyWith<$Res>
    implements $NewTicketDataCopyWith<$Res> {
  factory _$$NewTicketDataImplCopyWith(
          _$NewTicketDataImpl value, $Res Function(_$NewTicketDataImpl) then) =
      __$$NewTicketDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int? id,
      @JsonKey(name: "user_id") String? userId,
      @JsonKey(name: "ticket_title") String? ticketTitle,
      @JsonKey(name: "status") int? status,
      @JsonKey(name: "customer_service_id") int? customerServiceId,
      @JsonKey(name: "ticket_date") String? ticketDate,
      @JsonKey(name: "order_id") String? orderId,
      @JsonKey(name: "app_source") String? appSource,
      @JsonKey(name: "reason_id") int? reasonId,
      @JsonKey(name: "updated_at") String? updatedAt,
      @JsonKey(name: "created_at") String? createdAt,
      @JsonKey(name: "status_text") String? statusText});
}

/// @nodoc
class __$$NewTicketDataImplCopyWithImpl<$Res>
    extends _$NewTicketDataCopyWithImpl<$Res, _$NewTicketDataImpl>
    implements _$$NewTicketDataImplCopyWith<$Res> {
  __$$NewTicketDataImplCopyWithImpl(
      _$NewTicketDataImpl _value, $Res Function(_$NewTicketDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? userId = freezed,
    Object? ticketTitle = freezed,
    Object? status = freezed,
    Object? customerServiceId = freezed,
    Object? ticketDate = freezed,
    Object? orderId = freezed,
    Object? appSource = freezed,
    Object? reasonId = freezed,
    Object? updatedAt = freezed,
    Object? createdAt = freezed,
    Object? statusText = freezed,
  }) {
    return _then(_$NewTicketDataImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      ticketTitle: freezed == ticketTitle
          ? _value.ticketTitle
          : ticketTitle // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      customerServiceId: freezed == customerServiceId
          ? _value.customerServiceId
          : customerServiceId // ignore: cast_nullable_to_non_nullable
              as int?,
      ticketDate: freezed == ticketDate
          ? _value.ticketDate
          : ticketDate // ignore: cast_nullable_to_non_nullable
              as String?,
      orderId: freezed == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String?,
      appSource: freezed == appSource
          ? _value.appSource
          : appSource // ignore: cast_nullable_to_non_nullable
              as String?,
      reasonId: freezed == reasonId
          ? _value.reasonId
          : reasonId // ignore: cast_nullable_to_non_nullable
              as int?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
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
class _$NewTicketDataImpl implements _NewTicketData {
  const _$NewTicketDataImpl(
      {@JsonKey(name: "id") required this.id,
      @JsonKey(name: "user_id") required this.userId,
      @JsonKey(name: "ticket_title") required this.ticketTitle,
      @JsonKey(name: "status") required this.status,
      @JsonKey(name: "customer_service_id") required this.customerServiceId,
      @JsonKey(name: "ticket_date") required this.ticketDate,
      @JsonKey(name: "order_id") required this.orderId,
      @JsonKey(name: "app_source") required this.appSource,
      @JsonKey(name: "reason_id") required this.reasonId,
      @JsonKey(name: "updated_at") required this.updatedAt,
      @JsonKey(name: "created_at") required this.createdAt,
      @JsonKey(name: "status_text") required this.statusText});

  factory _$NewTicketDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$NewTicketDataImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int? id;
  @override
  @JsonKey(name: "user_id")
  final String? userId;
  @override
  @JsonKey(name: "ticket_title")
  final String? ticketTitle;
  @override
  @JsonKey(name: "status")
  final int? status;
  @override
  @JsonKey(name: "customer_service_id")
  final int? customerServiceId;
  @override
  @JsonKey(name: "ticket_date")
  final String? ticketDate;
  @override
  @JsonKey(name: "order_id")
  final String? orderId;
  @override
  @JsonKey(name: "app_source")
  final String? appSource;
  @override
  @JsonKey(name: "reason_id")
  final int? reasonId;
  @override
  @JsonKey(name: "updated_at")
  final String? updatedAt;
  @override
  @JsonKey(name: "created_at")
  final String? createdAt;
  @override
  @JsonKey(name: "status_text")
  final String? statusText;

  @override
  String toString() {
    return 'NewTicketData(id: $id, userId: $userId, ticketTitle: $ticketTitle, status: $status, customerServiceId: $customerServiceId, ticketDate: $ticketDate, orderId: $orderId, appSource: $appSource, reasonId: $reasonId, updatedAt: $updatedAt, createdAt: $createdAt, statusText: $statusText)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NewTicketDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.ticketTitle, ticketTitle) ||
                other.ticketTitle == ticketTitle) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.customerServiceId, customerServiceId) ||
                other.customerServiceId == customerServiceId) &&
            (identical(other.ticketDate, ticketDate) ||
                other.ticketDate == ticketDate) &&
            (identical(other.orderId, orderId) || other.orderId == orderId) &&
            (identical(other.appSource, appSource) ||
                other.appSource == appSource) &&
            (identical(other.reasonId, reasonId) ||
                other.reasonId == reasonId) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.statusText, statusText) ||
                other.statusText == statusText));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      userId,
      ticketTitle,
      status,
      customerServiceId,
      ticketDate,
      orderId,
      appSource,
      reasonId,
      updatedAt,
      createdAt,
      statusText);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$NewTicketDataImplCopyWith<_$NewTicketDataImpl> get copyWith =>
      __$$NewTicketDataImplCopyWithImpl<_$NewTicketDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NewTicketDataImplToJson(
      this,
    );
  }
}

abstract class _NewTicketData implements NewTicketData {
  const factory _NewTicketData(
          {@JsonKey(name: "id") required final int? id,
          @JsonKey(name: "user_id") required final String? userId,
          @JsonKey(name: "ticket_title") required final String? ticketTitle,
          @JsonKey(name: "status") required final int? status,
          @JsonKey(name: "customer_service_id")
          required final int? customerServiceId,
          @JsonKey(name: "ticket_date") required final String? ticketDate,
          @JsonKey(name: "order_id") required final String? orderId,
          @JsonKey(name: "app_source") required final String? appSource,
          @JsonKey(name: "reason_id") required final int? reasonId,
          @JsonKey(name: "updated_at") required final String? updatedAt,
          @JsonKey(name: "created_at") required final String? createdAt,
          @JsonKey(name: "status_text") required final String? statusText}) =
      _$NewTicketDataImpl;

  factory _NewTicketData.fromJson(Map<String, dynamic> json) =
      _$NewTicketDataImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int? get id;
  @override
  @JsonKey(name: "user_id")
  String? get userId;
  @override
  @JsonKey(name: "ticket_title")
  String? get ticketTitle;
  @override
  @JsonKey(name: "status")
  int? get status;
  @override
  @JsonKey(name: "customer_service_id")
  int? get customerServiceId;
  @override
  @JsonKey(name: "ticket_date")
  String? get ticketDate;
  @override
  @JsonKey(name: "order_id")
  String? get orderId;
  @override
  @JsonKey(name: "app_source")
  String? get appSource;
  @override
  @JsonKey(name: "reason_id")
  int? get reasonId;
  @override
  @JsonKey(name: "updated_at")
  String? get updatedAt;
  @override
  @JsonKey(name: "created_at")
  String? get createdAt;
  @override
  @JsonKey(name: "status_text")
  String? get statusText;
  @override
  @JsonKey(ignore: true)
  _$$NewTicketDataImplCopyWith<_$NewTicketDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
