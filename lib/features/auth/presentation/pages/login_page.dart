import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/routing/app_routes.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:ywda/features/auth/presentation/viewmodels/auth_viewmodel.dart';
import 'package:ywda/features/auth/presentation/viewmodels/login_result.dart';
import 'package:ywda/core/session/session_viewmodel.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_buttons_widgets.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_containers_widget.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_miscellaneous_widgets.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_styling_widgets.dart';
import 'package:ywda/features/shared/presentation/widgets/youth_connect_textfield_widget.dart';

class LoginPage extends HookConsumerWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = useState(false);
    final emailAddressController = useTextEditingController();
    final passwordController = useTextEditingController();
    final authViewModel = ref.read(authViewModelProvider);

    Future<void> loginUser() async {
      final scaffoldState = ScaffoldMessenger.of(context);
      FocusScope.of(context).unfocus();
      if (emailAddressController.text.isEmpty ||
          passwordController.text.isEmpty) {
        scaffoldState.showSnackBar(
            const SnackBar(content: Text('Please fill up all the fields')));
        return;
      }

      try {
        isLoading.value = true;
        final result = await authViewModel.login(
          identifier: emailAddressController.text,
          password: passwordController.text,
        );

        switch (result) {
          case LoginUsernameNotFound(:final username):
            scaffoldState.showSnackBar(SnackBar(
                content: Text('No account with username \'$username\' found.')));
            emailAddressController.clear();
            passwordController.clear();
          case LoginAdminRejected():
            scaffoldState.showSnackBar(const SnackBar(
                content: Text('Only clients may access this app')));
          case LoginEmailVerificationPending(:final message):
            scaffoldState.showSnackBar(SnackBar(content: Text(message)));
          case LoginFailure(:final message):
            emailAddressController.clear();
            passwordController.clear();
            scaffoldState.showSnackBar(SnackBar(content: Text(message)));
          case LoginSuccess(
              :final uid,
              :final email,
              :final accountInitialized,
            ):
            await ref.read(sessionViewModelProvider.notifier).saveSession(
                  uid: uid,
                  email: email,
                  accountInitialized: accountInitialized,
                );
            if (!context.mounted) return;
            if (accountInitialized) {
              context.go(AppRoutes.home);
            } else {
              context.go(AppRoutes.register);
            }
        }
      } finally {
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
                  child: SizedBox(
                    height: MediaQuery.of(context).size.height * 0.9,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        _welcomeBack(),
                        allPadding8Pix(YouthConnectTextField(
                            text: 'Username or Email',
                            controller: emailAddressController,
                            textInputType: TextInputType.emailAddress,
                            displayPrefixIcon: null)),
                        const Gap(10),
                        allPadding8Pix(YouthConnectTextField(
                            text: 'Password',
                            controller: passwordController,
                            textInputType: TextInputType.visiblePassword,
                            displayPrefixIcon: null)),
                        _forgotPassword(context),
                        authenticationSubmitButton(
                            'SIGN IN', loginUser, false),
                        const Gap(30),
                        _dontHaveAccount(context),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _welcomeBack() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: Text('Welcome Back!',
          style: AppTextStyles.poppins(
              textStyle: const TextStyle(
                  color: Colors.black,
                  fontSize: 32,
                  fontWeight: FontWeight.w600))),
    );
  }

  Widget _forgotPassword(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.all(13),
        child: Row(
          children: [
            TextButton(
                onPressed: () {
                  context.go(AppRoutes.forgotPassword);
                },
                child: Text(
                  'Forgot Password?',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.poppins(
                      textStyle: const TextStyle(
                          fontSize: 13,
                          decoration: TextDecoration.underline,
                          fontWeight: FontWeight.bold)),
                ))
          ],
        ));
  }

  Widget _dontHaveAccount(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Don\'t have an account?', style: AppTextStyles.poppins()),
          TextButton(
              onPressed: () {
                context.go(AppRoutes.signup);
              },
              child: Text(
                'Sign Up',
                style: AppTextStyles.poppins(
                    textStyle: const TextStyle(
                        decoration: TextDecoration.underline,
                        fontWeight: FontWeight.bold,
                        color: Color.fromARGB(255, 53, 113, 217))),
              ))
        ],
      ),
    );
  }
}
