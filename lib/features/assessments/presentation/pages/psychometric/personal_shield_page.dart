import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:ywda/core/utils/image_util.dart';
import 'package:ywda/core/utils/instruction_dialogue_util.dart';
import 'package:ywda/core/utils/toast_util.dart';
import 'package:ywda/features/assessments/domain/entities/psychometric_assessment.dart';
import 'package:ywda/features/assessments/domain/entities/psychometric_assessment_patch.dart';
import 'package:ywda/features/assessments/presentation/viewmodels/assessment_viewmodel.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_containers_widget.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_styling_widgets.dart';

class PersonalShieldPage extends HookConsumerWidget {
  const PersonalShieldPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = useState(false);
    final personalShieldEntries =
        useState<Map<String, PersonalShieldEntry>>({});
    final imageFile = useState<File?>(null);
    final assessmentViewModel = ref.read(assessmentViewModelProvider);

    Future<void> getPersonalShield() async {
      try {
        final psych = await assessmentViewModel.getPsychometric();
        personalShieldEntries.value =
            Map<String, PersonalShieldEntry>.from(psych.personalShield);
        isLoading.value = false;
      } catch (error) {
        showToast('Error getting personal shield: $error');
        isLoading.value = false;
      }
    }

    Future<void> pickImage() async {
      final pickedFile =
          await ImagePicker().pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        imageFile.value = File(pickedFile.path);
      }
    }

    Future<void> uploadEntry(String personalShieldParameter) async {
      try {
        isLoading.value = true;
        final downloadURL = await assessmentViewModel.uploadPersonalShieldImage(
          parameter: personalShieldParameter,
          filePath: imageFile.value!.path,
        );

        final updatedEntries =
            Map<String, PersonalShieldEntry>.from(personalShieldEntries.value);
        updatedEntries[personalShieldParameter] =
            PersonalShieldEntry(imageURL: downloadURL);
        personalShieldEntries.value = updatedEntries;
        await assessmentViewModel.updatePsychometricFields(
          PsychometricAssessmentPatch(personalShield: updatedEntries),
        );
        await getPersonalShield();
      } catch (error) {
        showToast('Error uploading personal shield entry: $error');
        isLoading.value = false;
      }
    }

    void showUploadedImage(String shieldParameter) {
      showDialog(
          context: context,
          builder: (dialogContext) => GestureDetector(
                onTap: () => Navigator.of(dialogContext).pop(),
                child: SizedBox(
                    width: MediaQuery.of(context).size.width * 0.5,
                    height: MediaQuery.of(context).size.height * 0.5,
                    child: Image.network(personalShieldEntries
                        .value[shieldParameter]!.imageURL)),
              ));
    }

    void showUploadEntryDialog(String shieldEntry, String parameterName) {
      imageFile.value = null;
      showDialog(
          context: context,
          builder: (dialogContext) => StatefulBuilder(
                builder: (context, setDialogState) => AlertDialog(
                  content: SizedBox(
                      width: MediaQuery.of(context).size.width * 0.8,
                      height: MediaQuery.of(context).size.height * 0.5,
                      child: allPadding4pix(Column(
                        children: [
                          Text(
                            'Upload an Entry for:\n $shieldEntry',
                            style: AppTextStyles.poppins(
                                fontWeight: FontWeight.bold),
                          ),
                          Container(
                            width: MediaQuery.of(context).size.width * 0.4,
                            height: MediaQuery.of(context).size.width * 0.4,
                            decoration: BoxDecoration(border: Border.all()),
                            child: Center(
                              child: imageFile.value == null
                                  ? const Text('No Image Selected')
                                  : Image.file(imageFile.value!),
                            ),
                          ),
                          ElevatedButton(
                              onPressed: () async {
                                await pickImage();
                                setDialogState(() {});
                              },
                              child: const Text('Select an Image')),
                          const Gap(40),
                          if (imageFile.value != null)
                            ElevatedButton(
                                onPressed: () {
                                  Navigator.of(dialogContext).pop();
                                  uploadEntry(parameterName);
                                },
                                child: const Text('Upload Image'))
                        ],
                      ))),
                ),
              ));
    }

    void showsectionSelectionModal() {
      showModalBottomSheet(
          context: context,
          constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.85),
          backgroundColor: Colors.transparent,
          builder: (sheetContext) => Wrap(
                children: [
                  ListTile(
                      tileColor: Colors.white,
                      shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(30),
                              topRight: Radius.circular(30))),
                      title: const Center(child: Text('Something I Do Well')),
                      onTap: () {
                        Navigator.of(sheetContext).pop();
                        if (personalShieldEntries.value
                            .containsKey('somethingIDoWell')) {
                          showUploadedImage('somethingIDoWell');
                        } else {
                          showUploadEntryDialog(
                              'Something I Do Well', 'somethingIDoWell');
                        }
                      }),
                  ListTile(
                      tileColor: Colors.white,
                      shape: const RoundedRectangleBorder(),
                      title: const Center(
                        child: Text('Greatest Character Strength'),
                      ),
                      onTap: () {
                        Navigator.of(sheetContext).pop();
                        if (personalShieldEntries.value
                            .containsKey('myGreatestCharacterStrength')) {
                          showUploadedImage('myGreatestCharacterStrength');
                        } else {
                          showUploadEntryDialog('Greatest Character Strength',
                              'myGreatestCharacterStrength');
                        }
                      }),
                  ListTile(
                      tileColor: Colors.white,
                      shape: const RoundedRectangleBorder(),
                      title: const Center(
                        child: Text('Best Compliment'),
                      ),
                      onTap: () {
                        Navigator.of(sheetContext).pop();
                        if (personalShieldEntries.value
                            .containsKey('bestCompliment')) {
                          showUploadedImage('bestCompliment');
                        } else {
                          showUploadEntryDialog(
                              'Best Compliment', 'bestCompliment');
                        }
                      }),
                  ListTile(
                      tileColor: Colors.white,
                      shape: const RoundedRectangleBorder(),
                      title: const Center(
                        child: Text('Worst Character Flaw'),
                      ),
                      onTap: () {
                        Navigator.of(sheetContext).pop();
                        if (personalShieldEntries.value
                            .containsKey('worstCharacterFlaw')) {
                          showUploadedImage('worstCharacterFlaw');
                        } else {
                          showUploadEntryDialog(
                              'Worst Character Flaw', 'worstCharacterFlaw');
                        }
                      }),
                  ListTile(
                      tileColor: Colors.white,
                      shape: const RoundedRectangleBorder(),
                      title: const Center(
                        child: Text('What Makes Me Unique'),
                      ),
                      onTap: () {
                        Navigator.of(sheetContext).pop();
                        if (personalShieldEntries.value
                            .containsKey('whatMakesMeUnique')) {
                          showUploadedImage('whatMakesMeUnique');
                        } else {
                          showUploadEntryDialog(
                              'What Makes Me Unique', 'whatMakesMeUnique');
                        }
                      }),
                  ListTile(
                      tileColor: Colors.white,
                      shape: const RoundedRectangleBorder(),
                      title: const Center(
                        child: Text('Favorite People'),
                      ),
                      onTap: () {
                        Navigator.of(sheetContext).pop();
                        if (personalShieldEntries.value
                            .containsKey('favoritePeople')) {
                          showUploadedImage('favoritePeople');
                        } else {
                          showUploadEntryDialog(
                              'Favorite People', 'favoritePeople');
                        }
                      }),
                ],
              ));
    }

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        getPersonalShield();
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
                        image: AssetImage(AppImages.siBg),
                        fit: BoxFit.cover)),
                child: SingleChildScrollView(
                    child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                            onPressed: () => context.pop(),
                            icon: const Icon(Icons.arrow_back)),
                        Text('My Personal Shield',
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
                                  'Create your own personal shield',
                                  'Press the circle in the middle of the shiled to upload an entry.',
                                  height:
                                      MediaQuery.of(context).size.height * 0.4);
                            },
                            icon: const Icon(Icons.help_outline_rounded))
                      ],
                    ),
                    const Gap(10),
                    Container(
                      width: MediaQuery.of(context).size.width * 0.85,
                      height: MediaQuery.of(context).size.height * 0.7,
                      decoration: BoxDecoration(
                          border: Border.all(color: Colors.black, width: 0.2),
                          borderRadius: BorderRadius.circular(25),
                          color: const Color.fromARGB(255, 219, 219, 219)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Stack(
                            children: [
                              Image.asset(
                                  AppImages.shieldPersonal),
                              Image.asset(
                                  AppImages.shieldSomethingIDoWell),
                              Image.asset(
                                  AppImages.shieldGreatestStrength),
                              Image.asset(
                                  AppImages.shieldBestCompliment),
                              Image.asset(
                                  AppImages.shieldWorstFlaw),
                              Image.asset(
                                  AppImages.shieldWhatMakesMeUnique),
                              Image.asset(
                                  AppImages.shieldFavoritePeople),
                            ],
                          ),
                          ElevatedButton(
                              onPressed: showsectionSelectionModal,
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
                              child: Text('VIEW ENTRIES',
                                  style: AppTextStyles.poppins(
                                      fontWeight: FontWeight.bold)))
                        ],
                      ),
                    ),
                  ],
                )),
              ))),
    );
  }
}
