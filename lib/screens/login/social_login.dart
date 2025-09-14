import 'package:flutter/material.dart';

class SocialLogin extends StatelessWidget {
  const SocialLogin({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: const [
            Expanded(child: Divider()),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.0),
              child: Text("or"),
            ),
            Expanded(child: Divider()),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _socialIcon('assets/images/google.png'),
            const SizedBox(width: 16),
            _socialIcon('assets/images/facebook.png'),
            const SizedBox(width: 16),
            _socialIcon('assets/images/google.png'),
          ],
        ),
      ],
    );
  }

  static Widget _socialIcon(String asset) {
    return CircleAvatar(
      radius: 20,
      backgroundColor: Colors.grey[200],
      child: Image.asset(asset, height: 24, width: 24),
    );
  }
}
