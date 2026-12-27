import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';
import 'home_page.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _finish(String? error) {
    if (!mounted || error == 'cancelled') return;
    if (error != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error.tr())));
      return;
    }
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const HomePage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'create_account'.tr(),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 32),
                CustomTextField(
                  label: 'name'.tr(),
                  icon: Icons.person_outline,
                  controller: _name,
                ),
                CustomTextField(
                  label: 'email'.tr(),
                  icon: Icons.email_outlined,
                  controller: _email,
                ),
                CustomTextField(
                  label: 'password'.tr(),
                  icon: Icons.lock_outline,
                  controller: _password,
                  obscure: true,
                ),
                const SizedBox(height: 8),
                if (auth.busy)
                  const Center(child: CircularProgressIndicator())
                else
                  CustomButton(
                    text: 'sign_up'.tr(),
                    onPressed: () async => _finish(
                      await auth.signUp(
                        _name.text.trim(),
                        _email.text.trim(),
                        _password.text,
                      ),
                    ),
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
