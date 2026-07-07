import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/routing/app_routes.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:ywda/features/admin_organizations/presentation/viewmodels/admin_organization_viewmodel.dart';
import 'package:ywda/features/auth/presentation/viewmodels/auth_viewmodel.dart';
import 'package:ywda/features/shared/presentation/widgets/bordered_text_container_widgert.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_buttons_widgets.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_containers_widget.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_miscellaneous_widgets.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_styling_widgets.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_textfield_widget.dart';
import 'package:ywda/features/shared/presentation/widgets/dropdown_widget.dart';

class RegisterSecondPagePage extends HookConsumerWidget {
  final String username;
  final String email;
  final String password;
  final String firstName;
  final String middleName;
  final String lastName;
  final String gender;
  final String civilStatus;
  final DateTime birthday;
  final String city;
  const RegisterSecondPagePage(
      {super.key,
      required this.username,
      required this.email,
      required this.password,
      required this.firstName,
      required this.middleName,
      required this.lastName,
      required this.gender,
      required this.civilStatus,
      required this.birthday,
      required this.city});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = useState(false);
    final selectedCategory = useState<String?>('');
    final schoolController = useTextEditingController();
    final selectedInSchoolStatus = useState<String?>('');
    final selectedOutSchoolStatus = useState<String?>('');
    final selectedLaborForceStatus = useState<String?>('');
    final selectedOrgID = useState<String?>(null);
    final selectedOrgName = useState<String?>('');
    final selectedNature = useState<String?>(null);
    final positionController = useTextEditingController();
    final orgsMap = useState<Map<String, Map<String, dynamic>>>({});
    final allOrgNames = useState<List<String>>([]);
    final adminOrganizationViewModel =
        ref.read(adminOrganizationViewModelProvider);
    final authViewModel = ref.read(authViewModelProvider);

    useEffect(() {
      Future<void> getAllOrgs() async {
        final scaffoldMessenger = ScaffoldMessenger.of(context);
        try {
          final orgs =
              await adminOrganizationViewModel.getAllNetworkOrganizations();
          final names = <String>[];
          final map = <String, Map<String, dynamic>>{};

          for (final org in orgs) {
            names.add(org.name);
            map[org.docId] = {
              'name': org.name,
              'nature': org.nature,
            };
          }

          allOrgNames.value = names;
          orgsMap.value = map;
          isLoading.value = false;
        } catch (error) {
          scaffoldMessenger.showSnackBar(
              SnackBar(content: Text('Error getting all orgs: $error')));
        }
      }

      WidgetsBinding.instance.addPostFrameCallback((_) {
        getAllOrgs();
      });
      return null;
    }, const []);

    String getNatureForOrg(String orgName) {
      final docId = orgsMap.value.keys
          .firstWhere((key) => orgsMap.value[key]!['name'] == orgName);
      return orgsMap.value[docId]!['nature'] as String;
    }

    String getIdForOrg(String orgName) {
      final docId = orgsMap.value.keys
          .firstWhere((key) => orgsMap.value[key]!['name'] == orgName);
      return docId;
    }

    Future<void> submitRegistrationData() async {
      final scaffoldMessenger = ScaffoldMessenger.of(context);
      if (selectedCategory.value == null ||
          schoolController.text.isEmpty ||
          selectedOrgID.value == null ||
          selectedNature.value == null ||
          positionController.text.isEmpty) {
        scaffoldMessenger.showSnackBar(
            const SnackBar(content: Text('Please fill up all fields')));
        return;
      }
      String chosenStatus = '';
      switch (selectedCategory.value) {
        case 'IN SCHOOL':
          chosenStatus = selectedInSchoolStatus.value!;
          break;
        case 'OUT OF SCHOOL':
          chosenStatus = selectedOutSchoolStatus.value!;
          break;
        case 'LABOR FORCE':
          chosenStatus = selectedLaborForceStatus.value!;
          break;
      }
      if (chosenStatus.isEmpty) {
        scaffoldMessenger.showSnackBar(const SnackBar(
            content: Text('Please select your youth category.')));
        return;
      }
      try {
        isLoading.value = true;

        await authViewModel.completeRegistration(
          email: email,
          password: password,
          username: username,
          orgId: selectedOrgID.value!,
          profileData: {
            'firstName': firstName,
            'middleName': middleName,
            'lastName': lastName,
            'gender': gender,
            'civilStatus': civilStatus,
            'birthday': birthday,
            'city': city,
            'categoryGeneral': selectedCategory.value,
            'categorySpecific': chosenStatus,
            'organization': selectedOrgID.value,
            'orgPosition': positionController.text,
            'school': schoolController.text,
          },
        );

        if (context.mounted) {
          context.go(AppRoutes.login);
        }
      } catch (error) {
        isLoading.value = false;
        scaffoldMessenger.showSnackBar(
            SnackBar(content: Text('Error registering user: $error')));
      }
    }

    return Scaffold(
      appBar: AppBar(
          title: Center(
              child: Text('Registration', style: AppTextStyles.poppins()))),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
            child: stackedLoadingContainer(
          context,
          isLoading.value,
          Stack(
            children: [
              registerDesign(),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.9,
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(height: 30),
                      _youthCategoryWidget(
                        selectedCategory,
                        selectedInSchoolStatus,
                        selectedOutSchoolStatus,
                        selectedLaborForceStatus,
                      ),
                      _selectedSchoolWidget(schoolController),
                      _selectedOrgWidget(
                        selectedOrgName,
                        selectedOrgID,
                        selectedNature,
                        allOrgNames.value,
                        getIdForOrg,
                        getNatureForOrg,
                      ),
                      _orgPositionWidget(positionController),
                      const SizedBox(height: 50),
                      authenticationSubmitButton(
                          'FINISH', submitRegistrationData, true)
                    ],
                  ),
                ),
              ),
            ],
          ),
        )),
      ),
    );
  }

  Widget _youthCategoryWidget(
    ValueNotifier<String?> selectedCategory,
    ValueNotifier<String?> selectedInSchoolStatus,
    ValueNotifier<String?> selectedOutSchoolStatus,
    ValueNotifier<String?> selectedLaborForceStatus,
  ) {
    return Column(
      children: [
        dropdownWidget(
            selectedCategory.value != null ? selectedCategory.value! : '',
            (selected) {
          if (selected != null) {
            selectedCategory.value = selected;
          }
        }, ['IN SCHOOL', 'OUT OF SCHOOL', 'LABOR FORCE'], 'Youth Category',
            false),
        if (selectedCategory.value == 'IN SCHOOL')
          Column(
            children: [
              horizontalPadding8Pix(const Row(
                children: [
                  Text('In School Status'),
                ],
              )),
              dropdownWidget(
                  selectedInSchoolStatus.value != null
                      ? selectedInSchoolStatus.value!
                      : '', (selected) {
                if (selected != null) {
                  selectedInSchoolStatus.value = selected;
                }
              }, [
                'HIGH SCHOOL',
                'SENIOR HIGH SCHOOL',
                'COLLEGE',
                'POST GRADUATE',
                'WORKING STUDENT'
              ], 'Status', false),
            ],
          ),
        if (selectedCategory.value == 'OUT OF SCHOOL')
          Column(
            children: [
              horizontalPadding8Pix(const Row(children: [
                Text('Out of School Status'),
              ])),
              dropdownWidget(
                  selectedOutSchoolStatus.value != null
                      ? selectedOutSchoolStatus.value!
                      : '', (selected) {
                if (selected != null) {
                  selectedOutSchoolStatus.value = selected;
                }
              }, ['HIGH SCHOOL', 'SENIOR HIGH SCHOOL', 'COLLEGE'], 'Status',
                  false),
            ],
          ),
        if (selectedCategory.value == 'LABOR FORCE')
          Column(
            children: [
              horizontalPadding8Pix(
                  const Row(children: [Text('Labor Force Status')])),
              dropdownWidget(
                  selectedLaborForceStatus.value != null
                      ? selectedLaborForceStatus.value!
                      : '', (selected) {
                if (selected != null) {
                  selectedLaborForceStatus.value = selected;
                }
              }, [
                'TECHNICIANS & ASSOCIATE PROFESSIONS SERVICE & SALES WORKERS',
                'ELEMENTARY OCCUPATION',
                'PLANT MACHINE OPERATORS & ASSEMBLERS'
              ], 'Status', false),
            ],
          ),
      ],
    );
  }

  Widget _selectedSchoolWidget(TextEditingController schoolController) {
    return allPadding8Pix(
        customTextField('School', schoolController, TextInputType.name));
  }

  Widget _selectedOrgWidget(
    ValueNotifier<String?> selectedOrgName,
    ValueNotifier<String?> selectedOrgID,
    ValueNotifier<String?> selectedNature,
    List<String> allOrgNames,
    String Function(String) getIdForOrg,
    String Function(String) getNatureForOrg,
  ) {
    return Column(children: [
      dropdownWidget(
          selectedOrgName.value != null ? selectedOrgName.value! : '',
          (selected) {
        if (selected != null) {
          selectedOrgName.value = selected;
          selectedOrgID.value = getIdForOrg(selectedOrgName.value!);
          selectedNature.value = getNatureForOrg(selectedOrgName.value!);
        }
      }, allOrgNames, 'Organization', true),
      borderedTextContainer(
        'Nature of Organization',
        selectedNature.value != null ? selectedNature.value! : '',
      )
    ]);
  }

  Widget _orgPositionWidget(TextEditingController positionController) {
    return allPadding8Pix(
        customTextField('Position', positionController, TextInputType.name));
  }
}
