import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ywda/core/data/firestore_schema.dart';
import 'package:ywda/features/faqs/domain/entities/faq.dart';

part 'faq_model.freezed.dart';
part 'faq_model.g.dart';

@freezed
class FaqModel with _$FaqModel {
  const FaqModel._();

  const factory FaqModel({
    @JsonKey(name: FirestoreMetaFields.id) required String id,
    @JsonKey(name: FaqFields.question) required String question,
    @JsonKey(name: FaqFields.answer) required String answer,
  }) = _FaqModel;

  factory FaqModel.fromJson(Map<String, dynamic> json) =>
      _$FaqModelFromJson(json);

  factory FaqModel.fromEntity(Faq entity) => FaqModel(
        id: entity.id,
        question: entity.question,
        answer: entity.answer,
      );

  Faq toEntity() => Faq(id: id, question: question, answer: answer);
}
