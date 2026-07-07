import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/models/self_identification_model.dart';
import 'package:ywda/core/routing/app_routes.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:ywda/core/utils/image_util.dart';
import 'package:ywda/core/utils/toast_util.dart';
import 'package:ywda/features/assessments/presentation/viewmodels/assessment_viewmodel.dart';

class SelfIdentificationCategoryPage extends HookConsumerWidget {
  const SelfIdentificationCategoryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = useState(true);
    final categoryComplete = useState(true);
    final selfIdentity = useState<Map<dynamic, dynamic>>({});
    final currentCategoryIndex = useState(0);
    final assessmentViewModel = ref.read(assessmentViewModelProvider);

    DateTime toDateTime(dynamic value) {
      if (value is DateTime) return value;
      return (value as dynamic).toDate() as DateTime;
    }

    bool containsThisQuestion(String question) {
      if (!selfIdentity.value.containsKey(
          allSelfIdentification[currentCategoryIndex.value].category)) {
        return false;
      }

      if ((selfIdentity.value[
                  allSelfIdentification[currentCategoryIndex.value].category]
              as Map<dynamic, dynamic>)
          .containsKey(question)) {
        return true;
      } else {
        return false;
      }
    }

    Future<void> getSelfIdentificationData() async {
      try {
        final identity = await assessmentViewModel.getSelfIdentification();
        selfIdentity.value = identity;

        var categoryIndex = identity.length;
        if ((identity[allSelfIdentification[categoryIndex - 1].category]
                    as Map<dynamic, dynamic>)
                .length !=
            allSelfIdentification[categoryIndex - 1].questions.length) {
          categoryIndex--;
        }
        currentCategoryIndex.value = categoryIndex;

        if (identity.containsKey(
                allSelfIdentification[categoryIndex].category) &&
            (identity[allSelfIdentification[categoryIndex].category]
                        as Map<dynamic, dynamic>)
                    .length ==
                allSelfIdentification[categoryIndex].questions.length) {
          categoryComplete.value = true;
        } else {
          categoryComplete.value = false;
        }
        isLoading.value = false;
      } catch (error) {
        showToast('Error getting self identification data: $error');
      }
    }

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        getSelfIdentificationData();
      });
      return null;
    }, const []);

    final categoryIndex = currentCategoryIndex.value;

    return Scaffold(
        body: SafeArea(
      child: isLoading.value
          ? const Center(child: CircularProgressIndicator())
          : Stack(
              children: [
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      image: const DecorationImage(
                          image:
                              AssetImage(AppImages.siBg),
                          fit: BoxFit.cover)),
                ),
                Positioned(
                  bottom: -135,
                  left: -150,
                  child: Image.asset(AppImages.self,
                      scale: 0.9),
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height,
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(30),
                        child: Text(
                            allSelfIdentification[categoryIndex].category,
                            style: AppTextStyles.satisfy(
                                textStyle: const TextStyle(
                                    fontSize: 30,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black))),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.85,
                        decoration: BoxDecoration(
                            border: Border.all(color: Colors.black, width: 0.2),
                            borderRadius: BorderRadius.circular(25),
                            color: const Color.fromARGB(255, 219, 219, 219)),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 35),
                          child: ListView.builder(
                              shrinkWrap: true,
                              itemCount: allSelfIdentification[categoryIndex]
                                  .questions
                                  .length,
                              itemBuilder: (context, index) {
                                return GestureDetector(
                                  onTap: () {
                                    if (containsThisQuestion(
                                        allSelfIdentification[categoryIndex]
                                            .questions[index])) {
                                      String selectedCategory =
                                          allSelfIdentification[categoryIndex]
                                              .category;
                                      String selectedQuestion =
                                          allSelfIdentification[categoryIndex]
                                              .questions[index];

                                      String thisAnswer = (selfIdentity
                                                  .value[selectedCategory]
                                              [selectedQuestion]
                                          as Map<dynamic, dynamic>)['answer'];
                                      DateTime dateAdded = toDateTime(
                                          (selfIdentity.value[selectedCategory]
                                                      [selectedQuestion]
                                                  as Map<dynamic, dynamic>)[
                                              'dateAdded']);
                                      context.push(
                                          AppRoutes.selfIdentificationViewAnswer,
                                          extra: {
                                            'category': selectedCategory,
                                            'question': selectedQuestion,
                                            'answer': thisAnswer,
                                            'dateAnswered': dateAdded,
                                          });
                                    } else {
                                      context.push(
                                        AppRoutes.selfIdentificationAnswer,
                                        extra: {
                                          'category': allSelfIdentification[
                                                  categoryIndex]
                                              .category,
                                          'question': allSelfIdentification[
                                                  categoryIndex]
                                              .questions[index],
                                          'questionIndex': index + 1,
                                        },
                                      );
                                    }
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.all(7),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                            width: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.05,
                                            height: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.05,
                                            decoration: BoxDecoration(
                                                color: containsThisQuestion(
                                                        allSelfIdentification[
                                                                categoryIndex]
                                                            .questions[index])
                                                    ? Colors.black
                                                    : null,
                                                border: Border.all(
                                                    color: Colors.black))),
                                        SizedBox(
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.7,
                                          child: Text(
                                              allSelfIdentification[
                                                      categoryIndex]
                                                  .questions[index],
                                              style: AppTextStyles.poppins(
                                                  textStyle: TextStyle(
                                                      decoration: containsThisQuestion(
                                                              allSelfIdentification[
                                                                          categoryIndex]
                                                                      .questions[
                                                                  index])
                                                          ? TextDecoration
                                                              .lineThrough
                                                          : TextDecoration
                                                              .none))),
                                        )
                                      ],
                                    ),
                                  ),
                                );
                              }),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 29, vertical: 19),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            SizedBox(
                              width: 110,
                              child: ElevatedButton(
                                  onPressed:
                                      categoryComplete.value ? () {} : null,
                                  style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color.fromARGB(
                                          255, 175, 210, 244),
                                      foregroundColor: Colors.black,
                                      disabledBackgroundColor: const Color.fromARGB(
                                          255, 153, 165, 177),
                                      disabledForegroundColor:
                                          const Color.fromARGB(
                                              255, 132, 126, 126),
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(40))),
                                  child: Text('NEXT',
                                      style: AppTextStyles.poppins(
                                          textStyle: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 18)))),
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
    ));
  }
}
