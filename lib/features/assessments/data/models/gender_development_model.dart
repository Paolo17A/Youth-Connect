import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ywda/core/data/firestore_schema.dart';
import 'package:ywda/features/assessments/data/models/gender_axis_values_model.dart';
import 'package:ywda/features/assessments/domain/entities/gender_development.dart';

part 'gender_development_model.freezed.dart';
part 'gender_development_model.g.dart';

@freezed
class GenderDevelopmentModel with _$GenderDevelopmentModel {
  const GenderDevelopmentModel._();

  const factory GenderDevelopmentModel({
    @JsonKey(name: GenderDevelopmentFields.genderIdentity)
  @Default(GenderAxisValuesModel())
    GenderAxisValuesModel genderIdentity,
    @JsonKey(name: GenderDevelopmentFields.genderExpression)
  @Default(GenderAxisValuesModel())
    GenderAxisValuesModel genderExpression,
    @JsonKey(name: GenderDevelopmentFields.biologicalSex)
  @Default(GenderAxisValuesModel())
    GenderAxisValuesModel biologicalSex,
    @JsonKey(name: GenderDevelopmentFields.sexAttract)
  @Default(GenderAxisValuesModel())
    GenderAxisValuesModel sexAttract,
    @JsonKey(name: GenderDevelopmentFields.romanceAttract)
  @Default(GenderAxisValuesModel())
    GenderAxisValuesModel romanceAttract,
  }) = _GenderDevelopmentModel;

  factory GenderDevelopmentModel.fromJson(Map<String, dynamic> json) =>
      _$GenderDevelopmentModelFromJson(json);

  factory GenderDevelopmentModel.fromEntity(GenderDevelopment entity) =>
      GenderDevelopmentModel(
        genderIdentity:
            GenderAxisValuesModel.fromEntity(entity.genderIdentity),
        genderExpression:
            GenderAxisValuesModel.fromEntity(entity.genderExpression),
        biologicalSex: GenderAxisValuesModel.fromEntity(entity.biologicalSex),
        sexAttract: GenderAxisValuesModel.fromEntity(entity.sexAttract),
        romanceAttract:
            GenderAxisValuesModel.fromEntity(entity.romanceAttract),
      );

  GenderDevelopment toEntity() => GenderDevelopment(
        genderIdentity: genderIdentity.toEntity(),
        genderExpression: genderExpression.toEntity(),
        biologicalSex: biologicalSex.toEntity(),
        sexAttract: sexAttract.toEntity(),
        romanceAttract: romanceAttract.toEntity(),
      );

  Map<String, dynamic> toFirestoreJson() => {
        GenderDevelopmentFields.genderIdentity: genderIdentity.toJson(),
        GenderDevelopmentFields.genderExpression: genderExpression.toJson(),
        GenderDevelopmentFields.biologicalSex: biologicalSex.toJson(),
        GenderDevelopmentFields.sexAttract: sexAttract.toJson(),
        GenderDevelopmentFields.romanceAttract: romanceAttract.toJson(),
      };
}
