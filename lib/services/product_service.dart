import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product.dart';

class ProductService {
  static const _base = 'https://dummyjson.com/products';

  Future<List<Product>> fetchAll() async {
    final json = await _getJson(_base);
    final list = json['products'] as List;
    return list.map((item) => Product.fromJson(item)).toList();
  }

  Future<Product> fetchOne(int id) async {
    return Product.fromJson(await _getJson('$_base/$id'));
  }

  Future<Map<String, dynamic>> _getJson(String url) async {
    final response = await http
        .get(Uri.parse(url))
        .timeout(const Duration(seconds: 15));
    if (response.statusCode != 200) {
      throw Exception('Error ${response.statusCode}');
    }
    return jsonDecode(utf8.decode(response.bodyBytes));
  }
}
