import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ywda/core/data/firestore_schema.dart';
import 'package:ywda/core/data/json_converters.dart';
import 'package:ywda/features/projects/domain/entities/project.dart';

part 'project_model.freezed.dart';
part 'project_model.g.dart';

List<String> _stringListFromJson(List<dynamic>? json) =>
    json?.map((e) => '$e').toList() ?? [];

List<String> _participantsFromJson(List<dynamic>? json) =>
    json?.map((e) => '$e').toList() ?? [];

@freezed
class ProjectModel with _$ProjectModel {
  const ProjectModel._();

  const factory ProjectModel({
    @JsonKey(name: FirestoreMetaFields.id) required String id,
    @JsonKey(name: ProjectFields.title) required String title,
    @JsonKey(name: ProjectFields.content) required String content,
    @JsonKey(name: ProjectFields.dateAdded)
    @FirestoreDateTimeConverter()
    DateTime? dateAdded,
    @JsonKey(name: ProjectFields.projectDate)
    @FirestoreDateTimeConverter()
    DateTime? projectDate,
    @JsonKey(name: ProjectFields.projectDateEnd)
    @FirestoreDateTimeConverter()
    DateTime? projectDateEnd,
    @JsonKey(name: ProjectFields.imageURLs, fromJson: _stringListFromJson)
    @Default([])
    List<String> imageURLs,
    @JsonKey(name: ProjectFields.participants, fromJson: _participantsFromJson)
    @Default([])
    List<String> participants,
    @JsonKey(name: ProjectFields.organizer) @Default('') String organizer,
  }) = _ProjectModel;

  factory ProjectModel.fromJson(Map<String, dynamic> json) =>
      _$ProjectModelFromJson(json);

  factory ProjectModel.fromEntity(Project entity) => ProjectModel(
        id: entity.id,
        title: entity.title,
        content: entity.content,
        dateAdded: entity.dateAdded,
        projectDate: entity.projectDate,
        projectDateEnd: entity.projectDateEnd,
        imageURLs: List<String>.from(entity.imageURLs),
        participants: List<String>.from(entity.participants),
        organizer: entity.organizer,
      );

  Project toEntity() => Project(
        id: id,
        title: title,
        content: content,
        dateAdded: dateAdded,
        projectDate: projectDate,
        projectDateEnd: projectDateEnd,
        imageURLs: List<String>.from(imageURLs),
        participants: List<String>.from(participants),
        organizer: organizer,
      );
}
