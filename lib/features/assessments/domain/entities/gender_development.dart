import 'package:freezed_annotation/freezed_annotation.dart';

part 'gender_development.freezed.dart';

@freezed
class GenderAxisValues with _$GenderAxisValues {
  const factory GenderAxisValues({
    @Default(0) num male,
    @Default(0) num female,
  }) = _GenderAxisValues;
}

@freezed
class GenderDevelopment with _$GenderDevelopment {
  const factory GenderDevelopment({
    @Default(GenderAxisValues()) GenderAxisValues genderIdentity,
    @Default(GenderAxisValues()) GenderAxisValues genderExpression,
    @Default(GenderAxisValues()) GenderAxisValues biologicalSex,
    @Default(GenderAxisValues()) GenderAxisValues sexAttract,
    @Default(GenderAxisValues()) GenderAxisValues romanceAttract,
  }) = _GenderDevelopment;
}
