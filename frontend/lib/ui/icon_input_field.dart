import 'package:flutter/material.dart';

class IconInputField extends StatelessWidget {
  final IconData icon;
  final TextEditingController controller;
  final String hint;
  final bool obscureText;
  final TextInputType keyboardType;
  final VoidCallback? onToggleObscure;
  final bool showToggle;
  const IconInputField({
    super.key,
    required this.icon,
    required this.controller,
    required this.hint,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.onToggleObscure,
    this.showToggle = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white24, width: 1.2),
      ),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Icon(icon, color: Colors.white54),
          ),
          Expanded(
            child: TextField(
              controller: controller,
              obscureText: obscureText,
              keyboardType: keyboardType,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                letterSpacing: 1.1,
              ),
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: hint,
                hintStyle: const TextStyle(color: Colors.white38, fontSize: 18),
              ),
            ),
          ),
          if (showToggle && onToggleObscure != null)
            IconButton(
              icon: Icon(
                obscureText ? Icons.visibility_off : Icons.visibility,
                color: Colors.white38,
              ),
              onPressed: onToggleObscure,
            ),
        ],
      ),
    );
  }
}
