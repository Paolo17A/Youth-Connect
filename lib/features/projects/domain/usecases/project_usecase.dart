import 'package:ywda/features/projects/domain/repositories/project_repository.dart';

class ProjectUseCase {
  const ProjectUseCase(this._repository);

  final ProjectRepository _repository;

  Future<List<Map<String, dynamic>>> getAllProjects() =>
      _repository.getAllProjects();

  Future<Map<String, dynamic>?> getProjectById(String id) =>
      _repository.getProjectById(id);

  Future<void> joinProject(String projectId) =>
      _repository.joinProject(projectId);

  Future<void> leaveProject(String projectId) =>
      _repository.leaveProject(projectId);

  Future<String> getOrganizerDisplayName(String organizerUid) =>
      _repository.getOrganizerDisplayName(organizerUid);
}
