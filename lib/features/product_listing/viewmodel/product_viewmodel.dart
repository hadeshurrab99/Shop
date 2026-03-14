import 'package:flutter/foundation.dart';
import '../../../domain/entities/product.dart';
import '../../../domain/usecases/get_products.dart';

enum ViewState { idle, loading, error }

class ProductViewModel extends ChangeNotifier {
  final GetProducts getProductsUseCase;

  ProductViewModel({required this.getProductsUseCase});

  ViewState _state = ViewState.idle;
  ViewState get state => _state;

  List<Product> _allProducts = [];
  List<Product> displayedProducts = [];

  List<String> categories = [];
  String? _selectedCategory;
  String? get selectedCategory => _selectedCategory;
  String _searchQuery = '';

  void _setState(ViewState newState) {
    _state = newState;
    notifyListeners();
  }

  Future<void> fetchProducts() async {
    _setState(ViewState.loading);
    try {
      _allProducts = await getProductsUseCase();
      _extractCategories();
      // An initial sort/filter is needed. Pass an empty list initially.
      applyFilters([]);
      _setState(ViewState.idle);
    } catch (e) {
      _setState(ViewState.error);
    }
  }

  void _extractCategories() {
    categories = _allProducts.map((p) => p.category).toSet().toList();
    categories.insert(0, "All");
  }

  void selectCategory(String? category, List<Product> favoriteProducts) {
    _selectedCategory = (category == "All") ? null : category;
    applyFilters(favoriteProducts);
  }

  void searchProducts(String query, List<Product> favoriteProducts) {
    _searchQuery = query;
    applyFilters(favoriteProducts);
  }

  // --- MODIFIED: The applyFilters method now also handles sorting ---
  void applyFilters(List<Product> favoriteProducts) {
    List<Product> tempProducts = List.from(_allProducts);

    // 1. Apply category filter
    if (_selectedCategory != null) {
      tempProducts =
          tempProducts.where((p) => p.category == _selectedCategory).toList();
    }

    // 2. Apply search filter
    if (_searchQuery.isNotEmpty) {
      tempProducts = tempProducts
          .where((p) => p.title.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    }

    // 3. --- NEW: Sort the list ---
    // This sort logic places favorited items at the top.
    tempProducts.sort((a, b) {
      final isAFavorite = favoriteProducts.any((fav) => fav.id == a.id);
      final isBFavorite = favoriteProducts.any((fav) => fav.id == b.id);

      if (isAFavorite && !isBFavorite) {
        return -1; // a comes first
      } else if (!isAFavorite && isBFavorite) {
        return 1; // b comes first
      } else {
        return 0; // order doesn't matter between two favorites or two non-favorites
      }
    });

    displayedProducts = tempProducts;
    notifyListeners();
  }
}
