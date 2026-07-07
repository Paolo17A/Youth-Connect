import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:ywda/features/assessments/presentation/viewmodels/assessment_viewmodel.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_buttons_widgets.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_containers_widget.dart';

class EditGenderPage extends HookConsumerWidget {
  const EditGenderPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = useState(true);
    final isInitialized = useRef(false);
    final genderIdentityF = useState<num>(0);
    final genderIdentityM = useState<num>(0);
    final genderExpressionF = useState<num>(0);
    final genderExpressionM = useState<num>(0);
    final biologicalSexF = useState<num>(0);
    final biologicalSexM = useState<num>(0);
    final sexAttractF = useState<num>(0);
    final sexAttractM = useState<num>(0);
    final romanceAttractF = useState<num>(0);
    final romanceAttractM = useState<num>(0);
    final assessmentViewModel = ref.read(assessmentViewModelProvider);

    String genderIdentityCalculator() {
      if (genderIdentityM.value == 0 && genderIdentityF.value == 0) {
        return 'NON GENDER';
      }
      num difference = (genderIdentityM.value - genderIdentityF.value).abs();
      if (difference < 0.1) {
        return 'TWO-SPIRIT';
      }
      if (genderIdentityF.value > genderIdentityM.value && difference > 0.1) {
        return 'WOMAN';
      }
      if (genderIdentityM.value > genderIdentityF.value && difference > 0.1) {
        return 'MAN';
      }
      return 'GENDERQUEER';
    }

    String genderExpressionCalculator() {
      if (genderExpressionM.value == 0 && genderExpressionF.value == 0) {
        return 'AGENDER';
      }
      num difference =
          (genderExpressionM.value - genderExpressionF.value).abs();
      if ((genderExpressionM.value == 0 && genderExpressionF.value <= 0.2) ||
          (genderExpressionF.value == 0 && genderExpressionM.value <= 0.2)) {
        return 'GENDER NEUTRAL';
      }
      if (genderExpressionF.value > genderExpressionM.value && difference > 0.1) {
        return 'FEMME';
      }
      if (genderExpressionM.value > genderExpressionF.value && difference > 0.1) {
        return 'BUTCH';
      }
      return 'ANDROGYNOUS';
    }

    String biologicalSexCalculator() {
      if (biologicalSexM.value == 0 && biologicalSexF.value == 0) {
        return 'ASEX';
      }
      num difference = (biologicalSexM.value - biologicalSexF.value).abs();
      if ((biologicalSexM.value == 0 && biologicalSexF.value <= 0.2)) {
        return 'INTERSEX';
      }
      if (biologicalSexF.value > biologicalSexM.value && difference > 0.1) {
        return 'FEMALE';
      }
      if (biologicalSexM.value > biologicalSexF.value && difference > 0.1) {
        return 'MALE';
      }
      return 'MtF FEMALE';
    }

    String sexAttractionCalculator() {
      if (sexAttractM.value == 0 && sexAttractF.value == 0) {
        return 'NOBODY';
      }
      if (sexAttractF.value == 1 && sexAttractM.value == 1) {
        return 'PANSEXUAL';
      }
      if ((sexAttractM.value == 0 && sexAttractF.value > 0) ||
          (sexAttractF.value == 0 && sexAttractM.value > 0)) {
        return 'STRAIGHT';
      }
      return 'BISEXUAL';
    }

    String romanceAttractionCalculator() {
      if (romanceAttractM.value == 0 && romanceAttractF.value == 0) {
        return 'NOBODY';
      }
      if (romanceAttractF.value == 1 && romanceAttractM.value == 1) {
        return 'PANSEXUAL';
      }
      if ((romanceAttractM.value == 0 && romanceAttractF.value > 0) ||
          (romanceAttractF.value == 0 && romanceAttractM.value > 0)) {
        return 'STRAIGHT';
      }
      return 'BISEXUAL';
    }

    String resultExplanation(String result) {
      if (result == 'TWO-SPIRIT') {
        return 'A cultural term used by indigenous North Americans, describing someone who has both female and male spirit. You may see this referred to in the acronym LGBTQIA2SP. The 2SP stands for \'two spirit\'.';
      }
      if (result == 'GENDERQUEER') {
        return 'Someone who identifies outside the gender binary.';
      }
      if (result == 'BUTCH') {
        return 'A term used to describe someone who exhibits stereotypically masculine appearance or behaviour. In particular, a female identified person with a more masculine appearance and presentation.';
      }
      if (result == 'FEMME') {
        return 'A term used to describe a feminine identified gender expression.';
      }
      if (result == 'ANDROGYNOUS') {
        return 'Not identifying as being either male or female, but as a mixture of the two.';
      }
      if (result == 'GENDER NEUTRAL') {
        return 'Someone who doesn\'t identify with any gender identity.';
      }
      if (result == 'INTERSEX') {
        return 'Someone who biology doesn\'t completely match the typical medical definitions of male or female. Intersex people may or may not identify as trans. Doctors estimate around 1 in 100 babies are, to some degree, intersex.';
      }
      if (result == 'MtF FEMALE') {
        return 'A trans woman - someone who has transitioned from "male to female"';
      }
      if (result == 'ASEX') {
        return 'Someone who doesn\'t experience sexual attraction.';
      }
      if (result == 'MALE') {
        return 'Someone sexually attracted to women';
      }
      if (result == 'FEMALE') {
        return 'Someone sexually attracted to men';
      }
      if (result == 'STRAIGHT') {
        return 'When someone is sexually attracted to people of a different gender. See heterosexual.';
      }
      if (result == 'BISEXUAL') {
        return 'Sexual attraction to people of two or more genders.';
      }
      if (result == 'PANSEXUAL') {
        return 'Someone who is sexually or romantically attracted to people of all gender identities.';
      }
      if (result == 'AGENDER') {
        return 'Someone who doesn\'t identify with any gender.';
      }
      return 'N/A';
    }

    void displayExplanationDialog(String name, String explanation) {
      showDialog(
          context: context,
          builder: (dialogContext) => AlertDialog(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              content: SizedBox(
                width: MediaQuery.of(context).size.width * 0.95,
                height: 300,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(name,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.inter(
                            fontWeight: FontWeight.bold, fontSize: 25)),
                    Text(explanation,
                        style: AppTextStyles.inter(fontSize: 20))
                  ],
                ),
              )));
    }

    Future<void> getGenderIdentity() async {
      if (isInitialized.value) {
        return;
      }
      final scaffoldMessenger = ScaffoldMessenger.of(context);

      try {
        final genderDevelopment =
            await assessmentViewModel.getGenderDevelopment();
        genderIdentityF.value = genderDevelopment['genderIdentity']['F'];
        genderIdentityM.value = genderDevelopment['genderIdentity']['M'];
        genderExpressionF.value = genderDevelopment['genderExpression']['F'];
        genderExpressionM.value = genderDevelopment['genderExpression']['M'];
        biologicalSexF.value = genderDevelopment['biologicalSex']['F'];
        biologicalSexM.value = genderDevelopment['biologicalSex']['M'];
        sexAttractF.value = genderDevelopment['sexAttract']['F'];
        sexAttractM.value = genderDevelopment['sexAttract']['M'];
        romanceAttractF.value = genderDevelopment['romanceAttract']['F'];
        romanceAttractM.value = genderDevelopment['romanceAttract']['M'];
        isLoading.value = false;
        isInitialized.value = true;
      } catch (error) {
        scaffoldMessenger.showSnackBar(
            SnackBar(content: Text('Error getting gender Identity: $error')));
        isLoading.value = false;
      }
    }

    Future<void> saveGenderDevelopment() async {
      final scaffoldMessenger = ScaffoldMessenger.of(context);
      final navigator = Navigator.of(context);
      try {
        isLoading.value = true;
        await assessmentViewModel.setGenderDevelopment({
          'genderIdentity': {
            'M': genderIdentityM.value,
            'F': genderIdentityF.value
          },
          'genderExpression': {
            'M': genderExpressionM.value,
            'F': genderExpressionF.value
          },
          'biologicalSex': {
            'M': biologicalSexM.value,
            'F': biologicalSexF.value
          },
          'sexAttract': {'M': sexAttractM.value, 'F': sexAttractF.value},
          'romanceAttract': {
            'M': romanceAttractM.value,
            'F': romanceAttractF.value
          },
        });

        scaffoldMessenger.showSnackBar(const SnackBar(
          content: Text('Successfully updated gender development'),
          duration: Duration(seconds: 2),
        ));
        navigator.pop();
      } catch (error) {
        scaffoldMessenger.showSnackBar(
            SnackBar(content: Text('Error saving gender development: $error')));
        isLoading.value = false;
      }
    }

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        getGenderIdentity();
      });
      return null;
    }, const []);

    Widget genderInteractables({
      required String label,
      String explanation = '',
      required Color color,
      required Slider femaleSlider,
      required String femaleLabel,
      required Slider maleSlider,
      required String maleLabel,
      required String calculatedResult,
      double fontSize = 23,
    }) {
      return Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(label,
                    style: AppTextStyles.inika(
                        textStyle: TextStyle(
                            fontSize: fontSize,
                            fontWeight: FontWeight.bold,
                            color: color))),
              ),
              if (explanation.isNotEmpty)
                Transform.scale(
                    scale: 1.3,
                    child: IconButton(
                        onPressed: () =>
                            displayExplanationDialog(label, explanation),
                        icon: const Icon(Icons.help_outline)))
            ],
          ),
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Transform.scale(
                    scale: 2, child: Icon(Icons.block, color: color)),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      femaleSlider,
                      Text(femaleLabel,
                          style: AppTextStyles.inter(
                              textStyle: const TextStyle(fontSize: 12)))
                    ],
                  ),
                  Row(
                    children: [
                      maleSlider,
                      Text(maleLabel,
                          style: AppTextStyles.inter(
                              textStyle: const TextStyle(fontSize: 12)))
                    ],
                  ),
                ],
              )
            ],
          ),
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  children: [
                    ElevatedButton(
                        onPressed: () => displayExplanationDialog(
                            calculatedResult,
                            resultExplanation(calculatedResult)),
                        style: ElevatedButton.styleFrom(backgroundColor: color),
                        child: Text(calculatedResult)),
                  ],
                ),
              )
            ],
          )
        ],
      );
    }

    Widget dashedContainer(Widget child, {required Color color}) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
        child: DottedBorder(
          color: color,
          strokeWidth: 5,
          dashPattern: const [10, 8],
          borderType: BorderType.RRect,
          radius: const Radius.circular(20),
          padding: const EdgeInsets.all(10),
          child: SizedBox(height: 200, child: child),
        ),
      );
    }

    Widget stackedImageAsset(String assetPath,
        {double scale = 5, double top = -5, double left = 10}) {
      return Positioned(
          top: top,
          left: left,
          child: Image.asset(
            assetPath,
            scale: scale,
          ));
    }

    Widget genderIdentityContainer() {
      Color thisColor = const Color.fromARGB(255, 21, 129, 143);
      return Stack(
        children: [
          dashedContainer(
              genderInteractables(
                  label: 'Gender Identity',
                  explanation:
                      'How you, in your head, define your gender, based on how much you align (or don\'t align) with what you understand to be the options for gender.',
                  color: thisColor,
                  femaleSlider: Slider(
                      value: genderIdentityF.value.toDouble(),
                      thumbColor: Colors.white,
                      activeColor: thisColor,
                      inactiveColor: thisColor.withValues(alpha: 0.3),
                      onChanged: (newVal) {
                        genderIdentityF.value = newVal;
                      }),
                  femaleLabel: 'Woman-ness',
                  maleSlider: Slider(
                      value: genderIdentityM.value.toDouble(),
                      thumbColor: Colors.white,
                      activeColor: thisColor,
                      inactiveColor: thisColor.withValues(alpha: 0.3),
                      onChanged: (newVal) {
                        genderIdentityM.value = newVal;
                      }),
                  maleLabel: 'Man-ness',
                  calculatedResult: genderIdentityCalculator()),
              color: Colors.cyan),
          stackedImageAsset('assets/images/icons/icons-brain.png',
              scale: 5.5, top: 0, left: 2)
        ],
      );
    }

    Widget genderExpressionContainer() {
      Color thisColor = const Color.fromARGB(255, 206, 194, 89);
      return Stack(
        children: [
          dashedContainer(
            genderInteractables(
                label: 'Gender Expression',
                explanation:
                    'The ways you present gender, through your actions, dress, and demeanor, and how those presentations are interpreted based on gender norms.',
                color: const Color.fromARGB(255, 206, 194, 89),
                femaleSlider: Slider(
                    value: genderExpressionF.value.toDouble(),
                    thumbColor: Colors.white,
                    activeColor: thisColor,
                    inactiveColor: thisColor.withValues(alpha: 0.3),
                    onChanged: (newVal) {
                      genderExpressionF.value = newVal;
                    }),
                femaleLabel: 'Feminine',
                maleSlider: Slider(
                    value: genderExpressionM.value.toDouble(),
                    thumbColor: Colors.white,
                    activeColor: thisColor,
                    inactiveColor: thisColor.withValues(alpha: 0.3),
                    onChanged: (newVal) {
                      genderExpressionM.value = newVal;
                    }),
                maleLabel: 'Masculine',
                calculatedResult: genderExpressionCalculator()),
            color: Colors.yellow,
          ),
          stackedImageAsset('assets/images/icons/Bread.png', scale: 7, top: -2)
        ],
      );
    }

    Widget biologicalSexContainer() {
      Color thisColor = Colors.deepPurple;
      return Stack(
        children: [
          dashedContainer(
              genderInteractables(
                  label: 'Biological Sex',
                  explanation:
                      'The physical sex characteristics you\'re born with  and develop, including genitalia, body shape, voice pitch, body hair, hormones, chromosomes, etc.',
                  color: thisColor,
                  femaleSlider: Slider(
                      value: biologicalSexF.value.toDouble(),
                      thumbColor: Colors.white,
                      activeColor: thisColor,
                      inactiveColor: thisColor.withValues(alpha: 0.3),
                      onChanged: (newVal) {
                        biologicalSexF.value = newVal;
                      }),
                  femaleLabel: 'Female-ness',
                  maleSlider: Slider(
                      value: biologicalSexM.value.toDouble(),
                      thumbColor: Colors.white,
                      activeColor: thisColor,
                      inactiveColor: thisColor.withValues(alpha: 0.3),
                      onChanged: (newVal) {
                        biologicalSexM.value = newVal;
                      }),
                  maleLabel: 'Male-ness',
                  calculatedResult: biologicalSexCalculator()),
              color: Colors.purple),
          stackedImageAsset('assets/images/icons/icons-gender.png',
              scale: 9, top: 14, left: 8)
        ],
      );
    }

    Widget sexualAttractionContainer() {
      Color thisColor = const Color.fromARGB(255, 148, 32, 24);
      return Stack(
        children: [
          dashedContainer(
              genderInteractables(
                  label: 'Sexually Attracted to',
                  explanation: '',
                  fontSize: 22,
                  color: thisColor,
                  femaleSlider: Slider(
                      value: sexAttractF.value.toDouble(),
                      thumbColor: Colors.white,
                      activeColor: thisColor,
                      inactiveColor: thisColor.withValues(alpha: 0.3),
                      onChanged: (newVal) {
                        sexAttractF.value = newVal;
                      }),
                  femaleLabel: 'Femininity',
                  maleSlider: Slider(
                      value: sexAttractM.value.toDouble(),
                      thumbColor: Colors.white,
                      activeColor: thisColor,
                      inactiveColor: thisColor.withValues(alpha: 0.3),
                      onChanged: (newVal) {
                        sexAttractM.value = newVal;
                      }),
                  maleLabel: 'Masculinity',
                  calculatedResult: sexAttractionCalculator()),
              color: Colors.red),
          stackedImageAsset('assets/images/icons/icons-heart.png',
              scale: 1, top: 6, left: 3)
        ],
      );
    }

    Widget romanticAttractionContainer() {
      Color thisColor = const Color.fromARGB(255, 148, 32, 24);

      return Stack(
        children: [
          dashedContainer(
              genderInteractables(
                  label: 'Romantically Attracted to',
                  explanation: '',
                  fontSize: 18,
                  color: thisColor,
                  femaleSlider: Slider(
                      value: romanceAttractF.value.toDouble(),
                      thumbColor: Colors.white,
                      activeColor: thisColor,
                      inactiveColor: thisColor.withValues(alpha: 0.3),
                      onChanged: (newVal) {
                        romanceAttractF.value = newVal;
                      }),
                  femaleLabel: 'Femininity',
                  maleSlider: Slider(
                      value: romanceAttractM.value.toDouble(),
                      thumbColor: Colors.white,
                      activeColor: thisColor,
                      inactiveColor: thisColor.withValues(alpha: 0.3),
                      onChanged: (newVal) {
                        romanceAttractM.value = newVal;
                      }),
                  maleLabel: 'Masculinity',
                  calculatedResult: romanceAttractionCalculator()),
              color: Colors.red),
          stackedImageAsset('assets/images/icons/icons-heart.png',
              scale: 1, top: 6, left: 3)
        ],
      );
    }

    return Scaffold(
        body: SafeArea(
            child: stackedLoadingContainer(
                context,
                isLoading.value,
                Padding(
                  padding: EdgeInsets.symmetric(
                      vertical: MediaQuery.of(context).size.height * 0.05),
                  child: Center(
                    child: SingleChildScrollView(
                      child: Column(children: [
                        genderIdentityContainer(),
                        genderExpressionContainer(),
                        biologicalSexContainer(),
                        sexualAttractionContainer(),
                        romanticAttractionContainer(),
                        genderDevelopmentButton(
                            'SAVE', saveGenderDevelopment),
                        const SizedBox(height: 15)
                      ]),
                    ),
                  ),
                ))));
  }
}
