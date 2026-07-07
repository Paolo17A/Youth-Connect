import 'package:flutter/material.dart';
import 'package:ywda/core/theme/colors.dart';
import 'package:ywda/core/theme/styles.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.label,
    required this.controller,
    required this.keyboardType,
    this.obscureText = false,
    this.readOnly = false,
    this.maxLines,
    this.fillColor,
  });

  final String label;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final bool obscureText;
  final bool readOnly;
  final int? maxLines;
  final Color? fillColor;

  @override
  Widget build(BuildContext context) {
    final lines = maxLines ??
        (keyboardType == TextInputType.multiline ? 9 : 1);

    return TextField(
      controller: controller,
      obscureText: obscureText,
      readOnly: readOnly,
      cursorColor: AppColors.black,
      style: AppTextStyles.bodyBlackRegular14,
      keyboardType: keyboardType,
      maxLines: lines,
      decoration: InputDecoration(
        alignLabelWithHint: true,
        labelText: label,
        labelStyle: AppTextStyles.bodyBlackRegular14.withStyle(
          color: AppColors.black.withValues(alpha: 0.4),
        ),
        filled: fillColor != null,
        fillColor: fillColor,
        floatingLabelBehavior: FloatingLabelBehavior.never,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.black, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.black, width: 1),
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      ),
    );
  }
}
