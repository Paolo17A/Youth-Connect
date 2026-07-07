import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/routing/app_routes.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:ywda/core/utils/text_processor_util.dart';
import 'package:ywda/features/account/presentation/pages/register_page.dart';
import 'package:ywda/features/auth/presentation/viewmodels/auth_viewmodel.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_containers_widget.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_miscellaneous_widgets.dart';
import 'package:ywda/features/shared/presentation/widgets/youth_connect_textfield_widget.dart';

class SignUpPage extends HookConsumerWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = useState(false);
    final usernameController = useTextEditingController();
    final emailAddressController = useTextEditingController();
    final passwordController = useTextEditingController();
    final confirmPasswordController = useTextEditingController();
    final authViewModel = ref.read(authViewModelProvider);

    Future<void> registerUser() async {
      final scaffoldMessenger = ScaffoldMessenger.of(context);
      //  Guard conditionals
      if (emailAddressController.text.isEmpty ||
          usernameController.text.isEmpty ||
          passwordController.text.isEmpty ||
          confirmPasswordController.text.isEmpty) {
        scaffoldMessenger.showSnackBar(
            const SnackBar(content: Text('Please fill up all fields.')));
        return;
      } else if (!isAlphanumeric(usernameController.text)) {
        scaffoldMessenger.showSnackBar(const SnackBar(
            content:
                Text('The username most only consist of letters and numbers.')));
        return;
      } else if (!emailAddressController.text.contains('@') ||
          !emailAddressController.text.contains('.com')) {
        scaffoldMessenger.showSnackBar(
            const SnackBar(content: Text('Please enter a valid email address.')));
        return;
      } else if (passwordController.text != confirmPasswordController.text) {
        scaffoldMessenger.showSnackBar(
            const SnackBar(content: Text('Passwords do not match.')));
        return;
      } else if (passwordController.text.length < 6) {
        scaffoldMessenger.showSnackBar(const SnackBar(
            content: Text('Password must be awt least six characters long.')));
        return;
      }
      try {
        isLoading.value = true;
        if (await authViewModel.usernameExists(usernameController.text)) {
          scaffoldMessenger.showSnackBar(
              const SnackBar(content: Text('Username is already taken.')));
          isLoading.value = false;
          return;
        }

        if (await authViewModel.emailExists(emailAddressController.text)) {
          scaffoldMessenger.showSnackBar(
              const SnackBar(content: Text('Email is already taken.')));
          isLoading.value = false;
          return;
        }
        isLoading.value = false;
        Navigator.of(context).push(MaterialPageRoute(
            builder: (context) => RegisterPage(
                username: usernameController.text,
                email: emailAddressController.text,
                password: passwordController.text)));
      } catch (e) {
        scaffoldMessenger.showSnackBar(SnackBar(content: Text(e.toString())));
        usernameController.clear();
        passwordController.clear();
        confirmPasswordController.clear();
        emailAddressController.clear();
        isLoading.value = false;
      }
    }

    return Scaffold(
      body: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: SingleChildScrollView(
            child: stackedLoadingContainer(
              context,
              isLoading.value,
              Stack(
                children: [
                  loginDesign(),
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const SizedBox(height: 30),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 40),
                          child: Text('SIGN UP',
                              style: AppTextStyles.poppins(
                                  textStyle: const TextStyle(
                                      color: Colors.black,
                                      fontSize: 32,
                                      fontWeight: FontWeight.w600))),
                        ),
                        Row(
                          children: [
                            Text('Account Details',
                                style: AppTextStyles.poppins(
                                    textStyle: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w800)))
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: YouthConnectTextField(
                              text: 'Username',
                              controller: usernameController,
                              textInputType: TextInputType.name,
                              displayPrefixIcon: null),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: YouthConnectTextField(
                              text: 'Email Address',
                              controller: emailAddressController,
                              textInputType: TextInputType.emailAddress,
                              displayPrefixIcon: null),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: YouthConnectTextField(
                              text: 'Password',
                              controller: passwordController,
                              textInputType: TextInputType.visiblePassword,
                              displayPrefixIcon: null),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: YouthConnectTextField(
                              text: 'Confirm Password',
                              controller: confirmPasswordController,
                              textInputType: TextInputType.visiblePassword,
                              displayPrefixIcon: null),
                        ),
                        const SizedBox(height: 50),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              SizedBox(
                                height: 40,
                                width: 120,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color.fromARGB(
                                          255, 34, 52, 189),
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(15))),
                                  onPressed: registerUser,
                                  child: Text('SUBMIT',
                                      style: AppTextStyles.poppins(
                                          textStyle: const TextStyle(
                                              fontWeight: FontWeight.w700,
                                              color: Colors.white,
                                              fontSize: 14))),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('Already have an account?',
                                  style: AppTextStyles.poppins()),
                              TextButton(
                                  onPressed: () {
                                    context.go(AppRoutes.login);
                                  },
                                  child: Text(
                                    'Log In',
                                    style: AppTextStyles.poppins(
                                        textStyle: const TextStyle(
                                            decoration:
                                                TextDecoration.underline,
                                            fontWeight: FontWeight.bold,
                                            color: Color.fromARGB(
                                                255, 53, 113, 217))),
                                  ))
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          )),
    );
  }
}
