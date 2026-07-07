import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:ywda/features/auth/presentation/viewmodels/auth_viewmodel.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_textfield_widget.dart';

class ForgotPasswordPage extends HookConsumerWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = useState(false);
    final emailAddressController = useTextEditingController();
    final authViewModel = ref.read(authViewModelProvider);

    Future<void> sendResetEmail() async {
      if (emailAddressController.text.isEmpty ||
          !emailAddressController.text.contains('@') ||
          !emailAddressController.text.contains('.com')) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text('Please provide a valid email address.')));
        return;
      }
      try {
        isLoading.value = true;
        await authViewModel.sendPasswordResetIfEmailExists(
          emailAddressController.text,
        );
        if (!context.mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text('Sucessfully sent reset password email.')));
        context.pop();
      } catch (error) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error sending reset email: $error')));
        emailAddressController.clear();
      } finally {
        isLoading.value = false;
      }
    }

    return Scaffold(
      body: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: SingleChildScrollView(
            child: Stack(
              children: [
                Positioned(
                  top: -15,
                  right: -15,
                  child: Image.asset('assets/images/icons/Design.png',
                      scale: 2.75),
                ),
                Padding(
                    padding: const EdgeInsets.all(10),
                    child: SizedBox(
                      height: MediaQuery.of(context).size.height * 0.9,
                      child: Column(
                        children: [
                          const SizedBox(height: 100),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 40),
                            child: Text('Reset your Password',
                                style: AppTextStyles.poppins(
                                    textStyle: const TextStyle(
                                        color: Colors.black,
                                        fontSize: 32,
                                        fontWeight: FontWeight.w600))),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: customTextField(
                                'Email Address',
                                emailAddressController,
                                TextInputType.emailAddress),
                          ),
                          const SizedBox(height: 10),
                          SizedBox(
                            height: 50,
                            width: 230,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      const Color.fromARGB(255, 34, 52, 189),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10))),
                              onPressed: sendResetEmail,
                              child: Text('SEND RESET EMAIL',
                                  style: AppTextStyles.poppins(
                                      textStyle: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                          color: Colors.white,
                                          fontSize: 12))),
                            ),
                          ),
                        ],
                      ),
                    )),
                if (isLoading.value)
                  Container(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height,
                    color: Colors.black.withValues(alpha: 0.5),
                    child: const Center(
                      child: CircularProgressIndicator(),
                    ),
                  ),
              ],
            ),
          )),
    );
  }
}
