import 'package:ywda/core/data/firestore_schema.dart';
import 'package:ywda/core/session/current_session.dart';
import 'package:ywda/features/projects/data/models/project_model.dart';
import 'package:ywda/features/projects/data/services/project_service.dart';
import 'package:ywda/features/projects/domain/entities/project.dart';
import 'package:ywda/features/projects/domain/repositories/project_repository.dart';

class ProjectRepositoryImpl implements ProjectRepository {
  ProjectRepositoryImpl(this._projectService, this._session);

  final ProjectService _projectService;
  final CurrentSession _session;

  String get _uid => _session.requireUserId();

  @override
  Future<List<Project>> getAllProjects() async {
    final projects = await _projectService.getAllProjects();
    return projects.map((p) => ProjectModel.fromJson(p).toEntity()).toList();
  }

  @override
  Future<Project?> getProjectById(String id) async {
    final project = await _projectService.getProjectById(id);
    if (project == null) return null;
    return ProjectModel.fromJson(project).toEntity();
  }

  @override
  Future<void> joinProject(String projectId) async {
    final project = await _projectService.getProjectById(projectId);
    if (project == null) return;
    final participants =
        List<dynamic>.from(project[ProjectFields.participants] as List? ?? []);
    if (!participants.contains(_uid)) {
      participants.add(_uid);
      await _projectService.updateParticipants(projectId, participants);
    }
  }

  @override
  Future<void> leaveProject(String projectId) async {
    final project = await _projectService.getProjectById(projectId);
    if (project == null) return;
    final participants =
        List<dynamic>.from(project[ProjectFields.participants] as List? ?? []);
    participants.remove(_uid);
    await _projectService.updateParticipants(projectId, participants);
  }

  @override
  Future<String> getOrganizerDisplayName(String organizerUid) async {
    final organizer = await _projectService.getUserById(organizerUid);
    if (organizer == null) return 'YDA PROJECT';

    final organizerType = organizer[UserFields.userType];
    if (organizerType == UserTypes.orgHead) {
      final orgId = organizer[UserFields.organization] as String?;
      if (orgId == null) return 'YDA PROJECT';
      final org = await _projectService.getOrganizationById(orgId);
      return org?[OrgFields.name] as String? ?? 'YDA PROJECT';
    }
    return 'YDA PROJECT';
  }
}
