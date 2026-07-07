import 'package:ywda/features/faqs/data/models/faq_model.dart';
import 'package:ywda/features/faqs/data/services/faq_service.dart';
import 'package:ywda/features/faqs/domain/entities/faq.dart';
import 'package:ywda/features/faqs/domain/repositories/faq_repository.dart';

class FaqRepositoryImpl implements FaqRepository {
  FaqRepositoryImpl(this._faqService);

  final FaqService _faqService;

  @override
  Future<List<Faq>> getAllFaqs() async {
    final faqs = await _faqService.getAllFaqs();
    return faqs.map((f) => FaqModel.fromJson(f).toEntity()).toList();
  }
}
