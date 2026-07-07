import 'package:flutter/material.dart';
import 'package:ywda/core/theme/styles.dart';

class WelcomeBack extends StatelessWidget {
  const WelcomeBack({super.key});

  @override
  Widget build(BuildContext context) {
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
}
