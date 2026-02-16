import 'package:flutter/material.dart';
import '../widgets/login_illustration.dart';
import '../widgets/welcome_text.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/login_button.dart';

class SignupPage extends StatelessWidget {
  const SignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE4F1E8),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const LoginIllustration(assetPath: 'assets/signup.png'),

              const SizedBox(height: 20),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const WelcomeText(
                      title: "Let's Start",
                      subtitle: "Please provide your data",
                    ),

                    const SizedBox(height: 30),

                    const CustomInput(label: "", hintText: "Full Name"),
                    const SizedBox(height: 20),

                    const CustomInput(
                      label: "Email Address",
                      icon: Icons.mail_outline,
                    ),
                    const SizedBox(height: 20),

                    const CustomInput(
                      label: "Password",
                      icon: Icons.lock_outline,
                      isPassword: true,
                    ),

                    const SizedBox(height: 40),

                    LoginButton(text: "Sign up", onPressed: () {}),

                    const SizedBox(height: 30),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: const Text(
                            "I already have an account",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
