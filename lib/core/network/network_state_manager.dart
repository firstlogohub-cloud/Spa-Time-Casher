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

  void addFailedRequest(RequestOptions options, ErrorInterceptorHandler handler) {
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
      try {
        final response = await dio.request(
          failedReq.options.path,
          data: failedReq.options.data,
          queryParameters: failedReq.options.queryParameters,
          options: Options(
            method: failedReq.options.method,
            headers: failedReq.options.headers,
          ),
        );
        failedReq.handler.resolve(response);
        _requestsQueue.remove(failedReq);
      } catch (e) {
        failedReq.handler.reject(
          e is DioException ? e : DioException(requestOptions: failedReq.options, error: e),
        );
        _requestsQueue.remove(failedReq);
      }
    }

    if (_requestsQueue.isNotEmpty) {
      state = NetworkUIStatus.connectionLost;
    }
  }

  void clearQueue() => _requestsQueue.clear();
}
