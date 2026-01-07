import 'package:flutter/material.dart';

class SocialLoginWidget extends StatelessWidget {
  const SocialLoginWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: const [
        CircleAvatar(child: Icon(Icons.facebook)),
        SizedBox(width: 16),
        CircleAvatar(child: Icon(Icons.g_mobiledata)),
        SizedBox(width: 16),
        CircleAvatar(child: Icon(Icons.apple)),
      ],
    );
  }
}
