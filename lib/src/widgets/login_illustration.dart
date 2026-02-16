import 'package:flutter/material.dart';

class LoginIllustration extends StatelessWidget {
  final String assetPath;

  const LoginIllustration({
    super.key,
    required this.assetPath,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.30,
          width: MediaQuery.of(context).size.width * 0.8,
          child: Image.asset(assetPath, fit: BoxFit.contain),
        ),
      ],
    );
  }
}