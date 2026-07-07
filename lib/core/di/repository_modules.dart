import 'package:get_it/get_it.dart';
import 'package:ywda/core/data/cloud_storage_service.dart';
import 'package:ywda/core/network/connectivity_service.dart';
import 'package:ywda/core/session/current_session.dart';
import 'package:ywda/features/account/data/repositories/user_profile_repository_impl.dart';
import 'package:ywda/features/account/data/services/user_service.dart';
import 'package:ywda/features/account/domain/repositories/user_profile_repository.dart';
import 'package:ywda/features/admin_organizations/data/repositories/admin_organization_repository_impl.dart';
import 'package:ywda/features/admin_organizations/data/services/organization_remote_service.dart';
import 'package:ywda/features/admin_organizations/domain/repositories/admin_organization_repository.dart';
import 'package:ywda/features/assessments/data/repositories/user_assessment_repository_impl.dart';
import 'package:ywda/features/assessments/domain/repositories/user_assessment_repository.dart';
import 'package:ywda/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:ywda/features/auth/data/services/auth_service.dart';
import 'package:ywda/features/auth/domain/repositories/auth_repository.dart';
import 'package:ywda/features/faqs/data/repositories/faq_repository_impl.dart';
import 'package:ywda/features/faqs/data/services/faq_service.dart';
import 'package:ywda/features/faqs/domain/repositories/faq_repository.dart';
import 'package:ywda/features/organizations/data/repositories/organization_repository_impl.dart';
import 'package:ywda/features/organizations/data/services/organization_local_service.dart';
import 'package:ywda/features/organizations/domain/repositories/organization_repository.dart';
import 'package:ywda/features/projects/data/repositories/project_repository_impl.dart';
import 'package:ywda/features/projects/data/services/project_service.dart';
import 'package:ywda/features/projects/domain/repositories/project_repository.dart';
import 'package:ywda/features/skills/data/repositories/user_skills_repository_impl.dart';
import 'package:ywda/features/skills/domain/repositories/user_skills_repository.dart';
import 'package:ywda/features/surveys/data/repositories/survey_repository_impl.dart';
import 'package:ywda/features/surveys/data/services/survey_service.dart';
import 'package:ywda/features/surveys/domain/repositories/survey_repository.dart';

void registerRepositoryModules(GetIt getIt) {
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(getIt<AuthService>()),
  );

  getIt.registerLazySingleton<CurrentSession>(
    () => CurrentSessionImpl(getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<UserProfileRepository>(
    () => UserProfileRepositoryImpl(
      getIt<UserService>(),
      getIt<CloudStorageService>(),
      getIt<CurrentSession>(),
    ),
  );

  getIt.registerLazySingleton<UserAssessmentRepository>(
    () => UserAssessmentRepositoryImpl(
      getIt<UserService>(),
      getIt<CloudStorageService>(),
      getIt<CurrentSession>(),
    ),
  );

  getIt.registerLazySingleton<UserSkillsRepository>(
    () => UserSkillsRepositoryImpl(
      getIt<UserService>(),
      getIt<CurrentSession>(),
    ),
  );

  getIt.registerLazySingleton<ProjectRepository>(
    () => ProjectRepositoryImpl(
      getIt<ProjectService>(),
      getIt<CurrentSession>(),
    ),
  );

  getIt.registerLazySingleton<FaqRepository>(
    () => FaqRepositoryImpl(getIt<FaqService>()),
  );

  getIt.registerLazySingleton<SurveyRepository>(
    () => SurveyRepositoryImpl(
      getIt<SurveyService>(),
      getIt<UserService>(),
      getIt<CurrentSession>(),
    ),
  );

  getIt.registerLazySingleton<OrganizationRepository>(
    () => OrganizationRepositoryImpl(getIt<OrganizationLocalService>()),
  );

  getIt.registerLazySingleton<AdminOrganizationRepository>(
    () => AdminOrganizationRepositoryImpl(
      getIt<OrganizationRemoteService>(),
      getIt<ConnectivityService>(),
      getIt<CurrentSession>(),
    ),
  );
}
