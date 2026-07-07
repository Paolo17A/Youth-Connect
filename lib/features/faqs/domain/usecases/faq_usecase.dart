import 'package:ywda/features/faqs/domain/entities/faq.dart';
import 'package:ywda/features/faqs/domain/repositories/faq_repository.dart';

class FaqUseCase {
  const FaqUseCase(this._repository);

  final FaqRepository _repository;

  Future<List<Faq>> getAllFaqs() => _repository.getAllFaqs();
}
