library;

final _bearerPrefix = RegExp(r'^\s*bearer(\s+|$)', caseSensitive: false);

String? normalizeBearerToken(String? raw) {
  if (raw == null) return null;
  var token = raw.trim();
  while (_bearerPrefix.hasMatch(token)) {
    token = token.replaceFirst(_bearerPrefix, '').trim();
  }
  return token.isEmpty ? null : token;
}

const Set<String> sessionRejectedCodes = {
  'token_expired',
  'token_invalid',
  'token_not_provided',
  'unauthenticated',
};

/// The token is valid but belongs to the wrong account type for this route
/// (seen live on spa-timenew: a cashier token on a customer-guarded route
/// answers 401 `token_not_for_user`; a customer token on a center route
/// answers 401 `token_not_for_center`). Signing in again yields the same
/// token type, so this is a permission problem, never a reason to sign out
/// or to retry with the same token.
const Set<String> tokenRoleMismatchCodes = {
  'token_not_for_user',
  'token_not_for_center',
};

/// The `code` (or `error`) of an API error body, trimmed and lower-cased.
String? apiErrorCode(Object? body) {
  if (body is! Map) return null;
  for (final key in const ['code', 'error']) {
    final value = body[key];
    if (value is String && value.trim().isNotEmpty) {
      return value.trim().toLowerCase();
    }
  }
  return null;
}

/// Codes with which the backend (CashierJwtAuth, quick requests) rejects the
/// token itself. Only these ask the cashier to log in again. token_absent and
/// token_not_provided mean the header did not reach PHP, which is a hosting
/// problem, and a 401 with no code is not proof either.
const Set<String> confirmedSessionRejectionCodes = {
  'token_expired',
  'token_invalid',
  'token_blacklisted',
  'user_not_found',
  'user_not_active',
};

bool isTokenRoleMismatch(Object? body) =>
    tokenRoleMismatchCodes.contains(apiErrorCode(body));
