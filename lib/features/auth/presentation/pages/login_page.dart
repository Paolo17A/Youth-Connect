import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/routing/app_routes.dart';
import 'package:ywda/core/utils/toast_util.dart';
import 'package:ywda/features/auth/presentation/viewmodels/auth_viewmodel.dart';
import 'package:ywda/features/auth/presentation/viewmodels/login_result.dart';
import 'package:ywda/core/session/session_viewmodel.dart';
import 'package:ywda/features/auth/presentation/widgets/dont_have_account.dart';
import 'package:ywda/features/auth/presentation/widgets/forgot_password.dart';
import 'package:ywda/features/auth/presentation/widgets/welcome_back.dart';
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
      FocusScope.of(context).unfocus();
      if (emailAddressController.text.isEmpty ||
          passwordController.text.isEmpty) {
        showToast('Please fill up all the fields');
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
            showToast('No account with username \'$username\' found.');
            emailAddressController.clear();
            passwordController.clear();
          case LoginAdminRejected():
            showToast('Only clients may access this app');
          case LoginEmailVerificationPending(:final message):
            showToast(message);
          case LoginFailure(:final message):
            emailAddressController.clear();
            passwordController.clear();
            showToast(message);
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
                        const WelcomeBack(),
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
                        const ForgotPassword(),
                        authenticationSubmitButton('SIGN IN', loginUser, false),
                        const Gap(30),
                        const DontHaveAccount(),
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
}
