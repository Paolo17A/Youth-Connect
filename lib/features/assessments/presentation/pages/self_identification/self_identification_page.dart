import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/routing/app_routes.dart';
import 'package:ywda/core/models/self_identification_model.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:ywda/features/assessments/presentation/viewmodels/assessment_viewmodel.dart';
import 'package:ywda/features/assessments/presentation/pages/self_identification/answer_self_identification_page.dart';
import 'package:ywda/features/assessments/presentation/pages/self_identification/self_identification_answered_categories_page.dart';
import 'package:ywda/features/assessments/presentation/pages/self_identification/view_self_identification_answers_page.dart';

class SelfIdentificationPage extends HookConsumerWidget {
  const SelfIdentificationPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = useState(true);
    final preRequisitesDone = useState(true);
    final allQuestionsAnswered = useState(false);
    final selfIdentity = useState<Map<dynamic, dynamic>>({});
    final assessmentViewModel = ref.read(assessmentViewModelProvider);

    DateTime toDateTime(dynamic value) {
      if (value is DateTime) return value;
      return (value as dynamic).toDate() as DateTime;
    }

    bool containsThisPrerequisite(String prereq) {
      if (selfIdentity.value.isEmpty ||
          !selfIdentity.value.containsKey(allSelfIdentification[0].category)) {
        return false;
      }

      if ((selfIdentity.value[allSelfIdentification[0].category]
              as Map<dynamic, dynamic>)
          .containsKey(prereq)) {
        return true;
      } else {
        return false;
      }
    }

    Future<void> getSelfIdentificationData() async {
      try {
        final identity = await assessmentViewModel.getSelfIdentification();
        selfIdentity.value = identity;

        if (identity.containsKey(allSelfIdentification[0].category) &&
            (identity[allSelfIdentification[0].category]
                        as Map<dynamic, dynamic>)
                    .length ==
                allSelfIdentification[0].questions.length) {
          preRequisitesDone.value = true;
        } else {
          preRequisitesDone.value = false;
        }

        if (identity.containsKey(
                allSelfIdentification[allSelfIdentification.length - 1]
                    .category) &&
            (identity[allSelfIdentification[allSelfIdentification.length - 1]
                        .category] as Map<dynamic, dynamic>)
                    .length ==
                allSelfIdentification[allSelfIdentification.length - 1]
                    .questions
                    .length) {
          allQuestionsAnswered.value = true;
        }
        isLoading.value = false;
      } catch (error) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text('Error getting self identification data: $error')));
      }
    }

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        getSelfIdentificationData();
      });
      return null;
    }, const []);

    return Scaffold(
        backgroundColor: const Color.fromARGB(255, 132, 171, 207),
        body: isLoading.value
            ? const Center(child: CircularProgressIndicator())
            : Padding(
                padding: const EdgeInsets.all(10),
                child: Center(
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width * 0.9,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text('Self-Identification',
                            style: AppTextStyles.notoSansBengali(
                                textStyle: const TextStyle(
                                    fontSize: 30,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black))),
                        Container(
                          width: MediaQuery.of(context).size.width * 0.85,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(25),
                              image: const DecorationImage(
                                  image: AssetImage(
                                      'assets/images/icons/si_bg-portrait.jpg'),
                                  fit: BoxFit.cover)),
                          child: Padding(
                            padding: const EdgeInsets.all(10),
                            child: Column(
                              children: [
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 20),
                                  child: Text(
                                      'Answer the questions before we start.',
                                      style: AppTextStyles.notoSansBengali(
                                          textStyle: const TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold))),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 10),
                                  child: ListView.builder(
                                      shrinkWrap: true,
                                      itemCount: allSelfIdentification[0]
                                          .questions
                                          .length,
                                      itemBuilder: (context, index) {
                                        return GestureDetector(
                                          onTap: () {
                                            if (containsThisPrerequisite(
                                                allSelfIdentification[0]
                                                    .questions[index])) {
                                              String selectedCategory =
                                                  allSelfIdentification[0]
                                                      .category;
                                              String selectedQuestion =
                                                  allSelfIdentification[0]
                                                      .questions[index];

                                              String thisAnswer = (selfIdentity
                                                              .value[
                                                          selectedCategory]
                                                      [selectedQuestion]
                                                  as Map<dynamic, dynamic>)['answer'];
                                              final dateAdded = (selfIdentity
                                                              .value[
                                                          selectedCategory]
                                                      [selectedQuestion]
                                                  as Map<dynamic, dynamic>)['dateAdded'];
                                              Navigator.of(context).push(MaterialPageRoute(
                                                  builder: (context) =>
                                                      ViewSelfIdentificationAnswersPage(
                                                          category:
                                                              selectedCategory,
                                                          question:
                                                              selectedQuestion,
                                                          answer: thisAnswer,
                                                          dateAnswered:
                                                              toDateTime(
                                                                  dateAdded))));
                                            } else {
                                              Navigator.of(context).push(
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                          AnswerSelfIdentificationPage(
                                                            category:
                                                                allSelfIdentification[
                                                                        0]
                                                                    .category,
                                                            question:
                                                                allSelfIdentification[
                                                                            0]
                                                                        .questions[
                                                                    index],
                                                            questionIndex:
                                                                index + 1,
                                                          )));
                                            }
                                          },
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 4),
                                            child: SizedBox(
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.5,
                                                height: 70,
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceEvenly,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Text('#${index + 1}',
                                                        style: AppTextStyles.novaScript(
                                                            textStyle: TextStyle(
                                                                color: containsThisPrerequisite(allSelfIdentification[0]
                                                                            .questions[
                                                                        index])
                                                                    ? const Color
                                                                        .fromARGB(
                                                                            255,
                                                                            34,
                                                                            52,
                                                                            189)
                                                                    : Colors
                                                                        .grey,
                                                                fontStyle:
                                                                    FontStyle
                                                                        .italic,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                fontSize: 23))),
                                                    Padding(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          horizontal: 15),
                                                      child: SizedBox(
                                                        width: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .width *
                                                            0.55,
                                                        child: Text(
                                                          allSelfIdentification[
                                                                  0]
                                                              .questions[index],
                                                          style: AppTextStyles
                                                              .notoSerif(),
                                                        ),
                                                      ),
                                                    )
                                                  ],
                                                )),
                                          ),
                                        );
                                      }),
                                )
                              ],
                            ),
                          ),
                        ),
                        if (!allQuestionsAnswered.value)
                          SizedBox(
                              child: ElevatedButton(
                                  onPressed: preRequisitesDone.value
                                      ? () {
                                          context.go(AppRoutes.selfIdentificationCategory);
                                        }
                                      : null,
                                  style: ElevatedButton.styleFrom(
                                      backgroundColor:
                                          const Color.fromARGB(255, 34, 52, 189),
                                      disabledBackgroundColor: Colors.grey,
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(40))),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 10, horizontal: 20),
                                    child: Text('START',
                                        style: AppTextStyles.poppins(
                                            textStyle: const TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 30))),
                                  ))),
                        if (preRequisitesDone.value &&
                            selfIdentity.value
                                .containsKey(allSelfIdentification[1].category))
                          SizedBox(
                            width: 230,
                            child: ElevatedButton(
                                onPressed: () {
                                  Navigator.of(context).push(MaterialPageRoute(
                                      builder: (context) =>
                                          SelfIdentificationAnsweredCategoriesPage(
                                              userAnswers: selfIdentity.value)));
                                },
                                style: ElevatedButton.styleFrom(
                                    backgroundColor:
                                        const Color.fromARGB(255, 34, 52, 189),
                                    disabledBackgroundColor: Colors.grey,
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(40))),
                                child: Text('VIEW PREVIOUS ANSWERS',
                                    style: AppTextStyles.poppins(
                                        textStyle: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 14)))),
                          )
                      ],
                    ),
                  ),
                )));
  }
}
