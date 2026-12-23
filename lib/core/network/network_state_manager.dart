import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:injectable/injectable.dart';

enum NetworkUIStatus { stable, connectionLost, authRequired }

class FailedRequestModel {
  final RequestOptions options;
  final ErrorInterceptorHandler handler;
  FailedRequestModel(this.options, this.handler);
}

@lazySingleton
class NetworkStateNotifier extends StateNotifier<NetworkUIStatus> {
  final List<FailedRequestModel> _requestsQueue = [];

  NetworkStateNotifier() : super(NetworkUIStatus.stable);

  void setConnectionLost() => state = NetworkUIStatus.connectionLost;
  void forceLogout() => state = NetworkUIStatus.authRequired;
  void setStable() => state = NetworkUIStatus.stable;


  static const replayExtraKey = 'qr_is_replay';


  static bool isReplayable(RequestOptions options) {
    final method = options.method.toUpperCase();
    return method == 'GET' && options.extra[replayExtraKey] != true;
  }

  void addFailedRequest(RequestOptions options, ErrorInterceptorHandler handler) {
    if (!isReplayable(options)) {
      handler.next(DioException(
        requestOptions: options,
        type: DioExceptionType.connectionError,
        error: 'Not replayable: ${options.method} ${options.path}',
      ));
      return;
    }
    _requestsQueue.add(FailedRequestModel(options, handler));
  }

  int get pendingRequestsCount => _requestsQueue.length;

  /// إعادة إرسال كل الطلبات التي فشلت بسبب انقطاع الإنترنت عند عودته

  Future<void> retryAllFailedRequests(Dio dio) async {
    if (_requestsQueue.isEmpty) {
      state = NetworkUIStatus.stable;
      return;
    }

    state = NetworkUIStatus.stable;

    for (final failedReq in List<FailedRequestModel>.from(_requestsQueue)) {
      if (!_requestsQueue.contains(failedReq)) continue;
      final headers = Map<String, dynamic>.from(failedReq.options.headers)
        ..removeWhere((key, _) {
          final k = key.toLowerCase();
          return k == 'authorization' || k == 'x-authorization';
        });
      try {
        final response = await dio.request(
          failedReq.options.path,
          queryParameters: failedReq.options.queryParameters,
          options: Options(
            method: failedReq.options.method,
            headers: headers,
            extra: {...failedReq.options.extra, replayExtraKey: true},
          ),
        );
        if (_requestsQueue.remove(failedReq)) failedReq.handler.resolve(response);
      } catch (e) {
        if (_requestsQueue.remove(failedReq)) {
          failedReq.handler.reject(
            e is DioException ? e : DioException(requestOptions: failedReq.options, error: e),
          );
        }
      }
    }

    if (_requestsQueue.isNotEmpty) {
      state = NetworkUIStatus.connectionLost;
    }
  }

  void clearQueue() {
    final pending = List<FailedRequestModel>.from(_requestsQueue);
    _requestsQueue.clear();
    for (final failedReq in pending) {
      failedReq.handler.reject(DioException(
        requestOptions: failedReq.options,
        type: DioExceptionType.cancel,
        error: 'Session changed; request not replayed',
      ));
    }
  }

  void onSessionChanged() {
    clearQueue();
    state = NetworkUIStatus.stable;
  }
}
