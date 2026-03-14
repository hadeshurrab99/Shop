//(Manages the state of the shopping cart)
import 'package:flutter/foundation.dart';
import '../../../domain/entities/product.dart';

class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});
}

class CartModel extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  double get totalPrice {
    return _items.fold(0.0, (sum, item) => sum + (item.product.price * item.quantity));
  }

  void addToCart(Product product, int quantity) {
    final index = _items.indexWhere((item) => item.product.id == product.id);
    if (index != -1) {
      _items[index].quantity += quantity;
    } else {
      _items.add(CartItem(product: product, quantity: quantity));
    }
    notifyListeners();
  }

  void removeFromCart(CartItem cartItem) {
    _items.removeWhere((item) => item.product.id == cartItem.product.id);
    notifyListeners();
  }

  void updateQuantity(CartItem cartItem, int newQuantity) {
    final index = _items.indexWhere((item) => item.product.id == cartItem.product.id);
    if (index != -1) {
      if (newQuantity > 0) {
        _items[index].quantity = newQuantity;
      } else {
        removeFromCart(cartItem);
      }
    }
    notifyListeners();
  }

  // --- NEW ---
  // Method to clear all items from the cart
  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
