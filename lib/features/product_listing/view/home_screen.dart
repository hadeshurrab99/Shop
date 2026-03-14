import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// --- AJOUT : Importations manquantes pour les fonctionnalités du panier et des favoris ---
import '../../cart/model/cart_model.dart';
import '../../favorites/viewmodel/favorite_viewmodel.dart';

import '../../product_details/view/product_detail_screen.dart';
import '../viewmodel/product_viewmodel.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // --- MISE À JOUR : Accès à tous les ViewModels nécessaires ---
    final productViewModel = Provider.of<ProductViewModel>(context);
    final cart = Provider.of<CartModel>(context, listen: false);
    final favorites = Provider.of<FavoriteViewModel>(context);

    // --- AJOUT : Listener pour retrier la liste lorsque les favoris changent ---
    // Enveloppé dans un addPostFrameCallback pour éviter les erreurs de build.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Applique les filtres (et le tri) en fonction de la liste actuelle des favoris
      productViewModel.applyFilters(favorites.favoriteItems);
    });

    // --- MISE À JOUR : Le Scaffold n'a plus d'AppBar ---
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Bar
            TextField(
              decoration: InputDecoration(
                hintText: "Search products...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.white,
              ),
              onChanged: (value) {
                // --- CORRECTION : Doit passer la liste des favoris pour le tri ---
                productViewModel.searchProducts(value, favorites.favoriteItems);
              },
            ),
            const SizedBox(height: 10),

            // Category Dropdown
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: productViewModel.selectedCategory ?? "All",
                  isExpanded: true,
                  items: productViewModel.categories
                      .map((cat) => DropdownMenuItem(value: cat, child: Text(cat)))
                      .toList(),
                  onChanged: (value) {
                    // --- CORRECTION : Doit passer la liste des favoris pour le tri ---
                    productViewModel.selectCategory(value, favorites.favoriteItems);
                  },
                ),
              ),
            ),
            const SizedBox(height: 10),

            // Product Grid
            if (productViewModel.state == ViewState.loading)
              const Expanded(child: Center(child: CircularProgressIndicator()))
            else if (productViewModel.state == ViewState.error)
              Expanded(
                child: Center(
                  child: Text(
                    'Failed to load products.',
                    style: TextStyle(color: Colors.red.shade700),
                  ),
                ),
              )
            else
              Expanded(
                child: GridView.builder(
                  itemCount: productViewModel.displayedProducts.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    // --- CORRECTION : Ratio ajusté pour les nouveaux boutons ---
                    childAspectRatio: 0.65,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemBuilder: (context, index) {
                    final p = productViewModel.displayedProducts[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ProductDetailScreen(product: p),
                          ),
                        );
                      },
                      // --- MISE À JOUR : Utilisation du nouveau constructeur de ProductCard ---
                      child: ProductCard(
                        image: p.image,
                        title: p.title,
                        price: "\$${p.price.toString()}",
                        isFavorite: favorites.isFavorite(p),
                        onToggleFavorite: () {
                          favorites.toggleFavorite(p);
                        },
                        onAddToCart: () {
                          cart.addToCart(p, 1);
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
              ),
          ],
        ),
      ),
    );
  }
}
