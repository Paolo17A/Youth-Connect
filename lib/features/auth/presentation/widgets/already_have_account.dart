import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ywda/core/routing/app_routes.dart';
import 'package:ywda/core/theme/styles.dart';

class AlreadyHaveAccount extends StatelessWidget {
  const AlreadyHaveAccount({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Already have an account?', style: AppTextStyles.poppins()),
          TextButton(
              onPressed: () {
                context.push(AppRoutes.login);
              },
              child: Text(
                'Log In',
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
