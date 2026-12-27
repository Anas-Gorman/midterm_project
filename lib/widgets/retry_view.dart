import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class RetryView extends StatelessWidget {
  final VoidCallback onRetry;

  const RetryView({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: FilledButton.icon(
        onPressed: onRetry,
        icon: const Icon(Icons.refresh),
        label: Text('retry'.tr()),
      ),
    );
  }
}
