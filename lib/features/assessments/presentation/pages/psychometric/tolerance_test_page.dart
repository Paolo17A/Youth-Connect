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

class ToleranceTestPage extends HookConsumerWidget {
  const ToleranceTestPage({super.key});

  static const toleranceTests = [
    'Learning that your friend is keeping a homosexual affair.',
    'Having a neighbor who is an alcoholic or addict.',
    'Seeing a woman in church with a low neckline. Backless blouse and Berry short skirt.',
    'Lovers kissing in public.',
    'Your boss shouting at you and calling you an idiot.',
    'Learning that a priest or nun is involved in a lab affair.',
    'Your girlfriend/boyfriend confessing to you that he had a child with a girl/ boy before you or your girlfriend/boyfriend confessing that she/his had premarital sex with another woman/man.',
    'You came to know your brother has an illegitimate child from a woman other than your mother.',
    'You have encountered a customer who is too demanding and complaints of pretty matters.',
    'You have a subordinate who cannot understand nor follow instructions.',
    'You encounter in a party an acquaintance who brags too much and tries to call attention to himself.',
    'A colleague, friends, sports, or co-workers openly argues with you and disagrees with your ideas during one of your meetings or discussions.'
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = useState(true);
    final tolerances = useState<List<String>>(
        List.generate(toleranceTests.length, (index) => ''));
    final assessmentViewModel = ref.read(assessmentViewModelProvider);

    int getToleranceLevel() {
      int totalTolerance = 0;
      for (var tolerance in tolerances.value) {
        if (tolerance == 'HA') {
          totalTolerance += 3;
        } else if (tolerance == 'SA') {
          totalTolerance += 2;
        } else {
          totalTolerance++;
        }
      }
      return totalTolerance;
    }

    Future<void> getToleranceScore() async {
      final scaffoldMessenger = ScaffoldMessenger.of(context);
      try {
        final psych = await assessmentViewModel.getPsychometric();
        final toleranceTest = psych['toleranceTest'] as Map<String, dynamic>;
        final toleranceTestList = toleranceTest['entries'] as List<dynamic>;
        if (toleranceTestList.isNotEmpty) {
          tolerances.value = List.from(toleranceTestList);
        }
        isLoading.value = false;
      } catch (error) {
        scaffoldMessenger.showSnackBar(
            SnackBar(content: Text('Error getting tolerance score: $error')));
      }
    }

    Future<void> saveToleranceTest() async {
      final scaffoldMessenger = ScaffoldMessenger.of(context);
      try {
        isLoading.value = true;
        final psych = await assessmentViewModel.getPsychometric();
        final toleranceTest =
            Map<String, dynamic>.from(psych['toleranceTest'] as Map);
        final rating = toleranceTest['rating'] as String? ?? '';
        toleranceTest['entries'] = tolerances.value;
        toleranceTest['rating'] = rating;
        await assessmentViewModel.updatePsychometricFields({
          'toleranceTest': toleranceTest,
        });
        isLoading.value = false;

        int toleranceScore = getToleranceLevel();
        String toleranceLevel = toleranceScore < 18
            ? 'High'
            : toleranceScore >= 18 && toleranceScore < 27
                ? 'Moderate'
                : 'Low';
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
                            'Your score is $toleranceScore. you have a $toleranceLevel tolerance.',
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
        scaffoldMessenger.showSnackBar(
            SnackBar(content: Text('Error saving tolerance test: $error')));
        isLoading.value = false;
      }
    }

    void displayToleranceSelectionDialog(int index) {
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
                      Text(toleranceTests[index],
                          style: AppTextStyles.inter(
                              textStyle: const TextStyle(fontSize: 20))),
                      Column(
                        children: [
                          toleranceButton(dialogContext,
                              label: 'HA (Highly Affected)', onPress: () {
                            final updated = List<String>.from(tolerances.value);
                            updated[index] = 'HA';
                            tolerances.value = updated;
                            Navigator.of(dialogContext).pop();
                          }),
                          toleranceButton(dialogContext,
                              label: 'SA (Slightly Affected)', onPress: () {
                            final updated = List<String>.from(tolerances.value);
                            updated[index] = 'SA';
                            tolerances.value = updated;
                            Navigator.of(dialogContext).pop();
                          }),
                          toleranceButton(dialogContext,
                              label: 'NA (Not Affected)', onPress: () {
                            final updated = List<String>.from(tolerances.value);
                            updated[index] = 'NA';
                            tolerances.value = updated;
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
        getToleranceScore();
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
                    Text('Tolerance Test',
                        style: AppTextStyles.satisfy(
                            textStyle: const TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                                color: Colors.black))),
                    IconButton(
                        onPressed: () {
                          selfAssessmentInstructionDialogue(
                              context,
                              'Assume that you are faced which the following situations. How are you inclined to react? (write your most probable reaction given your mood and temper, not one which you think should be an ideal reaction)',
                              'HA - Highly Affected which is means you are most inclined to be irritated, scandalized or to keep a grudge or to lose your temper\n\nSA - Slightly affected may be hurt or slightly irritated but not a point of being scandalized or keeping grudges or losing temper\n\nNA - Not Affected at all or you don\'t give a damn. \n\n Long press a statement to answer it.');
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
                      itemCount: toleranceTests.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onLongPress: () =>
                              displayToleranceSelectionDialog(index),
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
                                        if (tolerances.value[index].isNotEmpty)
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 2),
                                            child: Text(tolerances.value[index],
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
                                    child: Text(toleranceTests[index],
                                        style: AppTextStyles.inter()))
                              ],
                            ),
                          ),
                        );
                      })),
                ),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 29, vertical: 19),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      SizedBox(
                        width: 110,
                        child: ElevatedButton(
                            onPressed: () {
                              if (tolerances.value.contains('')) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                        content: Text(
                                            'Please answer all tolerance tests.')));
                                return;
                              }
                              saveToleranceTest();
                            },
                            style: ElevatedButton.styleFrom(
                                backgroundColor:
                                    const Color.fromARGB(255, 175, 210, 244),
                                foregroundColor: Colors.black,
                                disabledBackgroundColor:
                                    const Color.fromARGB(255, 153, 165, 177),
                                disabledForegroundColor:
                                    const Color.fromARGB(255, 132, 126, 126),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(40))),
                            child: Text('RESULT',
                                style: AppTextStyles.poppins(
                                    textStyle: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18)))),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      )),
    );
  }
}
