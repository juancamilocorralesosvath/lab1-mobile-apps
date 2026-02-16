import 'package:flutter/material.dart';
import 'package:lab1/src/widgets/welcome_text.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/login_button.dart';
import '../widgets/login_illustration.dart';
import '../widgets/social_button.dart';
import 'signup.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFCE4EC),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              //SizedBox(height: 50),
              const LoginIllustration(assetPath: 'assets/login.png'),
              SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const WelcomeText(
                      title: "Welcome Back!",
                      subtitle:
                          "Sign up with email and password, or with your social media profile",
                    ),
                    SizedBox(height: 30),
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
              LoginButton(text: "Login", onPressed: () {}),
              const SizedBox(height: 15),
              SocialButton(
                text: "Continue with Google",
                iconPath: 'assets/google_logo.png',
                onPressed: () {},
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const SignupPage()),
                      );
                    },
                    child: const Text(
                      "I don't have an account",
                      style: TextStyle(color: Color.fromARGB(133, 0, 0, 0), fontSize: 13),
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      "Forgot Password?",
                      style: TextStyle(color: Color.fromARGB(133, 0, 0, 0), fontSize: 13),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
                  ],
                )
              ),
              
            ],
          ),
        ),
      ),
    );
  }
}
