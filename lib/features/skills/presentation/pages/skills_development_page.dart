import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:ywda/features/skills/presentation/viewmodels/skills_viewmodel.dart';
import 'package:ywda/core/models/skill_development_model.dart';
import 'package:ywda/features/skills/presentation/pages/selected_skill_page.dart';
import 'package:ywda/core/utils/badge_couter_util.dart';

class SkillsDevelopmentPage extends HookConsumerWidget {
  const SkillsDevelopmentPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = useState(true);
    final developedSkills = useState<Map<dynamic, dynamic>>({});
    final badgeCount = useState(0);
    final skillsViewModel = ref.read(skillsViewModelProvider);

    Future<void> getUserData() async {
      try {
        final skills = await skillsViewModel.getProgress();
        developedSkills.value = Map<dynamic, dynamic>.from(skills ?? {});
        badgeCount.value = countAllBadges(developedSkills.value);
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
              child: Text('Skill Development Journey',
                  style: AppTextStyles.poppins(
                      textStyle: const TextStyle(fontWeight: FontWeight.bold))),
            ),
            automaticallyImplyLeading: false),
        body: isLoading.value
            ? const Center(child: CircularProgressIndicator())
            : Padding(
                padding: const EdgeInsets.all(11),
                child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: allSkillDevelopment.length,
                    itemBuilder: (context, index) {
                      return _skillToDevelopButton(context, index, badgeCount.value);
                    })));
  }

  Widget _skillToDevelopButton(
      BuildContext context, int index, int badgeCount) {
    return Padding(
        padding: const EdgeInsets.all(5),
        child: SizedBox(
          height: 100,
          width: MediaQuery.of(context).size.width * 0.9,
          child: ElevatedButton(
              onPressed: badgeCount >= allSkillDevelopment[index].badgeQuota
                  ? () {
                      Navigator.of(context).push(MaterialPageRoute(
                          builder: (context) => SelectedSkillPage(
                              selectedSkill: allSkillDevelopment[index])));
                    }
                  : null,
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  disabledBackgroundColor: Colors.white.withValues(alpha: 0.5)),
              child: Opacity(
                opacity: badgeCount >= allSkillDevelopment[index].badgeQuota
                    ? 1
                    : 0.25,
                child: Row(children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.09,
                    child: allSkillDevelopment[index].assetPath.isNotEmpty
                        ? Image.asset(
                            allSkillDevelopment[index].assetPath,
                            scale: .25,
                          )
                        : const Icon(Icons.star, color: Colors.black),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width * 0.6,
                      child: Text(allSkillDevelopment[index].skillName,
                          style: AppTextStyles.poppins(
                              textStyle: const TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 17))),
                    ),
                  )
                ]),
              )),
        ));
  }
}
