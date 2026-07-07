import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:ywda/core/models/self_identification_model.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:ywda/core/utils/image_util.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_textfield_widget.dart';

class ViewSelfIdentificationAnswersPage extends HookConsumerWidget {
  final String category;
  final String question;
  final String answer;
  final DateTime dateAnswered;
  const ViewSelfIdentificationAnswersPage(
      {super.key,
      required this.category,
      required this.question,
      required this.answer,
      required this.dateAnswered});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final answerController = useTextEditingController(text: answer);

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
          child: Stack(
        children: [
          SingleChildScrollView(
            child: Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  image: const DecorationImage(
                      image: AssetImage(AppImages.siBg),
                      fit: BoxFit.cover)),
            ),
          ),
          Positioned(
            bottom: -135,
            left: -150,
            child: Image.asset(AppImages.self, scale: 0.9),
          ),
          Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              children: [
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
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Row(
                    children: [
                      Text(
                          'Date Answered: ${DateFormat('dd MMM yyyy').format(dateAnswered)}',
                          style: const TextStyle(
                              color: Colors.grey, fontSize: 15)),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  child: selfIdentificationTextField('Display Answer...',
                      answerController, TextInputType.multiline, true),
                )
              ],
            ),
          )
        ],
      )),
    );
  }
}
