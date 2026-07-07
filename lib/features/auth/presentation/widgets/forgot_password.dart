import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ywda/core/routing/app_routes.dart';
import 'package:ywda/core/theme/styles.dart';

class ForgotPassword extends StatelessWidget {
  const ForgotPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.all(13),
        child: Row(
          children: [
            TextButton(
                onPressed: () {
                  context.push(AppRoutes.forgotPassword);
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
}
