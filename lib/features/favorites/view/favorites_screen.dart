// lib/features/favorites/view/favorites_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../cart/model/cart_model.dart';
import '../../product_details/view/product_detail_screen.dart';
import '../../product_listing/widgets/product_card.dart';
import '../viewmodel/favorite_viewmodel.dart';

// This View is responsible for displaying the list of favorite items.
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // This screen listens to FavoriteViewModel to get the list of favorites.
    final favoritesViewModel = Provider.of<FavoriteViewModel>(context);
    final favoriteItems = favoritesViewModel.favoriteItems;

    // Access CartModel to allow adding items to the cart from this screen.
    final cart = Provider.of<CartModel>(context, listen: false);

    return Scaffold(
      // If the favorites list is empty, show a placeholder message.
      body: favoriteItems.isEmpty
          ? const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.favorite_border, size: 80, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              "You haven't added any favorites yet.",
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
      )
      // Otherwise, display the favorite products in a grid.
          : GridView.builder(
        padding: const EdgeInsets.all(12.0),
        itemCount: favoriteItems.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.65, // Aspect ratio for ProductCard
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemBuilder: (context, index) {
          final product = favoriteItems[index];
          return GestureDetector(
            onTap: () {
              // Navigate to product details when a card is tapped.
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProductDetailScreen(product: product),
                ),
              );
            },
            // Reuse the existing ProductCard widget for a consistent UI.
            child: ProductCard(
              image: product.image,
              title: product.title,
              price: "\$${product.price}",
              isFavorite: true, // It's always a favorite on this screen.
              onToggleFavorite: () {
                // Allow users to remove from favorites directly.
                favoritesViewModel.toggleFavorite(product);
              },
              onAddToCart: () {
                // Allow users to add to cart directly.
                cart.addToCart(product, 1);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Added to cart!"),
                    duration: Duration(seconds: 1),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
