import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:ywda/core/utils/instruction_dialogue_util.dart';
import 'package:ywda/features/assessments/presentation/viewmodels/assessment_viewmodel.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_buttons_widgets.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_containers_widget.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_styling_widgets.dart';

class SlaveOfSocialsPage extends HookConsumerWidget {
  const SlaveOfSocialsPage({super.key});

  static const slaveOfSocialsTests = [
    'Do you get so upset and angry when rumors about you spread around?',
    'Do you feel very disappointed when your boss or spouse does not notice you or the good thing you have done?',
    'Do you apologize often even when not at fault?',
    'Do you tend to play “martyr” sacrificing yourself or your happiness in an effort to win other\'s love and approval?',
    'Do you feel threatened or deeply hurt or affected when someone disagrees with you?',
    'Do you fret or get irritated easily when confronted or given negative feedback?',
    'Are you hesitant to say “no” to the demands of others for fear of hurting them?',
    'Are you extremely bothered when you hear demeaning or discouraging statement like \“It won\'t work. There is no more hope for you\".',
    'Are you afraid to express disagreement when not convinced of what others have to say?',
    'Do you always dress and act in a way that is pleasing to others more than what is pleasing to you? ',
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = useState(true);
    final slaves = useState<List<int?>>(
        List.generate(slaveOfSocialsTests.length, (index) => null));
    final assessmentViewModel = ref.read(assessmentViewModelProvider);

    int getSlaveOfSocialsLevel() {
      int totalSoS = 0;
      for (var tolerance in slaves.value) {
        totalSoS += tolerance!;
      }
      return totalSoS;
    }

    Future<void> getSlaveOfSocialsScore() async {
      final scaffoldMessenger = ScaffoldMessenger.of(context);
      try {
        final psych = await assessmentViewModel.getPsychometric();
        final slaveOfSocials = psych['slaveOfSocials'] as Map<String, dynamic>;
        final slaveOfSocialsList = slaveOfSocials['entries'] as List<dynamic>;
        if (slaveOfSocialsList.isNotEmpty) {
          slaves.value = List.from(slaveOfSocialsList);
        }
        isLoading.value = false;
      } catch (error) {
        scaffoldMessenger.showSnackBar(SnackBar(
            content: Text('Error getting slave of socials score: $error')));
      }
    }

    Future<void> saveSlaveOfSSocialsTest() async {
      final scaffoldMessenger = ScaffoldMessenger.of(context);
      try {
        isLoading.value = true;
        final psych = await assessmentViewModel.getPsychometric();
        final slaveOfSocials =
            Map<String, dynamic>.from(psych['slaveOfSocials'] as Map);
        final rating = slaveOfSocials['rating'] as String? ?? '';
        slaveOfSocials['entries'] = slaves.value;
        slaveOfSocials['rating'] = rating;
        await assessmentViewModel.updatePsychometricFields({
          'slaveOfSocials': slaveOfSocials,
        });
        isLoading.value = false;

        int soSScore = getSlaveOfSocialsLevel();

        String soSLevel = 'Not at all affected';
        if (soSScore >= 17 && soSScore <= 20) {
          soSLevel = 'Very Strong';
        } else if (soSScore >= 13 && soSScore <= 16) {
          soSLevel = 'Strong';
        } else if (soSScore >= 8 && soSScore <= 12) {
          soSLevel = 'Moderate';
        }
        showDialog(
            context: context,
            builder: (dialogContext) => AlertDialog(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
                content: SizedBox(
                  width: MediaQuery.of(context).size.width * 0.75,
                  height: MediaQuery.of(context).size.height * 0.5,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          Text(
                            'Your score is $soSScore. $soSLevel.',
                            style: AppTextStyles.inter(
                                fontWeight: FontWeight.bold, fontSize: 25),
                          ),
                          const Gap(40),
                          Text(
                            'The higher your score, the lower your level of tolerance.',
                            style: AppTextStyles.inter(fontSize: 20),
                          ),
                        ],
                      ),
                      ElevatedButton(
                          onPressed: () => Navigator.of(dialogContext).pop(),
                          child: Text('CLOSE',
                              style: AppTextStyles.poppins(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20)))
                    ],
                  ),
                )));
      } catch (error) {
        scaffoldMessenger.showSnackBar(SnackBar(
            content: Text('Error saving slave of socials test: $error')));
        isLoading.value = false;
      }
    }

    void displaySlaveOfSocialsSelectionDialog(int index) {
      showDialog(
          context: context,
          builder: (dialogContext) => AlertDialog(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
                content: SizedBox(
                  width: MediaQuery.of(context).size.width * 0.75,
                  height: MediaQuery.of(context).size.height * 0.5,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(slaveOfSocialsTests[index],
                          style: AppTextStyles.inter(
                              textStyle: const TextStyle(fontSize: 20))),
                      Column(
                        children: [
                          toleranceButton(dialogContext,
                              label: '2 (Always True)', onPress: () {
                            final updated = List<int?>.from(slaves.value);
                            updated[index] = 2;
                            slaves.value = updated;
                            Navigator.of(dialogContext).pop();
                          }),
                          toleranceButton(dialogContext,
                              label: '1 (Sometimes True)', onPress: () {
                            final updated = List<int?>.from(slaves.value);
                            updated[index] = 1;
                            slaves.value = updated;
                            Navigator.of(dialogContext).pop();
                          }),
                          toleranceButton(dialogContext,
                              label: '0 (Never True)', onPress: () {
                            final updated = List<int?>.from(slaves.value);
                            updated[index] = 0;
                            slaves.value = updated;
                            Navigator.of(dialogContext).pop();
                          }),
                        ],
                      )
                    ],
                  ),
                ),
              ));
    }

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        getSlaveOfSocialsScore();
      });
      return null;
    }, const []);

    return Scaffold(
      body: SafeArea(
          child: stackedLoadingContainer(
        context,
        isLoading.value,
        Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              image: const DecorationImage(
                  image: AssetImage('assets/images/icons/si_bg.jpg'),
                  fit: BoxFit.cover)),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.arrow_back)),
                    Text('Are you a slave \n of Social Approval?',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.satisfy(
                            textStyle: const TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                                color: Colors.black))),
                    IconButton(
                        onPressed: () {
                          selfAssessmentInstructionDialogue(
                              context,
                              'Long press a statement to answer the following as truthfully as possible.',
                              'Score 2 if the Statement is always true, \n\n1 if the statement is sometimes true, \n\n and 0 if the statement never true.');
                        },
                        icon: const Icon(Icons.help_outline_rounded))
                  ],
                ),
                Container(
                  width: MediaQuery.of(context).size.width * 0.85,
                  decoration: BoxDecoration(
                      border: Border.all(color: Colors.black, width: 0.2),
                      borderRadius: BorderRadius.circular(25),
                      color: const Color.fromARGB(255, 219, 219, 219)),
                  child: allPadding8Pix(ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: slaveOfSocialsTests.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onLongPress: () =>
                              displaySlaveOfSocialsSelectionDialog(index),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: Row(
                              children: [
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 6),
                                  child: SizedBox(
                                    width:
                                        MediaQuery.of(context).size.width * 0.1,
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        if (slaves.value[index] != null)
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 2),
                                            child: Text(
                                                slaves.value[index].toString(),
                                                style: AppTextStyles.inter()),
                                          ),
                                        const Divider(
                                            thickness: 2,
                                            color: Colors.black,
                                            height: 10)
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(
                                    width: MediaQuery.of(context).size.width *
                                        0.65,
                                    child: Text(slaveOfSocialsTests[index],
                                        style: AppTextStyles.inter()))
                              ],
                            ),
                          ),
                        );
                      })),
                ),
                submitSelfAssessmentEntry(
                    label: 'RESULT',
                    onPress: () {
                      if (slaves.value.contains(null)) {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                            content: Text(
                                'Please answer all slave of social approval tests.')));
                        return;
                      }
                      saveSlaveOfSSocialsTest();
                    })
              ],
            ),
          ),
        ),
      )),
    );
  }
}
