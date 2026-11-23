import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';
import 'home_page.dart';
import 'signup_page.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('welcome_back'.tr(),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        fontSize: 28, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text('login_to_continue'.tr(), textAlign: TextAlign.center),
                const SizedBox(height: 32),
                CustomTextField(label: 'email'.tr(), icon: Icons.email_outlined),
                CustomTextField(
                    label: 'password'.tr(),
                    icon: Icons.lock_outline,
                    obscure: true),
                const SizedBox(height: 8),
                CustomButton(
                  text: 'login'.tr(),
                  onPressed: () {
                    // No real login: just go to Home and forget the login page.
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const HomePage()),
                    );
                  },
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const SignUpPage()),
                    );
                  },
                  child: Text('no_account'.tr()),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
