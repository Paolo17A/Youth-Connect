import 'package:freezed_annotation/freezed_annotation.dart';

part 'project.freezed.dart';

@freezed
class Project with _$Project {
  const factory Project({
    required String id,
    required String title,
    required String content,
    DateTime? dateAdded,
    DateTime? projectDate,
    DateTime? projectDateEnd,
    @Default([]) List<String> imageURLs,
    @Default([]) List<String> participants,
    @Default('') String organizer,
  }) = _Project;
}
