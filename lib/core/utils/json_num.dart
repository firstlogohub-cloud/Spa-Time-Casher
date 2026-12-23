library;

int? parseFlexibleInt(Object? value) {
  if (value is int) return value;
  final asDouble = _toDouble(value);
  if (asDouble == null) return null;
  return asDouble == asDouble.truncateToDouble() ? asDouble.toInt() : null;
}

double? parseFlexibleDouble(Object? value) => _toDouble(value);

double? _toDouble(Object? value) {
  double? result;
  if (value is num) {
    result = value.toDouble();
  } else if (value is String) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return null;
    result = double.tryParse(trimmed);
  }
  if (result == null || result.isNaN || result.isInfinite) return null;
  return result;
}
