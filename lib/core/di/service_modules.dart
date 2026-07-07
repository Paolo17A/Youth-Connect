import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:ywda/core/data/cloud_storage_service.dart';
import 'package:ywda/core/network/connectivity_plus_service.dart';
import 'package:ywda/core/network/connectivity_service.dart';
import 'package:ywda/core/session/secure_storage_service.dart';
import 'package:ywda/features/account/data/services/user_service.dart';
import 'package:ywda/features/admin_organizations/data/services/organization_remote_service.dart';
import 'package:ywda/features/auth/data/services/auth_service.dart';
import 'package:ywda/features/faqs/data/services/faq_service.dart';
import 'package:ywda/features/organizations/data/services/organization_local_service.dart';
import 'package:ywda/features/projects/data/services/project_service.dart';
import 'package:ywda/features/surveys/data/services/survey_service.dart';

void registerServiceModules(GetIt getIt) {
  getIt.registerLazySingleton<ConnectivityService>(
    () => ConnectivityPlusService(),
  );
  getIt.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  getIt.registerLazySingleton<FirebaseFirestore>(
    () => FirebaseFirestore.instance,
  );
  getIt.registerLazySingleton<FirebaseStorage>(() => FirebaseStorage.instance);

  getIt.registerLazySingleton<SecureStorageService>(
    () => SecureStorageService(),
  );

  getIt.registerLazySingleton<AuthService>(
    () => AuthService(
      getIt<FirebaseAuth>(),
      getIt<FirebaseFirestore>(),
    ),
  );

  getIt.registerLazySingleton<CloudStorageService>(
    () => CloudStorageService(getIt<FirebaseStorage>()),
  );

  getIt.registerLazySingleton<UserService>(
    () => UserService(getIt<FirebaseFirestore>()),
  );

  getIt.registerLazySingleton<OrganizationLocalService>(
    () => OrganizationLocalService(),
  );

  getIt.registerLazySingleton<OrganizationRemoteService>(
    () => OrganizationRemoteService(
      getIt<FirebaseFirestore>(),
      getIt<ConnectivityService>(),
    ),
  );

  getIt.registerLazySingleton<ProjectService>(
    () => ProjectService(getIt<FirebaseFirestore>()),
  );

  getIt.registerLazySingleton<FaqService>(
    () => FaqService(getIt<FirebaseFirestore>()),
  );

  getIt.registerLazySingleton<SurveyService>(
    () => SurveyService(getIt<FirebaseFirestore>()),
  );
}
