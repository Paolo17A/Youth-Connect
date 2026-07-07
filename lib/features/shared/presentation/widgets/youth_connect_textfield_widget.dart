import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class YouthConnectTextField extends HookWidget {
  const YouthConnectTextField({
    super.key,
    required this.text,
    required this.controller,
    required this.textInputType,
    required this.displayPrefixIcon,
    this.enabled = true,
  });

  final String text;
  final TextEditingController controller;
  final TextInputType textInputType;
  final Icon? displayPrefixIcon;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final isObscured = useState(textInputType == TextInputType.visiblePassword);

    return TextField(
      enabled: enabled,
      controller: controller,
      obscureText: isObscured.value,
      cursorColor: Colors.black,
      style: TextStyle(color: Colors.black.withValues(alpha: 0.9)),
      decoration: InputDecoration(
        alignLabelWithHint: true,
        labelText: text,
        labelStyle: TextStyle(
          color: Colors.black.withValues(alpha: 0.5),
          fontStyle: FontStyle.italic,
        ),
        filled: true,
        floatingLabelBehavior: FloatingLabelBehavior.never,
        fillColor: Colors.white.withValues(alpha: 0.4),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.black, width: 3.0),
        ),
        contentPadding:
            const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        prefixIcon: displayPrefixIcon,
        suffixIcon: textInputType == TextInputType.visiblePassword
            ? IconButton(
                onPressed: () => isObscured.value = !isObscured.value,
                icon: Icon(
                  isObscured.value ? Icons.visibility : Icons.visibility_off,
                  color: Colors.black.withValues(alpha: 0.6),
                ),
              )
            : null,
      ),
      keyboardType: textInputType,
      maxLines: textInputType == TextInputType.multiline ? 4 : 1,
    );
  }
}
