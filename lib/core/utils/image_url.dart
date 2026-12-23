import '../config/app_config.dart';

/// Turns an image value from the API into a URL that is safe to hand to
/// `CachedNetworkImage`, or `null` when there is nothing loadable.
///
/// The API sends employee images in two fields (`photo`, `photo_url`) and
/// either may be `null`, `""`, whitespace, a full URL, or a path relative to
/// the server (`uploads/employees/images/x.png`). Full URLs seen live all
/// point at `https://<host>/uploads/...`, while the API base URL is
/// `https://<host>/mdq`, so relative paths resolve against the host root,
/// not against `/mdq`.
///
/// Returns `null` for anything that would make Flutter throw
/// "No host specified in URI": empty values, `"null"`, non-http schemes,
/// and URLs without a file (e.g. `https://host/uploads/`).
String? resolveImageUrl(String? raw, {String? baseUrl}) {
  final value = raw?.trim();
  if (value == null || value.isEmpty) return null;
  final lower = value.toLowerCase();
  if (lower == 'null' || lower == 'undefined') return null;

  final Uri? uri;
  if (value.startsWith('//')) {
    uri = Uri.tryParse('https:$value');
  } else if (lower.startsWith('http://') || lower.startsWith('https://')) {
    uri = Uri.tryParse(value);
  } else if (value.contains('://') || lower.startsWith('data:')) {
    return null;
  } else {
    final base = Uri.tryParse(baseUrl ?? AppConfig.baseUrl);
    if (base == null || base.host.isEmpty) return null;
    final path = value.startsWith('/') ? value : '/$value';
    uri = Uri.tryParse('${base.scheme}://${base.authority}$path');
  }

  if (uri == null || uri.host.isEmpty) return null;
  if (uri.scheme != 'http' && uri.scheme != 'https') return null;
  if (uri.path.isEmpty || uri.path.endsWith('/')) return null;
  return uri.toString();
}

/// The first value in [candidates] that [resolveImageUrl] accepts.
String? firstImageUrl(Iterable<String?> candidates, {String? baseUrl}) {
  for (final candidate in candidates) {
    final url = resolveImageUrl(candidate, baseUrl: baseUrl);
    if (url != null) return url;
  }
  return null;
}
