// lib/features/cart/widgets/cart_icon_with_badge.dart
import 'package:flutter/material.dart';
import 'package:irma_shop_2025start/features/cart/view/cart_screen.dart';
// ADDED: Import the new navigation service
import 'package:provider/provider.dart';

import '../../../core/services/navigation_service.dart';
import '../model/cart_model.dart';

class CartIconWithBadge extends StatelessWidget {
  const CartIconWithBadge({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    // Consumer listens to CartModel changes to rebuild the badge.
    return Consumer<CartModel>(
      builder: (context, cart, child) {
        return GestureDetector(
          onTap: () {
            // --- THIS IS THE NEW, SIMPLIFIED, AND CORRECT LOGIC ---
            Navigator.of(NavigationService.currentContext).push(
              MaterialPageRoute(builder: (context) => const CartScreen()),
            );
          },
          child: Container(
            width: 42,
            height: 42,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  decoration: const BoxDecoration(
                    color: Colors.black,
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.shopping_cart,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
                if (cart.itemCount > 0)
                  Positioned(
                    top: 2,
                    right: 2,
                    child: Container(
                      padding: const EdgeInsets.all(1),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 1.5),
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 18,
                        minHeight: 18,
                      ),
                      child: Center(
                        child: Text(
                          '${cart.itemCount}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
