//(For dependency injection)

import 'package:get_it/get_it.dart';
import '../../data/repositories/product_repository_impl.dart';
import '../../domain/repositories/product_repository.dart';
import '../../domain/usecases/get_products.dart';
import '../../features/product_listing/viewmodel/product_viewmodel.dart';
import '../api/api_service.dart';

final locator = GetIt.instance;

void setupLocator() {
  // Services
  locator.registerLazySingleton(() => ApiService());

  // Repositories
  locator.registerLazySingleton<ProductRepository>(
          () => ProductRepositoryImpl(apiService: locator()));

  // Usecases
  locator.registerLazySingleton(() => GetProducts(repository: locator()));

  // ViewModels
  locator.registerFactory(() => ProductViewModel(getProductsUseCase: locator()));
}
