import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/routing/app_routes.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:ywda/features/skills/domain/entities/skills_progress.dart';
import 'package:ywda/features/skills/presentation/skills_progress_helpers.dart';
import 'package:ywda/features/skills/presentation/viewmodels/skills_viewmodel.dart';
import 'package:ywda/core/models/skill_development_model.dart';
import 'package:ywda/core/utils/badge_couter_util.dart';
import 'package:ywda/core/utils/toast_util.dart';

class SkillsDevelopmentPage extends HookConsumerWidget {
  const SkillsDevelopmentPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = useState(true);
    final developedSkills = useState<SkillsProgress>(const SkillsProgress());
    final badgeCount = useState(0);
    final skillsViewModel = ref.read(skillsViewModelProvider);

    Future<void> getUserData() async {
      try {
        final skills = await skillsViewModel.getProgress();
        developedSkills.value = skills ?? const SkillsProgress();
        badgeCount.value =
            countAllBadges(skillsProgressToBadgeMap(developedSkills.value));
        isLoading.value = false;
      } catch (error) {
        showToast('Error getting developed skills: $error');
        context.pop();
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
                      context.push(
                        AppRoutes.skillDetail(
                            allSkillDevelopment[index].skillName),
                        extra: allSkillDevelopment[index],
                      );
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
