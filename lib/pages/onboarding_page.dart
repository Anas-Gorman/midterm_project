import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';

import 'login_page.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  void _goToLogin(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
    );
  }

  // The "picture" of each page.
  Widget _image(BuildContext context, IconData icon) {
    final color = Theme.of(context).colorScheme.primary;
    return Center(
      child: CircleAvatar(
        radius: 80,
        backgroundColor: color.withValues(alpha: 0.15),
        child: Icon(icon, size: 80, color: color),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      pages: [
        PageViewModel(
          title: 'onb1_title'.tr(),
          body: 'onb1_body'.tr(),
          image: _image(context, Icons.shopping_bag_outlined),
        ),
        PageViewModel(
          title: 'onb2_title'.tr(),
          body: 'onb2_body'.tr(),
          image: _image(context, Icons.local_shipping_outlined),
        ),
        PageViewModel(
          title: 'onb3_title'.tr(),
          body: 'onb3_body'.tr(),
          image: _image(context, Icons.sell_outlined),
        ),
      ],
      showSkipButton: true,
      skip: Text('skip'.tr()),
      next: Text('next'.tr()),
      done: Text(
        'done'.tr(),
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      onSkip: () => _goToLogin(context),
      onDone: () => _goToLogin(context),
    );
  }
}
