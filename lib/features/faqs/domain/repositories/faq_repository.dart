import 'package:ywda/features/faqs/domain/entities/faq.dart';

abstract class FaqRepository {
  Future<List<Faq>> getAllFaqs();
}
