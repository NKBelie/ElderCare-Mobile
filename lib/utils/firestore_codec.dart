import 'package:cloud_firestore/cloud_firestore.dart';

/// Converts Firestore timestamps and legacy ISO date strings to DateTime.
DateTime readDate(Object? value, String field) {
  if (value is Timestamp) return value.toDate();
  if (value is DateTime) return value;
  if (value is String) return DateTime.parse(value);
  throw FormatException('Missing or invalid $field');
}

DateTime? readNullableDate(Object? value, String field) =>
    value == null ? null : readDate(value, field);

T readEnum<T extends Enum>(List<T> values, Object? value, String field) {
  if (value is String) {
    for (final item in values) {
      if (item.name == value) return item;
    }
  }
  throw FormatException('Invalid $field: $value');
}

T? readNullableEnum<T extends Enum>(
  List<T> values,
  Object? value,
  String field,
) => value == null ? null : readEnum(values, value, field);

String requiredText(String value, String field) {
  final cleaned = value.trim();
  if (cleaned.isEmpty) throw ArgumentError('$field is required');
  return cleaned;
}

String? optionalText(String? value) {
  if (value == null) return null;
  final cleaned = value.trim();
  return cleaned.isEmpty ? null : cleaned;
}
