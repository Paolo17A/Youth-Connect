import 'package:ywda/features/projects/domain/entities/project.dart';

abstract class ProjectRepository {
  Future<List<Project>> getAllProjects();
  Future<Project?> getProjectById(String id);
  Future<void> joinProject(String projectId);
  Future<void> leaveProject(String projectId);
  Future<String> getOrganizerDisplayName(String organizerUid);
}
