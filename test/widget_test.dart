import 'package:flutter_test/flutter_test.dart';
import 'package:midterm_project/models/product.dart';

void main() {
  test('Product.fromJson reads the API fields', () {
    final product = Product.fromJson({
      'id': 1,
      'title': 'Mascara',
      'price': 10,
      'description': 'Text',
      'thumbnail': 'link',
    });
    expect(product.price, 10.0);
  });
}
