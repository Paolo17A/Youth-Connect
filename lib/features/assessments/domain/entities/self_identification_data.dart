import 'package:freezed_annotation/freezed_annotation.dart';

part 'self_identification_data.freezed.dart';

@freezed
class SelfIdentificationAnswer with _$SelfIdentificationAnswer {
  const factory SelfIdentificationAnswer({
    required String answer,
    required DateTime dateAdded,
  }) = _SelfIdentificationAnswer;
}

/// category → question → answer
@freezed
class SelfIdentificationData with _$SelfIdentificationData {
  const factory SelfIdentificationData({
    @Default({}) Map<String, Map<String, SelfIdentificationAnswer>> categories,
  }) = _SelfIdentificationData;
}
