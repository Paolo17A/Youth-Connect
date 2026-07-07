import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:ywda/core/routing/app_routes.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:ywda/features/account/presentation/viewmodels/account_viewmodel.dart';
import 'package:ywda/core/session/session_state.dart';
import 'package:ywda/core/session/session_viewmodel.dart';
import 'package:ywda/features/shared/presentation/widgets/dropdown_widget.dart';
import 'package:ywda/features/shared/presentation/widgets/youth_connect_textfield_widget.dart';

class EditProfilePage extends HookConsumerWidget {
  const EditProfilePage({super.key});

  static const _fixedGenders = [
    'WOMAN',
    'MAN',
    'NON-BINARY',
    'TRANSGENDER',
    'INTERSEX',
    'PREFER NOT TO SAY'
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = useState(true);
    final isEditing = useState(false);
    final imageFile = useState<File?>(null);
    final profileImageURL = useState('');
    final firstNameController = useTextEditingController();
    final middlenameController = useTextEditingController();
    final lastNameController = useTextEditingController();
    final specialGenderController = useTextEditingController();
    final schoolController = useTextEditingController();
    final residingCity = useState('');
    final birthday = useState<DateTime?>(null);
    final age = useState(0);
    final gender = useState('');
    final civilStatus = useState('');
    final accountViewModel = ref.read(accountViewModelProvider);

    DateTime toDateTime(dynamic value) {
      if (value is DateTime) return value;
      return (value as dynamic).toDate() as DateTime;
    }

    int calculateAge(DateTime birthDate) {
      final now = DateTime.now();
      int computedAge = now.year - birthDate.year;

      if (now.month < birthDate.month ||
          (now.month == birthDate.month && now.day < birthDate.day)) {
        computedAge--;
      }

      return computedAge;
    }

    useEffect(() {
      Future<void> getUserData() async {
        final sessionState = ref.read(sessionViewModelProvider);
        if (sessionState is! SessionAuthenticated) {
          isLoading.value = false;
          return;
        }
        try {
          final currentUserData = await accountViewModel.getProfile();
          if (currentUserData == null) {
            isLoading.value = false;
            return;
          }

          firstNameController.text =
              currentUserData.containsKey('firstName')
                  ? currentUserData['firstName']
                  : '';

          middlenameController.text =
              currentUserData.containsKey('middleName')
                  ? currentUserData['middleName']
                  : '';

          lastNameController.text =
              currentUserData.containsKey('lastName')
                  ? currentUserData['lastName']
                  : '';

          residingCity.value = currentUserData.containsKey('city')
              ? currentUserData['city']
              : '';

          profileImageURL.value =
              currentUserData.containsKey('profileImageURL')
                  ? currentUserData['profileImageURL']
                  : '';

          final birthDate = toDateTime(currentUserData['birthday']);
          birthday.value = birthDate;
          age.value = calculateAge(birthDate);

          gender.value = currentUserData['gender'];
          if (!_fixedGenders.contains(gender.value)) {
            gender.value = 'LET ME TYPE...';
            specialGenderController.text = currentUserData['gender'];
          }

          civilStatus.value = currentUserData['civilStatus'];
          schoolController.text = currentUserData['school'];
          isLoading.value = false;
        } catch (error) {
          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Error getting user data: $error')));
        }
      }

      WidgetsBinding.instance.addPostFrameCallback((_) {
        getUserData();
      });
      return null;
    }, const []);

    Future<void> updateUserProfile() async {
      final scaffoldMessenger = ScaffoldMessenger.of(context);
      final navigatorState = Navigator.of(context);
      if (firstNameController.text.isEmpty ||
          middlenameController.text.isEmpty ||
          lastNameController.text.isEmpty) {
        scaffoldMessenger.showSnackBar(
            const SnackBar(content: Text('Please fill up all fields')));
        return;
      } else if (age.value < 15 || age.value > 30) {
        scaffoldMessenger.showSnackBar(const SnackBar(
            content: Text('Your age must be between 15-30 years old.')));
        return;
      }

      try {
        isLoading.value = true;
        isEditing.value = false;
        await accountViewModel.updateProfile({
          'firstName': firstNameController.text,
          'middleName': middlenameController.text,
          'lastName': lastNameController.text,
          'city': residingCity.value,
          'birthday': birthday.value,
          'gender': gender.value == 'LET ME TYPE...'
              ? specialGenderController.text.trim()
              : gender.value,
          'civilStatus': civilStatus.value,
          'school': schoolController.text.trim()
        });

        if (imageFile.value != null) {
          final downloadURL = await accountViewModel.uploadProfileImage(
            filePath: imageFile.value!.path,
          );
          await accountViewModel.updateProfile({
            'profileImageURL': downloadURL,
          });
        }
        isLoading.value = false;
        scaffoldMessenger.showSnackBar(
            const SnackBar(content: Text('Successfully edited profile!')));
        navigatorState.pop();
        context.go(AppRoutes.profile);
      } catch (error) {
        scaffoldMessenger.showSnackBar(
            SnackBar(content: Text('Error updating user profile: $error')));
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

    Future<void> removeProfilePic() async {
      final scaffoldMessenger = ScaffoldMessenger.of(context);
      try {
        isLoading.value = true;
        await accountViewModel.deleteProfileImage();

        imageFile.value = null;
        profileImageURL.value = '';
        isLoading.value = false;
      } catch (error) {
        scaffoldMessenger.showSnackBar(
            SnackBar(content: Text('Error removing profile pic: $error')));
        imageFile.value = null;
        profileImageURL.value = '';
        isLoading.value = false;
      }
    }

    Future<void> selectDate() async {
      final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime(1900),
        lastDate: DateTime.now(),
      );
      if (picked != null && picked != DateTime.now()) {
        birthday.value = picked;
        age.value = calculateAge(picked);
      }
    }

    return Scaffold(
      appBar: AppBar(
          title: Text('Edit Profile', style: AppTextStyles.poppins())),
      body: isLoading.value
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(10),
              child: GestureDetector(
                onTap: () => FocusScope.of(context).unfocus(),
                child: Center(
                  child: SizedBox(
                    height: MediaQuery.of(context).size.height * 0.85,
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _buildProfileImageWidget(
                                  imageFile.value, profileImageURL.value),
                              const SizedBox(height: 15),
                              if (imageFile.value != null)
                                _removeSelectedPictureWidget(
                                    () => imageFile.value = null),
                              if (imageFile.value == null &&
                                  profileImageURL.value != '')
                                _removeCurrentPictureWidget(removeProfilePic),
                              _uploadProfilePictureWidget(pickImage),
                              const Gap(20),
                              _firstNameWidget(
                                  firstNameController, isEditing.value),
                              _middleNameWidget(
                                  middlenameController, isEditing.value),
                              _lastNameWidget(
                                  lastNameController, isEditing.value),
                              _birthdayWidget(context, birthday.value,
                                  isEditing.value, selectDate),
                              _municipality(
                                  residingCity, isEditing.value),
                              _genderWidgets(gender, isEditing.value),
                              _civilStatusWidgets(
                                  civilStatus, isEditing.value),
                              _schoolWidget(
                                  schoolController, isEditing.value),
                              const Gap(40),
                              if (isEditing.value)
                                ElevatedButton(
                                    onPressed: updateUserProfile,
                                    child: const Text('SAVE CHANGES'))
                              else
                                _editProfileButton(
                                    () => isEditing.value = true),
                            ]),
                      ),
                    ),
                  ),
                ),
              ),
            ),
    );
  }

  Widget _buildProfileImageWidget(File? imageFile, String profileImageURL) {
    if (imageFile != null) {
      return CircleAvatar(radius: 70, backgroundImage: FileImage(imageFile));
    } else if (profileImageURL != '') {
      return CircleAvatar(
        radius: 70,
        backgroundImage: NetworkImage(profileImageURL),
      );
    } else {
      return const CircleAvatar(
          radius: 70,
          backgroundColor: Colors.white,
          child: Icon(
            Icons.person,
            size: 100,
            color: Color.fromARGB(255, 53, 113, 217),
          ));
    }
  }

  Widget _removeSelectedPictureWidget(VoidCallback onRemove) {
    return ElevatedButton(
        onPressed: onRemove,
        style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 53, 113, 217)),
        child: const Text('Remove Selected Picture'));
  }

  Widget _removeCurrentPictureWidget(Future<void> Function() onRemove) {
    return ElevatedButton(
        onPressed: onRemove,
        style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 53, 113, 217)),
        child: const Text('Remove Current Picture'));
  }

  Widget _uploadProfilePictureWidget(Future<void> Function() onPick) {
    return SizedBox(
      width: 200,
      child: ElevatedButton(
          onPressed: onPick,
          style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 53, 113, 217)),
          child: const Text('Upload Profile Picture')),
    );
  }

  Widget _editProfileButton(VoidCallback onEdit) {
    return SizedBox(
      width: 200,
      child: ElevatedButton(
          onPressed: onEdit,
          style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 53, 113, 217)),
          child: const Text('Edit Profile')),
    );
  }

  Widget _firstNameWidget(
      TextEditingController controller, bool isEditing) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Row(children: [
            Text('First Name', style: AppTextStyles.poppins()),
          ]),
          YouthConnectTextField(
              text: 'First Name',
              controller: controller,
              textInputType: TextInputType.name,
              displayPrefixIcon: null,
              enabled: isEditing)
        ],
      ),
    );
  }

  Widget _middleNameWidget(
      TextEditingController controller, bool isEditing) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Row(children: [
            Text('Middle Name', style: AppTextStyles.poppins()),
          ]),
          YouthConnectTextField(
              text: 'Middle Name',
              controller: controller,
              textInputType: TextInputType.name,
              displayPrefixIcon: null,
              enabled: isEditing)
        ],
      ),
    );
  }

  Widget _lastNameWidget(TextEditingController controller, bool isEditing) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Row(children: [
            Text('Last Name', style: AppTextStyles.poppins()),
          ]),
          YouthConnectTextField(
              text: 'Last Name',
              controller: controller,
              textInputType: TextInputType.name,
              displayPrefixIcon: null,
              enabled: isEditing)
        ],
      ),
    );
  }

  Widget _birthdayWidget(
    BuildContext context,
    DateTime? birthday,
    bool isEditing,
    Future<void> Function() onSelectDate,
  ) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 5),
            child: Row(
              children: [
                Text('Date of Birth'),
              ],
            ),
          ),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.5),
                border: Border.all(color: Colors.black, width: 0.5),
                borderRadius: BorderRadius.circular(10)),
            child: TextButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent),
                onPressed: isEditing ? onSelectDate : null,
                child: Row(
                  children: [
                    Text(
                        birthday != null
                            ? DateFormat('MMM dd, yyyy').format(birthday)
                            : '',
                        style: AppTextStyles.poppins(
                            color: Colors.black, fontSize: 15)),
                  ],
                )),
          ),
        ],
      ),
    );
  }

  Widget _municipality(ValueNotifier<String> residingCity, bool isEditing) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Row(children: [
            Text('Current Residing City', style: AppTextStyles.poppins()),
          ]),
          dropdownWidget(residingCity.value, (selected) {
            if (selected != null) {
              residingCity.value = selected;
            }
          }, [
            'Alaminos',
            'Bay',
            'BiÃ±an',
            'Botocan',
            'Cabuyao',
            'Calamba',
            'Camp Vicente Lim',
            'Canlubang',
            'Cavinti',
            'College Los BaÃ±os',
            'Famy',
            'Kalayaan',
            'Liliw',
            'Los BaÃ±os',
            'Luisiana',
            'Lumban',
            'Mabitac',
            'Magdalena',
            'Majayjay',
            'Nagcarlan',
            'Paete',
            'Pagsanjan',
            'Pakil',
            'Pila',
            'Rizal',
            'San Pablo',
            'San Pedro',
            'Siniloan',
            'Sta. Cruz',
            'Sta. Maria',
            'Sta. Rosa',
            'Victoria'
          ], residingCity.value, false, enabled: isEditing),
        ],
      ),
    );
  }

  Widget _genderWidgets(ValueNotifier<String> gender, bool isEditing) {
    return Padding(
        padding: const EdgeInsets.all(8),
        child: Column(children: [
          Row(children: [
            Text('Gender', style: AppTextStyles.poppins()),
          ]),
          dropdownWidget(gender.value, (selected) {
            if (selected != null) {
              gender.value = selected;
            }
          }, [
            'WOMAN',
            'MAN',
            'NON-BINARY',
            'TRANSGENDER',
            'INTERSEX',
            'PREFER NOT TO SAY'
          ], _fixedGenders.contains(gender.value)
              ? gender.value
              : 'LET ME TYPE...', false,
              enabled: isEditing),
        ]));
  }

  Widget _civilStatusWidgets(
      ValueNotifier<String> civilStatus, bool isEditing) {
    return Padding(
        padding: const EdgeInsets.all(8),
        child: Column(children: [
          Row(children: [
            Text('Civil Status', style: AppTextStyles.poppins()),
          ]),
          dropdownWidget(civilStatus.value, (selected) {
            if (selected != null) {
              civilStatus.value = selected;
            }
          }, [
            'SINGLE',
            'MARRIED',
            'DIVORCED',
            'SINGLE-PARENTS',
            'WIDOWED',
            'SEPARATE'
          ], civilStatus.value, false, enabled: isEditing),
        ]));
  }

  Widget _schoolWidget(TextEditingController schoolController, bool isEditing) {
    return Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(children: [Text('School', style: AppTextStyles.poppins())]),
            YouthConnectTextField(
                text: 'School',
                controller: schoolController,
                textInputType: TextInputType.name,
                displayPrefixIcon: null,
                enabled: isEditing),
          ],
        ));
  }
}
