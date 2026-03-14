//(Implements the repository interface)


import '../../core/api/api_service.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../models/product_model.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ApiService apiService;

  ProductRepositoryImpl({required this.apiService});

  @override
  Future<List<Product>> getProducts() async {
    final productModels = await apiService.getProducts();
    // Convert Data models to Domain entities
    return productModels.map((model) => _toEntity(model)).toList();
  }

  // Private helper to convert model to entity
  Product _toEntity(ProductModel model) {
    return Product(
      id: model.id,
      title: model.title,
      price: model.price,
      description: model.description,
      category: model.category,
      image: model.image,
      rating: Rating(rate: model.rating.rate, count: model.rating.count),
    );
  }
}
