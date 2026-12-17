import 'package:dio/dio.dart';

/// A validation error the backend attached to one form field. Extends
/// [StateError] because that's what provider screens already handle.
class ApiFieldError extends StateError {
  ApiFieldError(this.field, String message) : super(message);

  /// Backend field name, e.g. `description`.
  final String field;
}

/// The readable message in an API error, however deeply DRF nested it.
String apiErrorMessage(DioException e) {
  final data = e.response?.data;
  // An HTML or plain-text body (proxy / 500 page) isn't meant for users.
  final message = data is Map
      ? _firstText(data['detail'] ?? data['message'] ?? data)
      : null;
  if (message != null) return message;
  if (e.type == DioExceptionType.connectionTimeout ||
      e.type == DioExceptionType.receiveTimeout) {
    return 'Connection timed out. Please try again.';
  }
  return 'Something went wrong. Please try again.';
}

/// Keeps the field name of a 400 so forms can say which input was refused.
StateError apiFormError(DioException e) {
  final data = e.response?.data;
  if (e.response?.statusCode == 400 && data is Map) {
    for (final entry in data.entries) {
      final message = _firstText(entry.value);
      if (message != null) return ApiFieldError('${entry.key}', message);
    }
  }
  return StateError(apiErrorMessage(e));
}

String? _firstText(Object? value) {
  if (value is String) return value.isEmpty ? null : value;
  final children = switch (value) {
    List() => value,
    Map() => value.values,
    _ => const [],
  };
  for (final child in children) {
    final text = _firstText(child);
    if (text != null) return text;
  }
  return null;
}
