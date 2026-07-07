import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/routing/app_routes.dart';
import 'package:ywda/core/utils/image_util.dart';
import 'package:ywda/core/theme/styles.dart';

class WelcomePage extends HookConsumerWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(AppImages.ywdaLogo),
            const Gap(60),
            Text('Welcome to Youth Connect',
                textAlign: TextAlign.center,
                style: AppTextStyles.poppins(
                    textStyle: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 19))),
            Padding(
                padding: const EdgeInsets.all(20),
                child: Text(
                    'A dynamic platform designed to empower and unite young minds. Youth Connect is your go-to hub for growth, inspiration, and colalboration. Join us today and embark on a journey of personal development, networking, and youth-led innovation.',
                    textAlign: TextAlign.justify,
                    style: AppTextStyles.poppins(
                        textStyle:
                            const TextStyle(fontSize: 13, height: 1.5)))),
            const Gap(20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: SizedBox(
                height: 50,
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 34, 52, 189),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20))),
                  onPressed: () {
                    context.push(AppRoutes.signup);
                  },
                  child: const Text('GET STARTED',
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontSize: 20)),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Already have an account?',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  TextButton(
                      onPressed: () {
                        context.push(AppRoutes.login);
                      },
                      child: const Text(
                        'Sign in',
                        style: TextStyle(
                            decoration: TextDecoration.underline,
                            fontWeight: FontWeight.bold,
                            fontSize: 17),
                      ))
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
