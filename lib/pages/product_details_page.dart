import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/products_provider.dart';
import '../widgets/retry_view.dart';

class ProductDetailsPage extends StatefulWidget {
  final int id;

  const ProductDetailsPage({super.key, required this.id});

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(_load);
  }

  void _load() {
    if (mounted) context.read<ProductsProvider>().loadProduct(widget.id);
  }

  @override
  Widget build(BuildContext context) {
    final store = context.watch<ProductsProvider>();
    final product = store.selected;

    Widget body;
    if (store.selectedFailed) {
      body = RetryView(onRetry: _load);
    } else if (product == null || product.id != widget.id) {
      body = const Center(child: CircularProgressIndicator());
    } else {
      body = ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Image.network(
            product.thumbnail,
            height: 260,
            errorBuilder: (_, __, ___) => const Icon(Icons.broken_image),
          ),
          Text(
            product.title,
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            '${'price'.tr()}: \$${product.price}',
            style: TextStyle(
              fontSize: 20,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'description'.tr(),
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(product.description, style: const TextStyle(fontSize: 16)),
        ],
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(product?.title ?? '')),
      body: body,
    );
  }
}
