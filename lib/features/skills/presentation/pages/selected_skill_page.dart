import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:ywda/features/skills/presentation/viewmodels/skills_viewmodel.dart';
import 'package:ywda/core/models/skill_development_model.dart';
import 'package:ywda/features/skills/presentation/pages/answer_quiz_page.dart';
import 'package:ywda/features/skills/presentation/pages/selected_subskill_page.dart';
import 'package:ywda/features/skills/presentation/pages/skill_leaderboard_page.dart';
import 'package:ywda/features/skills/presentation/pages/submitted_quiz_result_page.dart';
import 'package:ywda/features/skills/presentation/pages/submitted_subskill_result_page.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_styling_widgets.dart';

class SelectedSkillPage extends HookConsumerWidget {
  final SkillDevelopmentModel selectedSkill;
  const SelectedSkillPage({super.key, required this.selectedSkill});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = useState(true);
    final developedSkills = useState<Map<dynamic, dynamic>>({});
    final skillsViewModel = ref.read(skillsViewModelProvider);

    Future<void> getUserData() async {
      try {
        developedSkills.value =
            await skillsViewModel.getProgress() ?? {};
        isLoading.value = false;
      } catch (error) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error getting developed skills: $error')));
        Navigator.pop(context);
      }
    }

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        getUserData();
      });
      return null;
    }, const []);

    return Scaffold(
      appBar: AppBar(
          title: Center(
              child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              selectedSkill.assetPath.isNotEmpty
                  ? Transform.scale(
                      scale: 0.8,
                      child: Image.asset(selectedSkill.assetPath))
                  : const Icon(Icons.star, color: Colors.black),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: SizedBox(
                  width: MediaQuery.of(context).size.width * .55,
                  child: Text(selectedSkill.skillName,
                      style: AppTextStyles.poppins(
                          textStyle: const TextStyle(
                              fontSize: 17, fontWeight: FontWeight.bold))),
                ),
              ),
              IconButton(
                  onPressed: () {
                    Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) => SkillLeaderboardPage(
                            selectedSkill: selectedSkill)));
                  },
                  icon:
                      Image.asset('assets/images/icons/icons-ranking.png'))
            ],
          )),
          automaticallyImplyLeading: false),
      body: SafeArea(
          child: isLoading.value
              ? const Center(child: CircularProgressIndicator())
              : Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 25),
                  child: Center(
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: selectedSkill.subSkills.map((subskill) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 20),
                            child: Container(
                              width: MediaQuery.of(context).size.width * 0.85,
                              height: 150,
                              decoration: decorationWithShadow(),
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  children: [
                                    const SizedBox(height: 20),
                                    Row(
                                      children: [
                                        SizedBox(
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.55,
                                          child: Text(subskill.subSkillName,
                                              style: AppTextStyles.poppins(
                                                  textStyle: const TextStyle(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize: 20))),
                                        ),
                                        _subskillActionButton(
                                            context, subskill, developedSkills.value)
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ))),
    );
  }

  Widget _subskillActionButton(BuildContext context, SubSkillModel subskill,
      Map<dynamic, dynamic> developedSkills) {
    bool hasSubskillEntry =
        developedSkills.containsKey(selectedSkill.skillName) &&
            (developedSkills[selectedSkill.skillName]
                    as Map<dynamic, dynamic>)
                .containsKey(subskill.subSkillName);

    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.2,
      child: ElevatedButton(
          onPressed: () {
            Navigator.of(context).push(MaterialPageRoute(builder: (context) {
              if (hasSubskillEntry) {
                if (subskill.requiredTaskType == TaskType.QUIZ) {
                  return SubmittedQuizResultPage(
                      selectedSkill: selectedSkill,
                      selectedSubskill: subskill);
                } else {
                  return SubmittedSubskillResultPage(
                      thisSkill: selectedSkill,
                      thisSubskill: subskill,
                      submittedSubskill:
                          developedSkills[selectedSkill.skillName]
                              [subskill.subSkillName],
                      remarks: developedSkills[selectedSkill.skillName]
                          [subskill.subSkillName]['remarks']);
                }
              } else {
                return subskill.requiredTaskType == TaskType.QUIZ
                    ? AnswerQuizPage(
                        selectedSkill: selectedSkill,
                        selectedSubskill: subskill)
                    : SelectedSubskillPage(
                        selectedSkill: selectedSkill,
                        selectedSubskill: subskill);
              }
            }));
          },
          style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30))),
          child: Text(hasSubskillEntry ? 'Results' : 'Start',
              style: AppTextStyles.poppins(
                  fontWeight: FontWeight.bold,
                  fontSize: hasSubskillEntry ? 11 : 16))),
    );
  }
}
