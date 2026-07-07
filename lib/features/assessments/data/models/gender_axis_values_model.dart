import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ywda/core/data/firestore_schema.dart';
import 'package:ywda/core/data/json_converters.dart';
import 'package:ywda/features/assessments/domain/entities/gender_development.dart';

part 'gender_axis_values_model.freezed.dart';
part 'gender_axis_values_model.g.dart';

@freezed
class GenderAxisValuesModel with _$GenderAxisValuesModel {
  const GenderAxisValuesModel._();

  const factory GenderAxisValuesModel({
    @JsonKey(name: GenderAxis.male) @NumConverter() @Default(0) num male,
    @JsonKey(name: GenderAxis.female) @NumConverter() @Default(0) num female,
  }) = _GenderAxisValuesModel;

  factory GenderAxisValuesModel.fromJson(Map<String, dynamic> json) =>
      _$GenderAxisValuesModelFromJson(json);

  factory GenderAxisValuesModel.fromEntity(GenderAxisValues entity) =>
      GenderAxisValuesModel(male: entity.male, female: entity.female);

  GenderAxisValues toEntity() =>
      GenderAxisValues(male: male, female: female);
}
