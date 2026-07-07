import 'package:flutter/material.dart';
import 'package:ywda/core/theme/styles.dart';

class SignUpButton extends StatelessWidget {
  final Function registerUser;
  const SignUpButton(this.registerUser, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          SizedBox(
            height: 40,
            width: 120,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 34, 52, 189),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15))),
              onPressed: () => registerUser(),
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
    );
  }
}
