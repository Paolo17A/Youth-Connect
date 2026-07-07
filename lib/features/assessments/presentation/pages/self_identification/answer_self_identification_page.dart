import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/models/self_identification_model.dart';
import 'package:ywda/core/routing/app_routes.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:ywda/features/assessments/presentation/viewmodels/assessment_viewmodel.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_textfield_widget.dart';

class AnswerSelfIdentificationPage extends HookConsumerWidget {
  final String category;
  final String question;
  final int questionIndex;
  const AnswerSelfIdentificationPage(
      {super.key,
      required this.category,
      required this.question,
      required this.questionIndex});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = useState(false);
    final answerController = useTextEditingController();
    final assessmentViewModel = ref.read(assessmentViewModelProvider);

    Future<void> submitAnswer() async {
      FocusScope.of(context).unfocus();
      final scaffoldMessenger = ScaffoldMessenger.of(context);
      if (answerController.text.isEmpty || answerController.text.length < 20) {
        scaffoldMessenger.showSnackBar(const SnackBar(
            content: Text(
                'Please input an entry that is at least 20 characters long.')));
        return;
      }

      try {
        isLoading.value = true;

        final selfIdentificationData = Map<String, dynamic>.from(
            await assessmentViewModel.getSelfIdentification());

        if (selfIdentificationData.containsKey(category)) {
          selfIdentificationData[category][question] = {
            'answer': answerController.text.trim(),
            'dateAdded': DateTime.now()
          };
        } else {
          selfIdentificationData[category] = {
            question: {
              'answer': answerController.text.trim(),
              'dateAdded': DateTime.now()
            }
          };
        }

        await assessmentViewModel.setSelfIdentification(
            selfIdentificationData);

        isLoading.value = false;
        scaffoldMessenger.showSnackBar(const SnackBar(
            content: Text('Successfully added self identification entry.')));
        context.go(
          category == allSelfIdentification[0].category
              ? AppRoutes.selfIdentification
              : AppRoutes.selfIdentificationCategory,
        );
      } catch (error) {
        scaffoldMessenger.showSnackBar(
            SnackBar(content: Text('Error submitting your answer: $error')));
      }
    }

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SafeArea(
            child: Stack(
          children: [
            SingleChildScrollView(
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    image: const DecorationImage(
                        image: AssetImage('assets/images/icons/si_bg.jpg'),
                        fit: BoxFit.cover)),
              ),
            ),
            Positioned(
              bottom: -135,
              left: -150,
              child: Image.asset('assets/images/icons/self.png', scale: 0.9),
            ),
            Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                children: [
                  Padding(
                      padding: const EdgeInsets.all(4),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Image.asset(
                            'assets/images/icons/icon-edit.png',
                            scale: 2,
                          ),
                          TextButton(
                              onPressed: () {
                                Navigator.of(context).pop();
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
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Text(
                        category == allSelfIdentification[0].category
                            ? 'Self-Identification'
                            : category,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.satisfy(
                            textStyle: const TextStyle(fontSize: 32))),
                  ),
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.88,
                    child: Text(question,
                        style: AppTextStyles.poppins(
                            textStyle: const TextStyle(fontSize: 21))),
                  ),
                  Row(
                    children: [
                      Text('Question #$questionIndex',
                          style: AppTextStyles.sarala(
                              textStyle: const TextStyle(
                                  fontSize: 16, color: Colors.grey))),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    child: selfIdentificationTextField(
                        'Type your answer here...',
                        answerController,
                        TextInputType.multiline,
                        false),
                  ),
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 9, vertical: 19),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        ElevatedButton(
                            onPressed: submitAnswer,
                            style: ElevatedButton.styleFrom(
                                backgroundColor:
                                    const Color.fromARGB(255, 175, 210, 244),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(40))),
                            child: Text('SUBMIT',
                                style: AppTextStyles.poppins(
                                    color: Colors.black,
                                    textStyle: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18))))
                      ],
                    ),
                  )
                ],
              ),
            ),
            if (isLoading.value)
              Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                color: Colors.black.withValues(alpha: 0.5),
                child: const Center(
                  child: CircularProgressIndicator(),
                ),
              ),
          ],
        )),
      ),
    );
  }
}
