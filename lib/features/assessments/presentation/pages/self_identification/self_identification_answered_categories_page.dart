import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:ywda/features/assessments/presentation/pages/self_identification/self_identification_answered_questions_page.dart';

class SelfIdentificationAnsweredCategoriesPage extends HookConsumerWidget {
  final Map<dynamic, dynamic> userAnswers;
  const SelfIdentificationAnsweredCategoriesPage(
      {super.key, required this.userAnswers});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final answeredCategories = useMemoized(() {
      final categories = userAnswers.keys.toList();
      categories.removeAt(0);
      return categories;
    }, [userAnswers]);

    return Scaffold(
        backgroundColor: const Color.fromARGB(255, 149, 184, 218),
        body: SafeArea(
          child: SizedBox(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            child: Padding(
                padding: const EdgeInsets.all(11),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Text(
                        'Self-Identification',
                        style: AppTextStyles.notoSans(
                            textStyle: const TextStyle(
                                fontSize: 30, fontWeight: FontWeight.bold)),
                      ),
                    ),
                    ListView.builder(
                        shrinkWrap: true,
                        itemCount: answeredCategories.length,
                        itemBuilder: (context, index) {
                          return Padding(
                              padding: const EdgeInsets.all(5),
                              child: SizedBox(
                                height: 100,
                                width: MediaQuery.of(context).size.width * 0.9,
                                child: ElevatedButton(
                                    onPressed: () {
                                      Navigator.of(context).push(MaterialPageRoute(
                                          builder: (context) =>
                                              SelfIdentificationAnsweredQuestionsPage(
                                                  answeredCategory:
                                                      answeredCategories[index],
                                                  userAnsweredQuestions:
                                                      userAnswers[
                                                          answeredCategories[
                                                              index]])));
                                    },
                                    style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.white),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 15),
                                      child: Text(answeredCategories[index],
                                          style: AppTextStyles.poppins(
                                              textStyle: const TextStyle(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 20))),
                                    )),
                              ));
                        }),
                  ],
                )),
          ),
        ));
  }
}
