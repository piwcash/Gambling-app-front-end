import 'package:flutter/material.dart';

class RememberMeWidget extends StatelessWidget {
  final bool value;
  final ValueChanged<bool?> onChanged;
  final VoidCallback onForgot;

  const RememberMeWidget({
    super.key,
    required this.value,
    required this.onChanged,
    required this.onForgot,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Checkbox(value: value, onChanged: onChanged),
        const Text("Remember me"),
        const Spacer(),
        GestureDetector(
          onTap: onForgot,
          child: const Text(
            "Forgot Password?",
            style: TextStyle(color: Colors.orange, fontWeight: FontWeight.w500),
          ),
        ),
      ],
    );
  }
}
