import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:ywda/features/skills/presentation/viewmodels/skills_viewmodel.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_textfield_widget.dart';
import 'package:ywda/core/models/skill_development_model.dart';
import 'package:ywda/features/skills/presentation/pages/selected_skill_page.dart';
import 'package:ywda/core/utils/instruction_dialogue_util.dart';

class SelectedSubskillPage extends HookConsumerWidget {
  final SkillDevelopmentModel selectedSkill;
  final SubSkillModel selectedSubskill;
  const SelectedSubskillPage(
      {super.key, required this.selectedSkill, required this.selectedSubskill});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = useState(false);
    final titleController = useTextEditingController();
    final urlController = useTextEditingController();
    final skillsViewModel = ref.read(skillsViewModelProvider);

    Future<void> submitVideoContent() async {
      if (titleController.text.isEmpty || urlController.text.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Please fill up all fields')));
        return;
      } else if (titleController.text.length < 5 ||
          titleController.text.length > 50) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text('Title should be 5 - 50 characters long.')));
        return;
      }
      if (!Uri.tryParse(urlController.text.trim())!.hasAbsolutePath) {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text('enter a valid URL')));
        return;
      }

      try {
        isLoading.value = true;

        final skillsDeveloped = Map<String, dynamic>.from(
            await skillsViewModel.getProgress() ?? {});
        if (skillsDeveloped.containsKey(selectedSkill.skillName)) {
          skillsDeveloped[selectedSkill.skillName]
              [selectedSubskill.subSkillName] = {
            'status': 'PENDING',
            'grade': 0,
            'videoTitle': titleController.text.trim(),
            'videoURL': urlController.text.trim(),
            'remarks': ''
          };
        } else {
          skillsDeveloped[selectedSkill.skillName] = {
            selectedSubskill.subSkillName: {
              'status': 'PENDING',
              'grade': 0,
              'videoTitle': titleController.text.trim(),
              'videoURL': urlController.text.trim(),
              'remarks': ''
            }
          };
        }

        await skillsViewModel.saveProgress(skillsDeveloped);

        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Successfully sent entry!')));
        Navigator.of(context).pop();
        Navigator.of(context).pushReplacement(MaterialPageRoute(
            builder: (context) =>
                SelectedSkillPage(selectedSkill: selectedSkill)));
      } catch (error) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error submitting video content: $error')));
      }
    }

    Future<void> submitEssayContent() async {
      if (titleController.text.isEmpty || urlController.text.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Please fill up all fields')));
        return;
      } else if (titleController.text.length < 5 ||
          titleController.text.length > 50) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text('Title should be 5 - 50 characters long.')));
        return;
      }
      if (urlController.text.length < 50) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text('Essay should be at least 50 characters long.')));
        return;
      }

      try {
        isLoading.value = true;

        final skillsDeveloped = Map<String, dynamic>.from(
            await skillsViewModel.getProgress() ?? {});

        if (skillsDeveloped.containsKey(selectedSkill.skillName)) {
          skillsDeveloped[selectedSkill.skillName]
              [selectedSubskill.subSkillName] = {
            'status': 'PENDING',
            'grade': 0.0,
            'essayTitle': titleController.text.trim(),
            'essayContent': urlController.text.trim(),
            'remarks': ''
          };
        } else {
          skillsDeveloped[selectedSkill.skillName] = {
            selectedSubskill.subSkillName: {
              'status': 'PENDING',
              'grade': 0.0,
              'essayTitle': titleController.text.trim(),
              'essayContent': urlController.text.trim(),
              'remarks': ''
            }
          };
        }

        await skillsViewModel.saveProgress(skillsDeveloped);

        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Successfully sent entry!')));
        Navigator.of(context).pop();
        Navigator.of(context).pushReplacement(MaterialPageRoute(
            builder: (context) =>
                SelectedSkillPage(selectedSkill: selectedSkill)));
      } catch (error) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error submitting essay content: $error')));
      }
    }

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        if (titleController.text.isEmpty || urlController.text.isEmpty) {
          Navigator.of(context).pop();
          return;
        }
        final shouldQuit = await showDialog(
          context: context,
          builder: (context) => AlertDialog(
            content: const Text(
                'Are you sure you want to leave? You haven\'t finished submitting your content yet.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: const Text('Back'),
              ),
            ],
          ),
        );

        if (shouldQuit == true) {
          Navigator.of(context).pop();
        }
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Center(
              child: Text(selectedSubskill.subSkillName,
                  style: AppTextStyles.poppins(
                      textStyle: const TextStyle(
                          fontWeight: FontWeight.bold, color: Colors.black)))),
          actions: [
            IconButton(
                onPressed: () {
                  displayInstructionDialogue(
                      context,
                      selectedSubskill.taskName,
                      selectedSubskill.taskDescription);
                },
                icon: const Icon(Icons.help_outline_rounded))
          ],
        ),
        body: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: SingleChildScrollView(
            child: Stack(children: [
              if (selectedSubskill.requiredTaskType == TaskType.VIDEO)
                videoUploadPage(context, titleController, urlController,
                    submitVideoContent)
              else if (selectedSubskill.requiredTaskType == TaskType.ESSAY)
                essayUploadPage(context, titleController, urlController,
                    submitEssayContent)
              else
                quizPage(context),
              if (isLoading.value)
                Container(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height,
                    color: Colors.black.withValues(alpha: 0.5),
                    child: const Center(child: CircularProgressIndicator()))
            ]),
          ),
        ),
      ),
    );
  }

  Widget videoUploadPage(
      BuildContext context,
      TextEditingController titleController,
      TextEditingController urlController,
      Future<void> Function() onSubmit) {
    return Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            const SizedBox(height: 30),
            const Row(children: [
              Text('Video Title'),
            ]),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: customTextField(
                  'Video Title', titleController, TextInputType.text),
            ),
            const SizedBox(height: 30),
            const Row(children: [
              Text('Video URL'),
            ]),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: customTextField(
                  'Video URL', urlController, TextInputType.url),
            ),
            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  SizedBox(
                      width: 125,
                      child: ElevatedButton(
                          onPressed: onSubmit,
                          style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30))),
                          child: const Text('SUBMIT'))),
                ],
              ),
            )
          ],
        ));
  }

  Widget essayUploadPage(
      BuildContext context,
      TextEditingController titleController,
      TextEditingController urlController,
      Future<void> Function() onSubmit) {
    return Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            const SizedBox(height: 30),
            const Row(children: [
              Text('Essay Title'),
            ]),
            customTextField(
                'Essay Title', titleController, TextInputType.text),
            const SizedBox(height: 50),
            const Row(children: [
              Text('Essay Content'),
            ]),
            customTextField('Write Your Essay Here', urlController,
                TextInputType.multiline),
            const SizedBox(height: 50),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  SizedBox(
                      width: 125,
                      child: ElevatedButton(
                          onPressed: onSubmit,
                          style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30))),
                          child: const Text('SUBMIT'))),
                ],
              ),
            )
          ],
        ));
  }

  Widget quizPage(BuildContext context) {
    return const SingleChildScrollView(
      child: Padding(
          padding: EdgeInsets.all(10),
          child: SingleChildScrollView(child: Column())),
    );
  }
}
