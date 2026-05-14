import 'package:flutter/material.dart';
import '../../core/font_text.dart';

class Customformtextfield extends StatelessWidget {
  const Customformtextfield({
    super.key,
    required this.labelText,
    this.suffIcon,
    this.isSecured = false,
    this.prefixIcon,
    this.keyboardType,
    this.onSaved,
    this.controller,
    this.textCapitalization,
  });
  final String labelText;
  final Widget? suffIcon;
  final Widget? prefixIcon;
  final void Function(String?)? onSaved;
  final bool isSecured;
  final TextInputType? keyboardType;
  final TextEditingController? controller;
  final TextCapitalization? textCapitalization;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: isSecured,
      onSaved: onSaved,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "This data is required";
        }
        return null;
      },
      keyboardType: keyboardType,
      textCapitalization: textCapitalization ?? TextCapitalization.none,
      decoration: InputDecoration(
        labelText: labelText,
        suffixIcon: suffIcon,
        prefixIcon: prefixIcon,
        border: OutlineInputBorder(
          borderSide:
          const BorderSide(color: Colors.blue, width: 2),
          borderRadius: BorderRadius.circular(8),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide:
          const BorderSide(color: Colors.blue, width: 2),
          borderRadius: BorderRadius.circular(8),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide:
          const BorderSide(color: Colors.blue, width: 2),
          borderRadius: BorderRadius.circular(8),
        ),
        floatingLabelStyle:  AppWidget.smallText(context),
      ),
    );
  }
}
