import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/di/injection.dart';
import 'package:ywda/features/faqs/domain/entities/faq.dart';
import 'package:ywda/features/faqs/domain/usecases/faq_usecase.dart';

class FaqViewModel {
  FaqViewModel(this._faqUseCase);

  final FaqUseCase _faqUseCase;

  Future<List<Faq>> getAllFaqs() => _faqUseCase.getAllFaqs();
}

final faqViewModelProvider = Provider<FaqViewModel>(
  (ref) => FaqViewModel(getIt<FaqUseCase>()),
);
