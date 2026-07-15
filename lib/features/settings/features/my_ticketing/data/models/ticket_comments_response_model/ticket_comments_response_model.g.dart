// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ticket_comments_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TicketCommentsResponseModelImpl _$$TicketCommentsResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$TicketCommentsResponseModelImpl(
      comments: (json['message'] as List<dynamic>?)
          ?.map((e) => e == null
              ? null
              : MessageData.fromJson(e as Map<String, dynamic>))
          .toList(),
      code: (json['code'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$TicketCommentsResponseModelImplToJson(
        _$TicketCommentsResponseModelImpl instance) =>
    <String, dynamic>{
      'message': instance.comments,
      'code': instance.code,
    };

_$MessageDataImpl _$$MessageDataImplFromJson(Map<String, dynamic> json) =>
    _$MessageDataImpl(
      title: json['title'] as String?,
      sender: json['sender'] as String?,
      receiver: json['receiver'] as String?,
      content: json['content'] as String?,
      commentDate: json['comment_date'] as String?,
    );

Map<String, dynamic> _$$MessageDataImplToJson(_$MessageDataImpl instance) =>
    <String, dynamic>{
      'title': instance.title,
      'sender': instance.sender,
      'receiver': instance.receiver,
      'content': instance.content,
      'comment_date': instance.commentDate,
    };
