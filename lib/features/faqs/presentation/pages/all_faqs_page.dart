import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/features/faqs/presentation/viewmodels/faq_viewmodel.dart';
import 'package:ywda/features/shared/presentation/widgets/app_drawer.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_containers_widget.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_styling_widgets.dart';

class AllFaqsPage extends HookConsumerWidget {
  const AllFaqsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = useState(true);
    final allFAQs = useState<List<Map<String, dynamic>>>([]);
    final faqViewModel = ref.read(faqViewModelProvider);

    Future<void> getAllFAQs() async {
      final scaffoldMessenger = ScaffoldMessenger.of(context);
      try {
        allFAQs.value = await faqViewModel.getAllFaqs();
        isLoading.value = false;
      } catch (error) {
        scaffoldMessenger.showSnackBar(
            SnackBar(content: Text('Error getting all FAQs: $error')));
        isLoading.value = false;
      }
    }

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        getAllFAQs();
      });
      return null;
    }, const []);

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: const Text('Frequently Asked Questions',
            style: TextStyle(color: Color.fromARGB(255, 21, 57, 119))),
      ),
      drawer: const AppDrawer(),
      body: SafeArea(
          child: switchedLoadingContainer(
              isLoading.value,
              allFAQs.value.isNotEmpty
                  ? ListView.builder(
                      shrinkWrap: true,
                      itemCount: allFAQs.value.length,
                      itemBuilder: (context, index) {
                        final faqData = allFAQs.value[index];
                        final question = faqData['question'] as String;
                        final answer = faqData['answer'] as String;
                        return _FAQEntry(question, answer);
                      })
                  : const Text('NO FAQS FOUND'))),
    );
  }

  Widget _FAQEntry(String question, String answer) {
    return allPadding8Pix(ExpansionTile(
      collapsedShape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      collapsedBackgroundColor: const Color.fromARGB(255, 98, 135, 170),
      backgroundColor: const Color.fromARGB(255, 98, 135, 170),
      textColor: Colors.white,
      collapsedTextColor: Colors.white,
      title: Text(question, style: const TextStyle(fontWeight: FontWeight.bold)),
      children: <Widget>[
        ListTile(
            title: Text(
          answer,
          style: const TextStyle(color: Colors.white),
        )),
      ],
    ));
  }
}
