import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:ywda/core/utils/instruction_dialogue_util.dart';
import 'package:ywda/features/assessments/presentation/viewmodels/assessment_viewmodel.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_containers_widget.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_styling_widgets.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_textfield_widget.dart';

class TwentyStatementsPage extends HookConsumerWidget {
  const TwentyStatementsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = useState(false);
    final statements =
        useState<List<String>>(List.generate(20, (index) => ''));
    final statementController = useTextEditingController();
    final assessmentViewModel = ref.read(assessmentViewModelProvider);

    Future<void> getTwentyStatements() async {
      final scaffoldMessenger = ScaffoldMessenger.of(context);
      try {
        final psych = await assessmentViewModel.getPsychometric();
        final twentyStatements =
            psych['twentyStatements'] as Map<String, dynamic>;
        final toleranceTestList = twentyStatements['entries'] as List<dynamic>;
        if (toleranceTestList.isNotEmpty) {
          statements.value = List.from(toleranceTestList);
        }
        isLoading.value = false;
      } catch (error) {
        scaffoldMessenger.showSnackBar(
            SnackBar(content: Text('Error getting twenty Statements: $error')));
      }
    }

    Future<void> saveTwentyStatements() async {
      final scaffoldMessenger = ScaffoldMessenger.of(context);
      try {
        isLoading.value = true;
        final psych = await assessmentViewModel.getPsychometric();
        final twentyStatements =
            Map<String, dynamic>.from(psych['twentyStatements'] as Map);
        final rating = twentyStatements['rating'] as String? ?? '';
        twentyStatements['entries'] = statements.value;
        twentyStatements['rating'] = rating;
        await assessmentViewModel.updatePsychometricFields({
          'twentyStatements': twentyStatements,
        });
        await getTwentyStatements();
      } catch (error) {
        scaffoldMessenger.showSnackBar(
            SnackBar(content: Text('Error saving twenty statements: $error')));
      }
    }

    void displayAddStatementDialog(int index) {
      statementController.text = statements.value[index];
      showDialog(
          context: context,
          builder: (dialogContext) => StatefulBuilder(
                builder: (context, setDialogState) => GestureDetector(
                  onTap: () => FocusScope.of(context).unfocus(),
                  child: AlertDialog(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20)),
                    content: SizedBox(
                      width: MediaQuery.of(context).size.width * 0.75,
                      height: MediaQuery.of(context).size.height * 0.5,
                      child: Column(
                        children: [
                          Text('Add a Statement',
                              style: AppTextStyles.inter(
                                  textStyle: const TextStyle(fontSize: 20))),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 20),
                            child: customTextField('Statement',
                                statementController, TextInputType.multiline),
                          ),
                          const Gap(30),
                          ElevatedButton(
                              onPressed: () {
                                final updated =
                                    List<String>.from(statements.value);
                                updated[index] = statementController.text;
                                statements.value = updated;
                                Navigator.of(dialogContext).pop();
                                saveTwentyStatements();
                              },
                              child: Text('Save Statement',
                                  style: AppTextStyles.inter(
                                      fontSize: 25,
                                      fontWeight: FontWeight.bold)))
                        ],
                      ),
                    ),
                  ),
                ),
              ));
    }

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        getTwentyStatements();
      });
      return null;
    }, const []);

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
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
                          image:
                              AssetImage('assets/images/icons/si_bg.jpg'),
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
                            Text('Twenty Statements',
                                style: AppTextStyles.satisfy(
                                    textStyle: const TextStyle(
                                        fontSize: 30,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black))),
                            IconButton(
                                onPressed: () {
                                  selfAssessmentInstructionDialogue(
                                      context,
                                      'Complete the Twenty-Statement Survey below.',
                                      'Long press an entry to write down the first statements that came to your mind upon hearing the phrase "I am."');
                                },
                                icon: const Icon(Icons.help_outline_rounded))
                          ],
                        ),
                        Container(
                          width: MediaQuery.of(context).size.width * 0.85,
                          decoration: BoxDecoration(
                              border:
                                  Border.all(color: Colors.black, width: 0.2),
                              borderRadius: BorderRadius.circular(25),
                              color:
                                  const Color.fromARGB(255, 219, 219, 219)),
                          child: allPadding8Pix(ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: 20,
                              itemBuilder: (context, index) {
                                return GestureDetector(
                                  onLongPress: () =>
                                      displayAddStatementDialog(index),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 10),
                                    child: Wrap(
                                      children: [
                                        Text('I am ',
                                            style: AppTextStyles.inter()),
                                        if (statements.value[index].isNotEmpty)
                                          Text(statements.value[index],
                                              style: const TextStyle(
                                                  decoration: TextDecoration
                                                      .underline))
                                        else
                                          const Text(
                                              '__________________________________________')
                                      ],
                                    ),
                                  ),
                                );
                              })),
                        ),
                        const Gap(30)
                      ],
                    ),
                  ),
                ))),
      ),
    );
  }
}
