import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../../../core/di/di.dart';
import '../../domain/usecases/add_cancel_ticket_reasons_usecase.dart';
import '../../domain/usecases/get_my_cancel_ticket_reasons_usecase.dart';
import '../../domain/usecases/get_my_ticketing_usecase.dart';
import '../../domain/usecases/get_ticket_comments_usecase.dart';
import '../../domain/usecases/send_comment_usecase.dart';


part 'my_ticketing_providers.g.dart';

@Riverpod(keepAlive: true)
GetMyTicketingUseCase getMyTicketingUseCase(Ref ref) => getIt<GetMyTicketingUseCase>();
@Riverpod(keepAlive: true)
GetMyCancelTicketReasonsUseCase getMyCancelTicketReasonsUseCase(Ref ref) => getIt<GetMyCancelTicketReasonsUseCase>();
@Riverpod(keepAlive: true)
AddCancelTicketReasonsUseCase addCancelTicketReasonsUseCase(Ref ref) => getIt<AddCancelTicketReasonsUseCase>();
@Riverpod(keepAlive: true)
GetTicketCommentsUseCase getTicketCommentsUseCase(Ref ref) => getIt<GetTicketCommentsUseCase>();
@Riverpod(keepAlive: true)
SendCommentUseCase sendCommentUseCase(Ref ref) => getIt<SendCommentUseCase>();
