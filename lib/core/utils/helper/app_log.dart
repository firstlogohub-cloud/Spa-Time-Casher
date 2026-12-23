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
      final shown = error is Map || error is List ? redact(error) : error;
      debugPrint('[ERROR] $message${shown != null ? ' : $shown' : ''}');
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
      ..writeln('│ $method ${redactUrl(url)}');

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
      ..writeln('│ $statusLabel $method ${redactUrl(url)}');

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
      ..writeln('│ $statusLabel $method ${redactUrl(url)}')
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
      final lower = key.toLowerCase();
      if (lower.contains('authorization') || lower == 'cookie' || lower == 'set-cookie') {
        return MapEntry(key, '***');
      }
      return MapEntry(key, value);
    });
    return _formatData(sanitized);
  }

  static bool _isSecretKey(String key) {
    final lower = key.toLowerCase().trim();
    return lower.contains('password') ||
        lower == 'token' ||
        lower.endsWith('_token') ||
        lower == 'jwt' ||
        lower == 'secret' ||
        lower.contains('authorization') ||
        _personalKeys.contains(lower) ||
        lower.endsWith('_name') ||
        lower.contains('email') ||
        lower.contains('phone') ||
        lower.contains('mobile') ||
        lower.contains('address') ||
        lower.contains('neighborhood') ||
        lower.contains('neighbourhood');
  }

  static const _personalKeys = {
    'customer', 'user', 'client', 'map', 'location', 'coordinates', 'geo',
    'name', 'username', 'lat', 'lng', 'long', 'lon', 'latitude', 'longitude',
    'district', 'street', 'city',
  };

  static const _hidden = '***';

  @visibleForTesting
  static dynamic redact(dynamic data) {
    if (data is Map) {
      return data.map((key, value) => MapEntry(
            key,
            key is String && _isSecretKey(key) && value != null ? _hidden : redact(value),
          ));
    }
    if (data is List) return data.map(redact).toList();
    return data;
  }

  @visibleForTesting
  static String redactUrl(String url) {
    final uri = Uri.tryParse(url);
    if (uri == null || !uri.hasQuery) return url;
    final hiddenKeys = uri.queryParametersAll.keys.where(_isSecretKey).toSet();
    if (hiddenKeys.isEmpty) return url;
    final query = uri.query.split('&').map((pair) {
      final key = Uri.decodeQueryComponent(pair.split('=').first);
      return hiddenKeys.contains(key) ? '${pair.split('=').first}=$_hidden' : pair;
    }).join('&');
    return uri.replace(query: query).toString();
  }

  static String _formatData(dynamic data) {
    try {
      if (data is Map || data is List) {
        return const JsonEncoder.withIndent('  ').convert(redact(data));
      }
      if (data is String) {
        final trimmed = data.trimLeft();
        if (trimmed.startsWith('{') || trimmed.startsWith('[')) {
          try {
            return const JsonEncoder.withIndent('  ').convert(redact(jsonDecode(data)));
          } catch (_) {
            return '<${data.length} chars, not shown>';
          }
        }
      }
      if (data is FormData) {
        return 'FormData(fields: ${data.fields.length}, files: ${data.files.length})';
      }
      return data.toString();
    } catch (_) {
      return redact(data).toString();
    }
  }
}
