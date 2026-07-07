import 'package:go_router/go_router.dart';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/routing/app_routes.dart';
import 'package:ywda/core/utils/toast_util.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:ywda/features/skills/presentation/skills_progress_helpers.dart';
import 'package:ywda/features/skills/presentation/viewmodels/skills_viewmodel.dart';
import 'package:flutter/services.dart';
import 'package:ywda/core/models/skill_development_model.dart';

class SubmittedQuizResultPage extends HookConsumerWidget {
  final SkillDevelopmentModel selectedSkill;
  final SubSkillModel selectedSubskill;
  const SubmittedQuizResultPage(
      {super.key, required this.selectedSkill, required this.selectedSubskill});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = useState(true);
    final quizContent = useState<List<dynamic>>([]);
    final answers = useState<List<dynamic>>([]);
    final score = useState(0);
    final skillsViewModel = ref.read(skillsViewModelProvider);

    useEffect(() {
      Future<void> initializeQuizResults() async {
        try {
          String jsonData =
              await rootBundle.loadString('lib/core/seed/quizzes.json');
          Map<dynamic, dynamic> allQuestions = json.decode(jsonData);
          quizContent.value = allQuestions[selectedSubskill.subSkillName];

          final skillsDeveloped = await skillsViewModel.getProgress();
          final subskillProgress = skillsDeveloped
              ?.skills[selectedSkill.skillName]?[selectedSubskill.subSkillName];
          answers.value = readIndexedAnswers(subskillProgress?.answers);
          score.value = (subskillProgress?.score ?? 0).toInt();
          isLoading.value = false;
        } catch (error) {
          showToast('Error getting quiz results: $error');
        }
      }

      WidgetsBinding.instance.addPostFrameCallback((_) {
        initializeQuizResults();
      });
      return null;
    }, const []);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        context.pushReplacement(AppRoutes.skills);
      },
      child: Scaffold(
          appBar: AppBar(
              title: Center(
                  child: Text(selectedSubskill.subSkillName,
                      style: AppTextStyles.poppins(
                          textStyle:
                              const TextStyle(fontWeight: FontWeight.bold))))),
          body: isLoading.value
              ? const Center(child: CircularProgressIndicator())
              : Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(children: [
                    Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: const Color.fromARGB(255, 21, 57, 119)),
                      height: 60,
                      width: double.infinity,
                      child: Center(
                        child: Text(
                          'You got ${score.value.toString()} out of ${quizContent.value.length} questions correct',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                              color: Colors.white),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: ListView.builder(
                            shrinkWrap: true,
                            itemCount: quizContent.value.length,
                            itemBuilder: (context, index) {
                              return Padding(
                                  padding: const EdgeInsets.all(6),
                                  child: Container(
                                    width: MediaQuery.of(context).size.width *
                                        0.85,
                                    height: 130,
                                    decoration: const BoxDecoration(
                                        color: Color.fromARGB(255, 27, 67, 136),
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(10))),
                                    child: Column(children: [
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            SizedBox(
                                              width: MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  0.05,
                                              child: Text('${index + 1}. ',
                                                  style: AppTextStyles.poppins(
                                                      textStyle:
                                                          const TextStyle(
                                                              color:
                                                                  Colors.white,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              fontSize: 13))),
                                            ),
                                            SizedBox(
                                              width: MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  0.75,
                                              child: Text(
                                                  '${quizContent.value[index]['question']}',
                                                  style: AppTextStyles.poppins(
                                                      textStyle:
                                                          const TextStyle(
                                                              color:
                                                                  Colors.white,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              fontSize: 13))),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Row(
                                        children: [
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              _answerText(
                                                  'Your Answer: ${answers.value[index] as String}) ${quizContent.value[index]['options'][answers.value[index] as String]}'),
                                              _answerText(
                                                  'Correct Answer: ${quizContent.value[index]['answer'] as String}) ${quizContent.value[index]['options'][quizContent.value[index]['answer'] as String]}')
                                            ],
                                          )
                                        ],
                                      )
                                    ]),
                                  ));
                            }),
                      ),
                    )
                  ]))),
    );
  }

  Widget _answerText(String answer) {
    return Padding(
      padding: const EdgeInsets.all(5),
      child: Text(
        answer,
        style: AppTextStyles.poppins(
            textStyle: const TextStyle(color: Colors.white, fontSize: 10)),
      ),
    );
  }
}
