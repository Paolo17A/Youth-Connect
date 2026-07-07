import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/routing/app_routes.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:ywda/features/assessments/domain/entities/self_identification_data.dart';

class SelfIdentificationAnsweredQuestionsPage extends HookConsumerWidget {
  final String answeredCategory;
  final Map<String, SelfIdentificationAnswer> userAnsweredQuestions;
  const SelfIdentificationAnsweredQuestionsPage(
      {super.key,
      required this.answeredCategory,
      required this.userAnsweredQuestions});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final answeredQuestions = useMemoized(
        () => userAnsweredQuestions.keys.toList(), [userAnsweredQuestions]);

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
                    Row(mainAxisAlignment: MainAxisAlignment.end, children: [
                      Padding(
                          padding: const EdgeInsets.all(4),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              TextButton(
                                  onPressed: () {
                                    context.pop();
                                  },
                                  child: Text(
                                    'X',
                                    style: AppTextStyles.pontanoSans(
                                        textStyle: const TextStyle(
                                            color: Colors.black,
                                            fontSize: 30,
                                            fontWeight: FontWeight.bold)),
                                  ))
                            ],
                          )),
                    ]),
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Text(
                        answeredCategory,
                        style: AppTextStyles.notoSans(
                            textStyle: const TextStyle(
                                fontSize: 30, fontWeight: FontWeight.bold)),
                      ),
                    ),
                    ListView.builder(
                        shrinkWrap: true,
                        itemCount: answeredQuestions.length,
                        itemBuilder: (context, index) {
                          return Padding(
                              padding: const EdgeInsets.all(5),
                              child: SizedBox(
                                height: 100,
                                width: MediaQuery.of(context).size.width * 0.9,
                                child: ElevatedButton(
                                    onPressed: () {
                                      context.push(
                                        AppRoutes.selfIdentificationViewAnswer,
                                        extra: {
                                          'category': answeredCategory,
                                          'question': answeredQuestions[index],
                                          'answer': userAnsweredQuestions[
                                                  answeredQuestions[index]]!
                                              .answer,
                                          'dateAnswered': userAnsweredQuestions[
                                                  answeredQuestions[index]]!
                                              .dateAdded,
                                        },
                                      );
                                    },
                                    style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.white),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 15),
                                      child: Text(answeredQuestions[index],
                                          style: AppTextStyles.poppins(
                                              textStyle: const TextStyle(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 15))),
                                    )),
                              ));
                        }),
                  ],
                )),
          ),
        ));
  }
}
