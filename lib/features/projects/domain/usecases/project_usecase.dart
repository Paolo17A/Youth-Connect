import 'package:ywda/features/projects/domain/entities/project.dart';
import 'package:ywda/features/projects/domain/repositories/project_repository.dart';

class ProjectUseCase {
  const ProjectUseCase(this._repository);

  final ProjectRepository _repository;

  Future<List<Project>> getAllProjects() => _repository.getAllProjects();

  Future<Project?> getProjectById(String id) =>
      _repository.getProjectById(id);

  Future<void> joinProject(String projectId) =>
      _repository.joinProject(projectId);

  Future<void> leaveProject(String projectId) =>
      _repository.leaveProject(projectId);

  Future<String> getOrganizerDisplayName(String organizerUid) =>
      _repository.getOrganizerDisplayName(organizerUid);
}
