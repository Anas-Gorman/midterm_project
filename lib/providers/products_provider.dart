import 'package:flutter/foundation.dart';

import '../models/product.dart';
import '../services/product_service.dart';

class ProductsProvider extends ChangeNotifier {
  final _service = ProductService();

  List<Product> products = [];
  bool loading = false;
  bool failed = false;

  Product? selected;
  bool selectedFailed = false;
  int? _wantedId;

  Future<void> loadProducts() async {
    loading = true;
    failed = false;
    notifyListeners();
    try {
      products = await _service.fetchAll();
    } catch (_) {
      failed = true;
    }
    loading = false;
    notifyListeners();
  }

  Future<void> loadProduct(int id) async {
    _wantedId = id;
    selected = null;
    selectedFailed = false;
    notifyListeners();
    try {
      final product = await _service.fetchOne(id);
      if (_wantedId != id) return; // another product was opened meanwhile
      selected = product;
    } catch (_) {
      if (_wantedId != id) return;
      selectedFailed = true;
    }
    notifyListeners();
  }
}
