import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/routing/app_routes.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:ywda/core/utils/image_util.dart';
import 'package:ywda/core/models/skill_development_model.dart';

class SubmittedSubskillResultPage extends HookConsumerWidget {
  const SubmittedSubskillResultPage({
    super.key,
    required this.thisSkill,
    required this.thisSubskill,
    required this.submittedSubskill,
    required this.remarks,
  });

  final SkillDevelopmentModel thisSkill;
  final SubSkillModel thisSubskill;
  final Map<dynamic, dynamic> submittedSubskill;
  final String remarks;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
        appBar: AppBar(
          title:
              Text(thisSubskill.subSkillName, overflow: TextOverflow.ellipsis),
          actions: [
            if (submittedSubskill['status'] == 'DENIED' ||
                (submittedSubskill['status'] == 'GRADED' &&
                    submittedSubskill['grade'] != 3))
              TextButton(
                  onPressed: () {
                    context.push(
                      AppRoutes.subskillDetail(
                        thisSkill.skillName,
                        thisSubskill.subSkillName,
                      ),
                      extra: {
                        'skill': thisSkill,
                        'subskill': thisSubskill,
                      },
                    );
                  },
                  child: Text('RETAKE',
                      style: AppTextStyles.poppins(
                          textStyle: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16))))
          ],
        ),
        body: SingleChildScrollView(
            child: Column(children: [
          Padding(
            padding: const EdgeInsets.all(15),
            child: Center(
              child: Text(
                  'STATUS: ${(submittedSubskill['status']).toString().toUpperCase()}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 30)),
            ),
          ),
          if (submittedSubskill['status'] == 'GRADED')
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Grade:',
                    style: AppTextStyles.poppins(
                        textStyle: const TextStyle(fontSize: 25))),
                if (submittedSubskill['grade'] == 1)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Image.asset(
                        AppImages.iconsBeginner,
                        scale: 10),
                  ),
                if (submittedSubskill['grade'] == 2)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Image.asset(
                        AppImages.iconsNovice,
                        scale: 10),
                  ),
                if (submittedSubskill['grade'] == 3)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Image.asset(AppImages.iconsPro,
                        scale: 10),
                  )
              ],
            ),
          const Gap(30),
          Text(
              thisSubskill.requiredTaskType == TaskType.VIDEO
                  ? submittedSubskill['videoTitle']
                  : submittedSubskill['essayTitle'],
              style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 20)),
          if (thisSubskill.requiredTaskType == TaskType.VIDEO)
            GestureDetector(
                onTap: () => _launchURL(submittedSubskill['videoURL']),
                child: Text(submittedSubskill['videoURL'],
                    style:
                        const TextStyle(decoration: TextDecoration.underline)))
          else if (thisSubskill.requiredTaskType == TaskType.ESSAY)
            Container(
                height: 500,
                width: MediaQuery.of(context).size.width * 0.8,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20)),
                child: Padding(
                  padding: const EdgeInsets.all(11),
                  child: SingleChildScrollView(
                      child: Text(submittedSubskill['essayContent'],
                          style: const TextStyle(fontSize: 15))),
                )),
          if (remarks.isNotEmpty) _remarksWidget(context)
        ])));
  }

  Widget _remarksWidget(BuildContext context) {
    return Column(
      children: [
        const Gap(90),
        Text('Remarks',
            style: AppTextStyles.poppins(
                textStyle: const TextStyle(color: Colors.black, fontSize: 28))),
        Container(
            height: 250,
            width: MediaQuery.of(context).size.width * 0.8,
            decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(20)),
            child: Padding(
              padding: const EdgeInsets.all(11),
              child: SingleChildScrollView(
                  child: Text(remarks, style: const TextStyle(fontSize: 15))),
            ))
      ],
    );
  }

  Future<void> _launchURL(String urlString) async {
    final url = Uri.parse(urlString);
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }
}
