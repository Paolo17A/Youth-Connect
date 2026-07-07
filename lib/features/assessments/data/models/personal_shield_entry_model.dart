import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ywda/core/data/firestore_schema.dart';
import 'package:ywda/features/assessments/domain/entities/psychometric_assessment.dart';

part 'personal_shield_entry_model.freezed.dart';
part 'personal_shield_entry_model.g.dart';

@freezed
class PersonalShieldEntryModel with _$PersonalShieldEntryModel {
  const PersonalShieldEntryModel._();

  const factory PersonalShieldEntryModel({
    @JsonKey(name: PersonalShieldFields.imageURL) @Default('') String imageURL,
  }) = _PersonalShieldEntryModel;

  factory PersonalShieldEntryModel.fromJson(Map<String, dynamic> json) =>
      _$PersonalShieldEntryModelFromJson(json);

  factory PersonalShieldEntryModel.fromEntity(PersonalShieldEntry entity) =>
      PersonalShieldEntryModel(imageURL: entity.imageURL);

  PersonalShieldEntry toEntity() => PersonalShieldEntry(imageURL: imageURL);
}
