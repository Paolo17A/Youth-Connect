import 'package:ywda/features/skills/domain/entities/skills_progress.dart';

SkillsProgress mergeSubskillProgress({
  required SkillsProgress? current,
  required String skillName,
  required String subskillName,
  required SubskillProgress progress,
}) {
  final skills = Map<String, Map<String, SubskillProgress>>.from(
    current?.skills ?? {},
  );
  final subskills = Map<String, SubskillProgress>.from(
    skills[skillName] ?? {},
  );
  subskills[subskillName] = progress;
  skills[skillName] = subskills;
  return SkillsProgress(skills: skills);
}

Map<String, dynamic> skillsProgressToBadgeMap(SkillsProgress progress) {
  return progress.skills.map(
    (skillName, subskills) => MapEntry(
      skillName,
      subskills.map(
        (subskillName, subskill) => MapEntry(
          subskillName,
          {'grade': subskill.grade ?? 0},
        ),
      ),
    ),
  );
}

List<dynamic> readIndexedAnswers(Map<String, dynamic>? answers) {
  if (answers == null || answers.isEmpty) {
    return [];
  }
  return List.generate(
    answers.length,
    (index) => answers['$index'],
  );
}

Map<String, dynamic> indexedAnswersFromList(List<dynamic> answers) {
  return {
    for (var i = 0; i < answers.length; i++) '$i': answers[i],
  };
}
