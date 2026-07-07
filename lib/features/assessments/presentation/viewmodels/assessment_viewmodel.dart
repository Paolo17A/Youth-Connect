import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/di/injection.dart';
import 'package:ywda/features/assessments/domain/usecases/user_assessment_usecase.dart';

class AssessmentViewModel {
  AssessmentViewModel(this._assessmentUseCase);

  final UserAssessmentUseCase _assessmentUseCase;

  Future<Map<String, dynamic>> getGenderDevelopment() =>
      _assessmentUseCase.getGenderDevelopment();

  Future<void> setGenderDevelopment(Map<String, dynamic> data) =>
      _assessmentUseCase.setGenderDevelopment(data);

  Future<Map<String, dynamic>> getEmotionTracker() =>
      _assessmentUseCase.getEmotionTracker();

  Future<void> setEmotionTracker(Map<String, dynamic> data) =>
      _assessmentUseCase.setEmotionTracker(data);

  Future<Map<String, dynamic>> getPsychometric() =>
      _assessmentUseCase.getPsychometric();

  Future<void> setPsychometric(Map<String, dynamic> data) =>
      _assessmentUseCase.setPsychometric(data);

  Future<void> updatePsychometricFields(Map<String, dynamic> fields) =>
      _assessmentUseCase.updatePsychometricFields(fields);

  Future<Map<String, dynamic>> getSelfIdentification() =>
      _assessmentUseCase.getSelfIdentification();

  Future<void> setSelfIdentification(Map<String, dynamic> data) =>
      _assessmentUseCase.setSelfIdentification(data);

  Future<String> uploadPersonalShieldImage({
    required String parameter,
    required String filePath,
  }) =>
      _assessmentUseCase.uploadPersonalShieldImage(
        parameter: parameter,
        filePath: filePath,
      );
}

final assessmentViewModelProvider = Provider<AssessmentViewModel>(
  (ref) => AssessmentViewModel(getIt<UserAssessmentUseCase>()),
);
