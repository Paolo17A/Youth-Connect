import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:ywda/features/account/presentation/pages/register_second_page.dart';
import 'package:ywda/features/shared/presentation/widgets/bordered_text_container_widgert.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_buttons_widgets.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_miscellaneous_widgets.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_textfield_widget.dart';
import 'package:ywda/features/shared/presentation/widgets/dropdown_widget.dart';

class RegisterPage extends HookConsumerWidget {
  final String username;
  final String email;
  final String password;
  const RegisterPage(
      {super.key,
      required this.username,
      required this.email,
      required this.password});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final firstNameController = useTextEditingController();
    final middleNameController = useTextEditingController();
    final lastNameController = useTextEditingController();
    final gender = useState('');
    final civilStatus = useState('');
    final selectedDate = useState<DateTime?>(null);
    final age = useState<int?>(null);
    final residingCity = useState('');

    int calculateAge(DateTime birthDate) {
      final now = DateTime.now();
      int computedAge = now.year - birthDate.year;

      if (now.month < birthDate.month ||
          (now.month == birthDate.month && now.day < birthDate.day)) {
        computedAge--;
      }

      return computedAge;
    }

    Future<void> selectDate() async {
      final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime(1900),
        lastDate: DateTime.now(),
      );
      if (picked != null && picked != DateTime.now()) {
        selectedDate.value = picked;
        age.value = calculateAge(picked);
      }
    }

    void submitInput() {
      if (firstNameController.text.isEmpty ||
          middleNameController.text.isEmpty ||
          lastNameController.text.isEmpty ||
          selectedDate.value == null ||
          residingCity.value.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Please fill up all the fields.')));
        return;
      }

      if (age.value! < 15 || age.value! > 30) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text('You must be 15-30 years old to join.')));
        return;
      }

      Navigator.of(context).push(MaterialPageRoute(
          builder: (context) => RegisterSecondPagePage(
              username: username,
              email: email,
              password: password,
              firstName: firstNameController.text,
              middleName: middleNameController.text,
              lastName: lastNameController.text,
              gender: gender.value,
              civilStatus: civilStatus.value,
              birthday: selectedDate.value!,
              city: residingCity.value)));
    }

    return Scaffold(
      appBar: AppBar(
          foregroundColor: Colors.black,
          automaticallyImplyLeading: false,
          title: Center(
            child: Text('Registration',
                textAlign: TextAlign.center, style: AppTextStyles.poppins()),
          )),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
          child: Stack(
            children: [
              registerDesign(),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    _firstName(firstNameController),
                    _middleName(middleNameController),
                    _lastName(lastNameController),
                    _genderWidgets(gender),
                    _civilStatusDropdown(civilStatus),
                    _birthdayAndAge(context, selectedDate.value, age.value, selectDate),
                    _municipality(residingCity),
                    const Gap(30),
                    authenticationSubmitButton('NEXT', submitInput, true)
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _firstName(TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          const Padding(
              padding: EdgeInsets.symmetric(horizontal: 5),
              child: Row(children: [Text('First Name')])),
          customTextField('First Name', controller, TextInputType.name),
        ],
      ),
    );
  }

  Widget _middleName(TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          const Padding(
              padding: EdgeInsets.symmetric(horizontal: 5),
              child: Row(children: [Text('Middle Name')])),
          customTextField(
              'Middle Name', controller, TextInputType.name),
        ],
      ),
    );
  }

  Widget _lastName(TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          const Padding(
              padding: EdgeInsets.symmetric(horizontal: 5),
              child: Row(children: [Text('Last Name')])),
          customTextField('last Name', controller, TextInputType.name),
        ],
      ),
    );
  }

  Widget _genderWidgets(ValueNotifier<String> gender) {
    return Column(children: [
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
      ], 'Gender', false),
      if (gender.value == 'NON-BINARY')
        borderedTextContainer('Gender Description',
            'Someone whose gender identity is outside of the gender binary of male and female.')
      else if (gender.value == 'TRANSGENDER')
        borderedTextContainer('Gender Description',
            'Also known as trans. It is an umbrella term for people whose gender identity doesn\'t match the gender they were assigned at birth.',
            height: 65)
      else if (gender.value == 'INTERSEX')
        borderedTextContainer('Gender Description',
            'Someone whose biology doesn\'t completely match the typical medical definitions of male or female.',
            height: 65)
    ]);
  }

  Widget _civilStatusDropdown(ValueNotifier<String> civilStatus) {
    return dropdownWidget(civilStatus.value, (selected) {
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
    ], 'Civil Status', false);
  }

  Widget _birthdayAndAge(
    BuildContext context,
    DateTime? selectedDate,
    int? age,
    Future<void> Function() onSelectDate,
  ) {
    return Column(children: [
      Padding(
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
                  color: Colors.black.withValues(alpha: 0.05),
                  border: Border.all(color: Colors.black),
                  borderRadius: BorderRadius.circular(10)),
              child: TextButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent),
                  onPressed: onSelectDate,
                  child: Text(
                      selectedDate != null
                          ? DateFormat('MMM dd, yyyy').format(selectedDate)
                          : '',
                      style: AppTextStyles.poppins(
                          color: Colors.black, fontSize: 15))),
            ),
          ],
        ),
      ),
      borderedTextContainer('Age', age != null ? '$age years old' : ''),
    ]);
  }

  Widget _municipality(ValueNotifier<String> residingCity) {
    return dropdownWidget(residingCity.value, (selected) {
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
    ], 'Residing City', false);
  }
}
