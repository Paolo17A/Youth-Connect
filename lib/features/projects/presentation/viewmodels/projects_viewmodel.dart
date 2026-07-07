import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/di/injection.dart';
import 'package:ywda/core/session/current_session.dart';
import 'package:ywda/features/projects/domain/entities/project.dart';
import 'package:ywda/features/projects/domain/usecases/project_usecase.dart';

class ProjectsViewModel {
  ProjectsViewModel(this._projectUseCase, this._session);

  final ProjectUseCase _projectUseCase;
  final CurrentSession _session;

  String? get currentUserId => _session.userId;

  Future<List<Project>> getAllProjects() => _projectUseCase.getAllProjects();

  Future<String> getOrganizerDisplayName(String organizerUid) =>
      _projectUseCase.getOrganizerDisplayName(organizerUid);

  Future<void> joinProject(String projectId) =>
      _projectUseCase.joinProject(projectId);

  Future<void> leaveProject(String projectId) =>
      _projectUseCase.leaveProject(projectId);
}

final projectsViewModelProvider = Provider<ProjectsViewModel>(
  (ref) => ProjectsViewModel(
    getIt<ProjectUseCase>(),
    getIt<CurrentSession>(),
  ),
);
