

import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';

class AppTextField extends StatelessWidget {
  // Label that floats when the field is focused or has text
  final String label;

  // Controls whether entered characters are hidden
  final bool obscureText;

  // Determines which keyboard appears
  final TextInputType keyboardType;

  const AppTextField({
    super.key,
    required this.label,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {

    // Shared border styling for all TextField states
    final inputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(30),
      borderSide: BorderSide.none,
    );

    return TextField(
      obscureText: obscureText,
      keyboardType: keyboardType,

      decoration: InputDecoration(

        // The label initially appears inside the field
        labelText: label,

        // Moves the label above the field when focused or filled
        floatingLabelBehavior: FloatingLabelBehavior.auto,

        // Background styling
        filled: true,
        fillColor: AppColors.surface,

        // Inner spacing
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 18,
        ),

        // Label styling
        labelStyle: const TextStyle(
          color: AppColors.textSecondary,
          fontSize: 14,
        ),

        // Floating label styling
        floatingLabelStyle: const TextStyle(
          color: AppColors.primary,
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),

        // Same border in every state
        border: inputBorder,
        enabledBorder: inputBorder,
        focusedBorder: inputBorder,
      ),
    );
  }
}
