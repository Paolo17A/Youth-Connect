abstract class ProjectRepository {
  Future<List<Map<String, dynamic>>> getAllProjects();
  Future<Map<String, dynamic>?> getProjectById(String id);
  Future<void> joinProject(String projectId);
  Future<void> leaveProject(String projectId);
  Future<String> getOrganizerDisplayName(String organizerUid);
}
