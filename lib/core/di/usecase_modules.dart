import 'package:get_it/get_it.dart';
import 'package:ywda/features/account/domain/repositories/user_profile_repository.dart';
import 'package:ywda/features/account/domain/usecases/user_profile_usecase.dart';
import 'package:ywda/features/admin_organizations/domain/repositories/admin_organization_repository.dart';
import 'package:ywda/features/admin_organizations/domain/usecases/admin_organization_usecase.dart';
import 'package:ywda/features/assessments/domain/repositories/user_assessment_repository.dart';
import 'package:ywda/features/assessments/domain/usecases/user_assessment_usecase.dart';
import 'package:ywda/features/auth/domain/repositories/auth_repository.dart';
import 'package:ywda/features/auth/domain/usecases/auth_usecase.dart';
import 'package:ywda/features/faqs/domain/repositories/faq_repository.dart';
import 'package:ywda/features/faqs/domain/usecases/faq_usecase.dart';
import 'package:ywda/features/organizations/domain/repositories/organization_repository.dart';
import 'package:ywda/features/organizations/domain/usecases/organization_usecase.dart';
import 'package:ywda/features/projects/domain/repositories/project_repository.dart';
import 'package:ywda/features/projects/domain/usecases/project_usecase.dart';
import 'package:ywda/features/skills/domain/repositories/user_skills_repository.dart';
import 'package:ywda/features/skills/domain/usecases/user_skills_usecase.dart';
import 'package:ywda/features/surveys/domain/repositories/survey_repository.dart';
import 'package:ywda/features/surveys/domain/usecases/survey_usecase.dart';

void registerUsecaseModules(GetIt getIt) {
  getIt.registerLazySingleton<AuthUseCase>(
    () => AuthUseCase(getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<UserProfileUseCase>(
    () => UserProfileUseCase(getIt<UserProfileRepository>()),
  );

  getIt.registerLazySingleton<UserAssessmentUseCase>(
    () => UserAssessmentUseCase(getIt<UserAssessmentRepository>()),
  );

  getIt.registerLazySingleton<UserSkillsUseCase>(
    () => UserSkillsUseCase(getIt<UserSkillsRepository>()),
  );

  getIt.registerLazySingleton<ProjectUseCase>(
    () => ProjectUseCase(getIt<ProjectRepository>()),
  );

  getIt.registerLazySingleton<FaqUseCase>(
    () => FaqUseCase(getIt<FaqRepository>()),
  );

  getIt.registerLazySingleton<SurveyUseCase>(
    () => SurveyUseCase(getIt<SurveyRepository>()),
  );

  getIt.registerLazySingleton<OrganizationUseCase>(
    () => OrganizationUseCase(getIt<OrganizationRepository>()),
  );

  getIt.registerLazySingleton<AdminOrganizationUseCase>(
    () => AdminOrganizationUseCase(getIt<AdminOrganizationRepository>()),
  );
}
