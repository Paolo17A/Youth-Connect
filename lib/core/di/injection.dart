import 'package:get_it/get_it.dart';
import 'package:ywda/core/di/repository_modules.dart';
import 'package:ywda/core/di/service_modules.dart';
import 'package:ywda/core/di/usecase_modules.dart';

final getIt = GetIt.instance;

Future<void> configureDependencies() async {
  registerServiceModules(getIt);
  registerRepositoryModules(getIt);
  registerUsecaseModules(getIt);
}
