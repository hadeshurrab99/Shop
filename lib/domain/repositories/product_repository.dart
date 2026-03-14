//(Abstract repository contract)

import '../entities/product.dart';

abstract class ProductRepository {
  Future<List<Product>> getProducts();
}
