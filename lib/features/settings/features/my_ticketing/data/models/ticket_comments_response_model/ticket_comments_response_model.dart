
import 'package:freezed_annotation/freezed_annotation.dart';

part 'ticket_comments_response_model.freezed.dart';
part 'ticket_comments_response_model.g.dart';


@freezed
class TicketCommentsResponseModel with _$TicketCommentsResponseModel {
  const factory TicketCommentsResponseModel({
    @JsonKey(name: "message")
    List<MessageData?>? comments,
    @JsonKey(name: "code")
    int ?code,
  }) = _TicketCommentsResponseModel;

  factory TicketCommentsResponseModel.fromJson(Map<String, dynamic> json) => _$TicketCommentsResponseModelFromJson(json);
}

@freezed
class MessageData with _$MessageData {
  const factory MessageData({

    @JsonKey(name: "title")
    String? title,
    @JsonKey(name: "sender")
    String ?sender,
    @JsonKey(name: "receiver")
  String ?receiver,
    @JsonKey(name: "content")
    String? content,
    @JsonKey(name: "comment_date")
    String? commentDate,

  }) = _MessageData;

  factory MessageData.fromJson(Map<String, dynamic> json) => _$MessageDataFromJson(json);
}
