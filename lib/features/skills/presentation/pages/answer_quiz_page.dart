import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:ywda/features/skills/presentation/viewmodels/skills_viewmodel.dart';
import 'package:flutter/services.dart';
import 'package:ywda/core/models/skill_development_model.dart';
import 'package:ywda/features/skills/presentation/pages/submitted_quiz_result_page.dart';

import 'package:ywda/features/shared/presentation/widgets/answer_button.dart';

class AnswerQuizPage extends HookConsumerWidget {
  final SkillDevelopmentModel selectedSkill;
  final SubSkillModel selectedSubskill;
  const AnswerQuizPage(
      {super.key, required this.selectedSkill, required this.selectedSubskill});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = useState(true);
    final quizContent = useState<List<dynamic>>([]);
    final currentChoices = useState<Map<String, dynamic>>({});
    final currentQuestionIndex = useState(0);
    final selectedAnswers = useState<List<dynamic>>([]);
    final skillsViewModel = ref.read(skillsViewModelProvider);

    Future<void> loadQuiz() async {
      String jsonData = await rootBundle.loadString('lib/core/seed/quizzes.json');
      Map<dynamic, dynamic> allQuestions = json.decode(jsonData);
      if (allQuestions.containsKey(selectedSubskill.subSkillName)) {
        final content = allQuestions[selectedSubskill.subSkillName] as List<dynamic>;
        quizContent.value = content;
        currentChoices.value =
            Map<String, dynamic>.from(content[currentQuestionIndex.value]['options']);
        selectedAnswers.value = List.generate(content.length, (index) => null);
        isLoading.value = false;
      } else {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text('This subskill has no assigned quiz yet.')));
        Navigator.of(context).pop();
      }
    }

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        loadQuiz();
      });
      return null;
    }, const []);

    void answerQuestion(String selectedAnswer) {
      final answers = List<dynamic>.from(selectedAnswers.value);
      if (answers[currentQuestionIndex.value] != null &&
          answers[currentQuestionIndex.value] == selectedAnswer) {
        answers[currentQuestionIndex.value] = null;
      } else {
        answers[currentQuestionIndex.value] = selectedAnswer;
      }
      selectedAnswers.value = answers;
    }

    bool checkIfSelected(dynamic selectedAnswer) {
      return selectedAnswers.value[currentQuestionIndex.value] != null &&
          selectedAnswers.value[currentQuestionIndex.value] == selectedAnswer;
    }

    void previousQuestion() {
      if (currentQuestionIndex.value == 0) {
        return;
      }
      currentQuestionIndex.value--;
      currentChoices.value = Map<String, dynamic>.from(
          quizContent.value[currentQuestionIndex.value]['options']);
    }

    Future<void> updateQuizAnswers() async {
      try {
        isLoading.value = true;

        final skillsDeveloped = Map<String, dynamic>.from(
            await skillsViewModel.getProgress() ?? {});
        int badgeLevel = 0;
        final correctCount = countCorrectAnswers(
            quizContent.value, selectedAnswers.value);
        if (correctCount == 6 || correctCount == 7) {
          badgeLevel = 1;
        } else if (correctCount == 8 || correctCount == 9) {
          badgeLevel = 2;
        } else {
          badgeLevel = 3;
        }

        if (skillsDeveloped.containsKey(selectedSkill.skillName)) {
          skillsDeveloped[selectedSkill.skillName]
              [selectedSubskill.subSkillName] = {
            'status': 'GRADED',
            'grade': badgeLevel,
            'score': correctCount,
            'answers': selectedAnswers.value,
            'remarks': ''
          };
        } else {
          skillsDeveloped[selectedSkill.skillName] = {
            selectedSubskill.subSkillName: {
              'status': 'GRADED',
              'grade': badgeLevel,
              'score': correctCount,
              'answers': selectedAnswers.value,
              'remarks': ''
            }
          };
        }

        await skillsViewModel.saveProgress(skillsDeveloped);

        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text('Successfully processed quiz results!')));
        Navigator.of(context).push(MaterialPageRoute(
            builder: (context) => SubmittedQuizResultPage(
                selectedSkill: selectedSkill,
                selectedSubskill: selectedSubskill)));
      } catch (error) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error processing quiz results: $error')));
        isLoading.value = false;
      }
    }

    void nextQuestion() {
      if (currentQuestionIndex.value == quizContent.value.length - 1) {
        for (int i = 0; i < selectedAnswers.value.length; i++) {
          if (selectedAnswers.value[i] == null) {
            currentQuestionIndex.value = i;
            currentChoices.value = Map<String, dynamic>.from(
                quizContent.value[currentQuestionIndex.value]['options']);
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content:
                    Text('You have not yet answered question # ${i + 1}')));
            return;
          }
        }
        updateQuizAnswers();
        return;
      }
      currentQuestionIndex.value++;
      currentChoices.value = Map<String, dynamic>.from(
          quizContent.value[currentQuestionIndex.value]['options']);
    }

    return Scaffold(
      appBar: AppBar(
          title: Center(
        child: Text(selectedSubskill.subSkillName,
            style: AppTextStyles.poppins(
                textStyle: const TextStyle(fontWeight: FontWeight.bold))),
      )),
      body: isLoading.value
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                children: [
                  _questionContainer(
                      context,
                      '${currentQuestionIndex.value + 1}. ${quizContent.value[currentQuestionIndex.value]['question']}'),
                  const SizedBox(height: 30),
                  ...currentChoices.value.entries.map((option) {
                    return AnswerButton(
                      letter: option.key,
                      answer: '${option.key}) ${option.value}',
                      onTap: () => answerQuestion(option.key),
                      isSelected: checkIfSelected(option.key),
                    );
                  }),
                  const SizedBox(height: 60),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _navigatorButton('PREVIOUS', previousQuestion),
                      _navigatorButton('NEXT', nextQuestion)
                    ],
                  )
                ],
              )),
    );
  }

  int countCorrectAnswers(
      List<dynamic> quizContent, List<dynamic> selectedAnswers) {
    int numCorrect = 0;
    for (int i = 0; i < quizContent.length; i++) {
      if (quizContent[i]['answer'] == selectedAnswers[i]) {
        numCorrect++;
      }
    }
    return numCorrect;
  }

  Widget _questionContainer(BuildContext context, String question) {
    return Container(
      height: 150,
      width: MediaQuery.sizeOf(context).width * 0.95,
      decoration: const BoxDecoration(
          color: Color.fromARGB(255, 21, 57, 119),
          borderRadius: BorderRadius.all(Radius.circular(20))),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 23),
        child: SingleChildScrollView(
          child: Text(question,
              textAlign: TextAlign.left,
              style: const TextStyle(
                  fontSize: 20,
                  color: Colors.white,
                  fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }

  Widget _navigatorButton(String text, void Function() onPress) {
    return SizedBox(
        width: 100,
        child: ElevatedButton(
          onPressed: onPress,
          style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 34, 52, 189)),
          child: Text(text),
        ));
  }
}
