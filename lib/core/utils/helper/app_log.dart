import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class AppLog {
  static const _networkTag = 'NETWORK';

  static void d(String message) {
    if (kDebugMode) {
      debugPrint('[DEBUG] $message');
    }
  }

  static void e(String message, [dynamic error]) {
    if (kDebugMode) {
      debugPrint('[ERROR] $message${error != null ? ' : $error' : ''}');
    }
  }

  static void networkRequest({
    required String method,
    required String url,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? queryParameters,
    dynamic body,
  }) {
    if (!kDebugMode) return;

    final buffer = StringBuffer()
      ..writeln('┌── $_networkTag REQUEST ──────────────────────────')
      ..writeln('│ $method $url');

    if (queryParameters != null && queryParameters.isNotEmpty) {
      buffer.writeln('│ Query: ${_formatData(queryParameters)}');
    }

    if (headers != null && headers.isNotEmpty) {
      buffer.writeln('│ Headers: ${_formatHeaders(headers)}');
    }

    if (body != null) {
      buffer.writeln('│ Body: ${_formatData(body)}');
    }

    buffer.writeln('└──────────────────────────────────────────────────');
    debugPrint(buffer.toString());
  }

  static void networkResponse({
    required String method,
    required String url,
    required int? statusCode,
    Duration? duration,
    dynamic body,
  }) {
    if (!kDebugMode) return;

    final statusLabel = _statusLabel(statusCode);
    final durationLabel = duration != null ? ' (${duration.inMilliseconds}ms)' : '';

    final buffer = StringBuffer()
      ..writeln('┌── $_networkTag RESPONSE$durationLabel ─────────────────────────')
      ..writeln('│ $statusLabel $method $url');

    if (body != null) {
      buffer.writeln('│ Body: ${_formatData(body)}');
    }

    buffer.writeln('└──────────────────────────────────────────────────');
    debugPrint(buffer.toString());
  }

  static void networkError({
    required String method,
    required String url,
    required int? statusCode,
    Duration? duration,
    required String type,
    String? message,
    dynamic body,
  }) {
    if (!kDebugMode) return;

    final statusLabel = statusCode != null ? _statusLabel(statusCode) : 'ERROR';
    final durationLabel = duration != null ? ' (${duration.inMilliseconds}ms)' : '';

    final buffer = StringBuffer()
      ..writeln('┌── $_networkTag ERROR$durationLabel ─────────────────────────────')
      ..writeln('│ $statusLabel $method $url')
      ..writeln('│ Type: $type');

    if (message != null && message.isNotEmpty) {
      buffer.writeln('│ Message: $message');
    }

    if (body != null) {
      buffer.writeln('│ Body: ${_formatData(body)}');
    }

    buffer.writeln('└──────────────────────────────────────────────────');
    debugPrint(buffer.toString());
  }

  static String _statusLabel(int? statusCode) {
    if (statusCode == null) return '---';
    if (statusCode >= 200 && statusCode < 300) return '✓ $statusCode';
    if (statusCode >= 400 && statusCode < 500) return '✗ $statusCode';
    return '! $statusCode';
  }

  static String _formatHeaders(Map<String, dynamic> headers) {
    final sanitized = headers.map((key, value) {
      if (key.toLowerCase() == 'authorization') {
        return MapEntry(key, _maskToken(value?.toString()));
      }
      return MapEntry(key, value);
    });
    return _formatData(sanitized);
  }

  static String _maskToken(String? token) {
    if (token == null || token.isEmpty) return '***';
    if (token.length <= 12) return '***';
    return '${token.substring(0, 7)}...${token.substring(token.length - 4)}';
  }

  static String _formatData(dynamic data) {
    try {
      if (data is Map || data is List) {
        return const JsonEncoder.withIndent('  ').convert(data);
      }
      if (data is FormData) {
        return 'FormData(fields: ${data.fields.length}, files: ${data.files.length})';
      }
      return data.toString();
    } catch (_) {
      return data.toString();
    }
  }
}
