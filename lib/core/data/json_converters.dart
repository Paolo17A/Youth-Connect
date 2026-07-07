import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

/// Removes null map entries so Firestore merge writes do not clear fields.
Map<String, dynamic> stripNullFields(Map<String, dynamic> data) {
  return Map<String, dynamic>.fromEntries(
    data.entries.where((entry) => entry.value != null),
  );
}

/// Reads Firestore [Timestamp], [DateTime], or ISO strings into [DateTime].
class FirestoreDateTimeConverter implements JsonConverter<DateTime?, dynamic> {
  const FirestoreDateTimeConverter();

  @override
  DateTime? fromJson(dynamic json) {
    if (json == null) return null;
    if (json is DateTime) return json;
    if (json is Timestamp) return json.toDate();
    if (json is String) return DateTime.tryParse(json);
    return null;
  }

  @override
  dynamic toJson(DateTime? object) => object;
}

/// Coerces Firestore numeric values to [num].
class NumConverter implements JsonConverter<num, dynamic> {
  const NumConverter();

  @override
  num fromJson(dynamic json) {
    if (json is num) return json;
    if (json is String) return num.tryParse(json) ?? 0;
    return 0;
  }

  @override
  dynamic toJson(num object) => object;
}
