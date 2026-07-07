import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/routing/app_routes.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:ywda/core/utils/instruction_dialogue_util.dart';
import 'package:ywda/features/assessments/presentation/viewmodels/assessment_viewmodel.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_buttons_widgets.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_containers_widget.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_textfield_widget.dart';

class AddEmotionEntryPage extends HookConsumerWidget {
  const AddEmotionEntryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = useState(false);
    final selectedEmotion = useState('');
    final descriptionController = useTextEditingController();
    final assessmentViewModel = ref.read(assessmentViewModelProvider);

    String getEmotionCloudPath() {
      if (selectedEmotion.value == 'HAPPY') {
        return 'assets/images/emotions/happiness.png';
      }
      if (selectedEmotion.value == 'ANGRY') {
        return 'assets/images/emotions/anger.png';
      }
      if (selectedEmotion.value == 'BORED') {
        return 'assets/images/emotions/bored.png';
      }
      if (selectedEmotion.value == 'IDK') {
        return 'assets/images/emotions/Idk what to feel.png';
      }
      if (selectedEmotion.value == 'SAD') {
        return 'assets/images/emotions/sadness.png';
      }
      if (selectedEmotion.value == 'STRESS') {
        return 'assets/images/emotions/stress.png';
      }
      return 'assets/images/emotions/null.png';
    }

    Future<void> addEmotionalEntry() async {
      final scaffoldMessenger = ScaffoldMessenger.of(context);
      final navigator = Navigator.of(context);
      if (selectedEmotion.value.isEmpty) {
        scaffoldMessenger.showSnackBar(
            const SnackBar(content: Text('Please select an emotion')));
        return;
      }
      if (descriptionController.text.isEmpty) {
        scaffoldMessenger.showSnackBar(const SnackBar(
            content:
                Text('Please input a descripion for your current emotion.')));
        return;
      }
      try {
        isLoading.value = true;
        final emotionTracker = Map<String, dynamic>.from(
            await assessmentViewModel.getEmotionTracker());
        final emotionEntryID = DateTime.now().millisecondsSinceEpoch.toString();
        emotionTracker[emotionEntryID] = {
          'emotion': selectedEmotion.value,
          'description': descriptionController.text.trim(),
          'dateTime': DateTime.now(),
        };
        await assessmentViewModel.setEmotionTracker(emotionTracker);
        scaffoldMessenger.showSnackBar(const SnackBar(
            content: Text('Successfully added new emotional tracker entry.')));
        navigator.pop();
        navigator.popAndPushNamed('/mentalHealth');
      } catch (error) {
        scaffoldMessenger.showSnackBar(SnackBar(
            content: Text('Error Adding Emotional Tracker Entry: $error')));
        isLoading.value = false;
      }
    }

    void showEmotionSelectionDialog() {
      showDialog(
          context: context,
          builder: (dialogContext) => AlertDialog(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30)),
              content: SingleChildScrollView(
                child: SizedBox(
                  width: MediaQuery.of(context).size.width * 0.7,
                  child: Column(
                    children: [
                      ListTile(
                          tileColor: Colors.white,
                          shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(30),
                                  topRight: Radius.circular(30))),
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Image.asset('assets/images/emotions/anger.png',
                                  scale: 10),
                              SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.45,
                                  child: const Center(child: Text('ANGRY'))),
                            ],
                          ),
                          onTap: () {
                            Navigator.of(dialogContext).pop();
                            selectedEmotion.value = 'ANGRY';
                          }),
                      ListTile(
                          tileColor: Colors.white,
                          shape: const RoundedRectangleBorder(),
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Image.asset('assets/images/emotions/bored.png',
                                  scale: 10),
                              SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.45,
                                  child: const Center(child: Text('BORED'))),
                            ],
                          ),
                          onTap: () {
                            Navigator.of(dialogContext).pop();
                            selectedEmotion.value = 'BORED';
                          }),
                      ListTile(
                          tileColor: Colors.white,
                          shape: const RoundedRectangleBorder(),
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Image.asset(
                                  'assets/images/emotions/happiness.png',
                                  scale: 10),
                              SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.45,
                                  child: const Center(child: Text('HAPPY'))),
                            ],
                          ),
                          onTap: () {
                            Navigator.of(dialogContext).pop();
                            selectedEmotion.value = 'HAPPY';
                          }),
                      ListTile(
                          tileColor: Colors.white,
                          shape: const RoundedRectangleBorder(),
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Image.asset(
                                  'assets/images/emotions/Idk what to feel.png',
                                  scale: 10),
                              SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.45,
                                  child: const Center(
                                      child: Text('IDK WHAT TO FEEL'))),
                            ],
                          ),
                          onTap: () {
                            Navigator.of(dialogContext).pop();
                            selectedEmotion.value = 'IDK';
                          }),
                      ListTile(
                          tileColor: Colors.white,
                          shape: const RoundedRectangleBorder(),
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Image.asset(
                                  'assets/images/emotions/sadness.png',
                                  scale: 10),
                              SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.45,
                                  child: const Center(child: Text('SAD'))),
                            ],
                          ),
                          onTap: () {
                            Navigator.of(dialogContext).pop();
                            selectedEmotion.value = 'SAD';
                          }),
                      ListTile(
                          tileColor: Colors.white,
                          shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(30),
                                  bottomRight: Radius.circular(30))),
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Image.asset('assets/images/emotions/stress.png',
                                  scale: 10),
                              SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.45,
                                  child: const Center(child: Text('STRESS'))),
                            ],
                          ),
                          onTap: () {
                            Navigator.of(dialogContext).pop();
                            selectedEmotion.value = 'STRESS';
                          }),
                    ],
                  ),
                ),
              )));
    }

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: switchedLoadingContainer(
            isLoading.value,
            SingleChildScrollView(
              child: Stack(
                children: [
                  Container(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                        image: const DecorationImage(
                            image:
                                AssetImage('assets/images/icons/si_bg.jpg'),
                            fit: BoxFit.cover)),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Image.asset('assets/images/icons/mh.png', scale: 1),
                  ),
                  SizedBox(
                      width: MediaQuery.of(context).size.width,
                      height: MediaQuery.of(context).size.height,
                      child: Column(
                        children: [
                          const Gap(30),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              IconButton(
                                  onPressed: () => Navigator.of(context).pop(),
                                  icon: const Icon(Icons.arrow_back)),
                              Row(
                                children: [
                                  IconButton(
                                      onPressed: () => context.go(
                                          AppRoutes.emotionTracker),
                                      icon: Image.asset(
                                          'assets/images/icons/brain.png')),
                                  IconButton(
                                      onPressed: () {
                                        selfAssessmentInstructionDialogue(
                                            context,
                                            'Share your Feelings today by choosing your dominant emotion and explain why you feel that way. You can track your daily emotions.',
                                            'Press the cloud to select an emotion',
                                            height: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.4);
                                      },
                                      icon: const Icon(
                                          Icons.help_outline_rounded)),
                                ],
                              )
                            ],
                          ),
                          Text('Emotional Tracker',
                              style: AppTextStyles.satisfy(
                                  textStyle: const TextStyle(
                                      fontSize: 30,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black))),
                          GestureDetector(
                            onTap: showEmotionSelectionDialog,
                            child: Image.asset(getEmotionCloudPath(), scale: 3),
                          ),
                          Container(
                            width: MediaQuery.of(context).size.width * 0.85,
                            decoration: BoxDecoration(
                                border:
                                    Border.all(color: Colors.black, width: 0.2),
                                borderRadius: BorderRadius.circular(10),
                                color:
                                    const Color.fromARGB(255, 219, 219, 219)),
                            child: customTextField('Type Here...',
                                descriptionController, TextInputType.multiline),
                          ),
                          submitSelfAssessmentEntry(
                              label: 'SUBMIT',
                              onPress: addEmotionalEntry)
                        ],
                      ))
                ],
              ),
            )),
      ),
    );
  }
}
