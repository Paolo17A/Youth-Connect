import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ywda/features/assessments/data/models/self_identification_answer_model.dart';
import 'package:ywda/features/assessments/domain/entities/self_identification_data.dart';

part 'self_identification_data_model.freezed.dart';

@freezed
class SelfIdentificationDataModel with _$SelfIdentificationDataModel {
  const SelfIdentificationDataModel._();

  const factory SelfIdentificationDataModel({
    @Default({}) Map<String, Map<String, SelfIdentificationAnswerModel>> categories,
  }) = _SelfIdentificationDataModel;

  factory SelfIdentificationDataModel.fromFirestoreJson(
    Map<String, dynamic> json,
  ) {
    final categories = <String, Map<String, SelfIdentificationAnswerModel>>{};
    for (final categoryEntry in json.entries) {
      final categoryValue = categoryEntry.value;
      if (categoryValue is! Map) continue;
      final questions = <String, SelfIdentificationAnswerModel>{};
      for (final questionEntry in categoryValue.entries) {
        final answerValue = questionEntry.value;
        if (answerValue is Map) {
          questions[questionEntry.key] = SelfIdentificationAnswerModel.fromJson(
            Map<String, dynamic>.from(answerValue),
          );
        }
      }
      categories[categoryEntry.key] = questions;
    }
    return SelfIdentificationDataModel(categories: categories);
  }

  factory SelfIdentificationDataModel.fromEntity(SelfIdentificationData entity) =>
      SelfIdentificationDataModel(
        categories: entity.categories.map(
          (category, questions) => MapEntry(
            category,
            questions.map(
              (question, answer) => MapEntry(
                question,
                SelfIdentificationAnswerModel.fromEntity(answer),
              ),
            ),
          ),
        ),
      );

  Map<String, dynamic> toFirestoreJson() => categories.map(
        (category, questions) => MapEntry(
          category,
          questions.map(
            (question, answer) => MapEntry(question, answer.toJson()),
          ),
        ),
      );

  SelfIdentificationData toEntity() => SelfIdentificationData(
        categories: categories.map(
          (category, questions) => MapEntry(
            category,
            questions.map(
              (question, answer) => MapEntry(question, answer.toEntity()),
            ),
          ),
        ),
      );
}
