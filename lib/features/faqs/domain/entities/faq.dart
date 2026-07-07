import 'package:freezed_annotation/freezed_annotation.dart';

part 'faq.freezed.dart';

@freezed
class Faq with _$Faq {
  const factory Faq({
    required String id,
    required String question,
    required String answer,
  }) = _Faq;
}
