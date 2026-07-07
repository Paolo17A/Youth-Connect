import 'package:ywda/features/faqs/data/services/faq_service.dart';
import 'package:ywda/features/faqs/domain/repositories/faq_repository.dart';

class FaqRepositoryImpl implements FaqRepository {
  FaqRepositoryImpl(this._faqService);

  final FaqService _faqService;

  @override
  Future<List<Map<String, dynamic>>> getAllFaqs() => _faqService.getAllFaqs();
}
