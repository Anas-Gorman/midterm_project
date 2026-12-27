import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';
import 'home_page.dart';
import 'signup_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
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
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'welcome_back'.tr(),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text('login_to_continue'.tr(), textAlign: TextAlign.center),
                const SizedBox(height: 32),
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
                else ...[
                  CustomButton(
                    text: 'login'.tr(),
                    onPressed: () async => _finish(
                      await auth.login(_email.text.trim(), _password.text),
                    ),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton(
                    onPressed: () async => _finish(await auth.google()),
                    child: Text('google'.tr()),
                  ),
                ],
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
