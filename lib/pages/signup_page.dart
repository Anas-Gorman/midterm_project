import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';
import 'home_page.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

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
                Text('create_account'.tr(),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        fontSize: 28, fontWeight: FontWeight.bold)),
                const SizedBox(height: 32),
                CustomTextField(label: 'name'.tr(), icon: Icons.person_outline),
                CustomTextField(label: 'email'.tr(), icon: Icons.email_outlined),
                CustomTextField(
                    label: 'password'.tr(),
                    icon: Icons.lock_outline,
                    obscure: true),
                const SizedBox(height: 8),
                CustomButton(
                  text: 'sign_up'.tr(),
                  onPressed: () {
                    // Go to Home and remove ALL previous pages (login too).
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => const HomePage()),
                      (route) => false,
                    );
                  },
                ),
                TextButton(
                  // The login page is already under us, so just go back to it.
                  onPressed: () => Navigator.pop(context),
                  child: Text('have_account'.tr()),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
