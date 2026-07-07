import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:ywda/core/models/skill_development_model.dart';
import 'package:ywda/core/utils/badge_couter_util.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_styling_widgets.dart';
import 'package:ywda/features/skills/presentation/viewmodels/skills_viewmodel.dart';

class SkillLeaderboardPage extends HookConsumerWidget {
  final SkillDevelopmentModel selectedSkill;
  const SkillLeaderboardPage({super.key, required this.selectedSkill});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = useState(true);
    final isInitialized = useRef(false);
    final eligibleUsers = useState<List<Map<String, dynamic>>>([]);
    final skillsViewModel = ref.read(skillsViewModelProvider);

    useEffect(() {
      Future<void> getEligibleUsers() async {
        if (isInitialized.value) {
          return;
        }
        final scaffoldMessenger = ScaffoldMessenger.of(context);
        try {
          final users = await skillsViewModel.getClientUsersWithSkills();
          eligibleUsers.value = users.where((userData) {
            return userData.containsKey('skillsDeveloped') &&
                (userData['skillsDeveloped'] as Map<dynamic, dynamic>)
                    .isNotEmpty &&
                (userData['skillsDeveloped'] as Map<dynamic, dynamic>)
                    .containsKey(selectedSkill.skillName) &&
                countSkillBadges(
                        userData['skillsDeveloped'][selectedSkill.skillName]) !=
                    0;
          }).toList();
          isLoading.value = false;
          isInitialized.value = true;
        } catch (error) {
          scaffoldMessenger.showSnackBar(
              SnackBar(content: Text('Error getting eligible users: $error')));
        }
      }

      WidgetsBinding.instance.addPostFrameCallback((_) {
        getEligibleUsers();
      });
      return null;
    }, const []);

    return Scaffold(
      body: SafeArea(
          child: isLoading.value
              ? const Center(child: CircularProgressIndicator())
              : Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    children: [
                      Image.asset('assets/images/icons/icons-ranking.png'),
                      Container(
                        height: 75,
                        decoration: decorationWithShadow(),
                        child: Center(
                            child: Text(selectedSkill.skillName,
                                textAlign: TextAlign.center,
                                style: AppTextStyles.poppins(
                                    textStyle: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 26)))),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        child: SingleChildScrollView(
                            child: SizedBox(
                          height: MediaQuery.of(context).size.height * 0.70,
                          child: eligibleUsers.value.isNotEmpty
                              ? Column(
                                  children: [
                                    Row(
                                      children: [
                                        SizedBox(
                                            width: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.2,
                                            child: Text('RANKING',
                                                textAlign: TextAlign.center,
                                                style: AppTextStyles.notoSans(
                                                    textStyle: const TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: 15)))),
                                        SizedBox(
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.45,
                                          child: Text('NAME',
                                              textAlign: TextAlign.center,
                                              style: AppTextStyles.notoSans(
                                                  textStyle: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize: 15))),
                                        ),
                                        SizedBox(
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.25,
                                          child: Text('MEDALS',
                                              textAlign: TextAlign.center,
                                              style: AppTextStyles.notoSans(
                                                  textStyle: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize: 15))),
                                        )
                                      ],
                                    ),
                                    ListView.builder(
                                        shrinkWrap: true,
                                        itemCount: eligibleUsers.value.length,
                                        itemBuilder: (context, index) {
                                          final userData =
                                              eligibleUsers.value[index];
                                          return Container(
                                            width: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.9,
                                            height: 70,
                                            decoration: const BoxDecoration(
                                              color: Color.fromARGB(
                                                  255, 115, 146, 175),
                                            ),
                                            child: Row(
                                              children: [
                                                SizedBox(
                                                    width:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .width *
                                                            0.2,
                                                    child: Text('${index + 1}',
                                                        textAlign:
                                                            TextAlign.center,
                                                        style: AppTextStyles.poly(
                                                            textStyle: const TextStyle(
                                                                color: Colors
                                                                    .white,
                                                                fontSize:
                                                                    30)))),
                                                SizedBox(
                                                    width:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .width *
                                                            0.45,
                                                    child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceEvenly,
                                                        children: [
                                                          const CircleAvatar(
                                                            backgroundColor:
                                                                Colors.white,
                                                            radius: 27,
                                                            child: Icon(
                                                                Icons.person),
                                                          ),
                                                          Text(
                                                            userData[
                                                                'fullName'],
                                                            style: AppTextStyles.notoSans(
                                                                textStyle: const TextStyle(
                                                                    color: Colors
                                                                        .white,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold)),
                                                          )
                                                        ])),
                                                SizedBox(
                                                  width: MediaQuery.of(context)
                                                          .size
                                                          .width *
                                                      0.25,
                                                  child: Text(
                                                      countSkillBadges(userData[
                                                                  'skillsDeveloped']
                                                              [selectedSkill
                                                                  .skillName])
                                                          .toString(),
                                                      textAlign:
                                                          TextAlign.center,
                                                      style: AppTextStyles.poly(
                                                          textStyle: const TextStyle(
                                                              color:
                                                                  Colors.white,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              fontSize: 26))),
                                                )
                                              ],
                                            ),
                                          );
                                        }),
                                  ],
                                )
                              : Center(
                                  child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20),
                                  child: Text(
                                    'NO ELIGIBLE USERS AVAILABLE',
                                    textAlign: TextAlign.center,
                                    style: AppTextStyles.poppins(
                                        textStyle: const TextStyle(
                                            fontSize: 36,
                                            fontWeight: FontWeight.bold)),
                                  ),
                                )),
                        )),
                      )
                    ],
                  ),
                )),
    );
  }
}
