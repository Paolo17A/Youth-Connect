import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/routing/app_routes.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:ywda/features/account/presentation/viewmodels/account_viewmodel.dart';
import 'package:ywda/features/surveys/presentation/viewmodels/survey_viewmodel.dart';

class AnswerSurveyPage extends HookConsumerWidget {
  const AnswerSurveyPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = useState(true);
    final surveyQuestions = useState<List<dynamic>>([]);
    final surveyId = useState('');
    final surveyControllers = useState<List<TextEditingController>>([]);
    final surveyViewModel = ref.read(surveyViewModelProvider);
    final accountViewModel = ref.read(accountViewModelProvider);

    DateTime toDateTime(dynamic value) {
      if (value is DateTime) return value;
      return (value as dynamic).toDate() as DateTime;
    }

    List<dynamic> readStoredAnswers(dynamic stored) {
      if (stored is List) return stored;
      if (stored is Map) {
        return List.generate(
          stored.length,
          (index) => stored['$index'],
        );
      }
      return [];
    }

    useEffect(() {
      return () {
        for (final controller in surveyControllers.value) {
          controller.dispose();
        }
      };
    }, [surveyControllers.value]);

    useEffect(() {
      Future<void> getSurveyOnline() async {
        try {
          isLoading.value = true;
          final surveys = await surveyViewModel.getAllSurveys();
          surveys.sort((a, b) => toDateTime(b['dateAdded'])
              .compareTo(toDateTime(a['dateAdded'])));

          final latest = surveys.first;
          surveyId.value = latest['id'] as String;
          surveyQuestions.value = latest['questions'] as List<dynamic>;
          final controllers = List.generate(
            surveyQuestions.value.length,
            (_) => TextEditingController(),
          );

          final profile = await accountViewModel.getProfile();
          final surveyAnswers =
              profile?['surveyAnswers'] as Map<String, dynamic>? ?? {};
          if (surveyAnswers.containsKey(surveyId.value)) {
            final answers = readStoredAnswers(surveyAnswers[surveyId.value]);
            for (int i = 0; i < answers.length; i++) {
              controllers[i].text = answers[i] as String;
            }
          }
          surveyControllers.value = controllers;
          isLoading.value = false;
        } catch (error) {
          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Error getting current survey: $error')));
          isLoading.value = false;
        }
      }

      WidgetsBinding.instance.addPostFrameCallback((_) {
        getSurveyOnline();
      });
      return null;
    }, const []);

    Future<void> submitSurvey() async {
      for (int i = 0; i < surveyControllers.value.length; i++) {
        if (surveyControllers.value[i].text.isEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
              content: Text('Please answer all survey questions.')));
          return;
        }
      }
      try {
        isLoading.value = true;
        final answersToSubmit = <String, dynamic>{};
        for (int i = 0; i < surveyControllers.value.length; i++) {
          answersToSubmit['$i'] = surveyControllers.value[i].text.trim();
        }

        await surveyViewModel.saveAnswers(
          surveyId.value,
          answersToSubmit,
        );

        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text('Successfully submitted self-identification survey!')));
        context.go(AppRoutes.assessment);
      } catch (error) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error submitting survey: $error')));
        isLoading.value = false;
      }
    }

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
          appBar: AppBar(
              title: Text('SELF IDENTIFICATION',
                  style: AppTextStyles.poppins(
                      textStyle:
                          const TextStyle(fontWeight: FontWeight.bold)))),
          body: isLoading.value
              ? const Center(child: CircularProgressIndicator())
              : Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    children: [
                      ListView.builder(
                          shrinkWrap: true,
                          itemCount: surveyQuestions.value.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: const EdgeInsets.all(10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(surveyQuestions.value[index]['question'],
                                      style: AppTextStyles.poppins(
                                          textStyle: const TextStyle(
                                              fontWeight: FontWeight.bold))),
                                  TextField(
                                      controller: surveyControllers.value[index],
                                      keyboardType: surveyQuestions.value[index]
                                                  ['questionType'] ==
                                              'ESSAY'
                                          ? TextInputType.multiline
                                          : TextInputType.number,
                                      maxLines:
                                          surveyQuestions.value[index]['questionType'] == 'ESSAY'
                                              ? 5
                                              : 1,
                                      decoration: InputDecoration(
                                          enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              borderSide: const BorderSide(
                                                  color: Colors.black,
                                                  width: 1)),
                                          focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              borderSide: const BorderSide(
                                                  color: Colors.black,
                                                  width: 1)),
                                          contentPadding: const EdgeInsets.symmetric(
                                              vertical: 10, horizontal: 10)))
                                ],
                              ),
                            );
                          }),
                      Padding(
                        padding: const EdgeInsets.all(15),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            ElevatedButton(
                                onPressed: submitSurvey,
                                style: ElevatedButton.styleFrom(
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(30))),
                                child: const Text('SUBMIT')),
                          ],
                        ),
                      )
                    ],
                  ),
                )),
    );
  }
}
