// lib/features/cart/view/cart_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../model/cart_model.dart';
import 'order_summary_screen.dart';


class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  void _confirmDelete(BuildContext context, CartItem item) {
    final cart = Provider.of<CartModel>(context, listen: false);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Retirer l'article"),
        content: const Text("Êtes-vous sûr de vouloir retirer cet article de votre panier ?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text("Annuler"),
          ),
          TextButton(
            onPressed: () {
              cart.removeFromCart(item);
              Navigator.of(ctx).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Article retiré du panier."),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            child: const Text("Supprimer", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartModel>(context);

    return Scaffold(
      // === FIX: ADDED THE APPBAR ===
      // هذا الـ AppBar سيحتوي على زر الرجوع تلقائياً عند فتحه من صفحة أخرى
      appBar: AppBar(
        title: const Text("Votre Panier"), // Cart Title
        backgroundColor: Colors.grey.shade200, // Consistent with other pages
        scrolledUnderElevation: 0,
      ),
      // --- END OF FIX ---
      body: cart.items.isEmpty
          ? const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Icon(Icons.shopping_cart_outlined,size: 60,color: Colors.grey,)
            ,Text(
              "Your cart is empty",
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
          ],
        ),
      )
          : Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: cart.items.length,
              itemBuilder: (context, index) {
                final item = cart.items[index];
                // The rest of your UI code is preserved below
                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  elevation: 3,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(
                            item.product.image,
                            width: 80,
                            height: 80,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(item.product.title, maxLines: 2, overflow: TextOverflow.ellipsis),
                              const SizedBox(height: 10),

                              //price card
                              Container(
                                width: 100,
                                height: 40,
                                decoration: BoxDecoration(border: Border.all(color: Colors.grey,width: 1.5),borderRadius: BorderRadius.circular(20)),
                                child: Center(
                                  child: Text(
                                    "\$${item.product.price.toStringAsFixed(2)}",
                                    style: const TextStyle(fontWeight: FontWeight.bold,fontSize: 20,),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Column(
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 16.5,
                                  backgroundColor: Colors.grey.shade300,
                                  child: IconButton(
                                    padding: EdgeInsets.zero,
                                    icon: const Icon(Icons.remove, size: 16.5,color: Colors.black,),
                                    onPressed: () => cart.updateQuantity(item, item.quantity - 1),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                                  child: CircleAvatar(radius: 26,backgroundColor: Colors.black,child: Text('${item.quantity}',style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold,color: Colors.white))),
                                ),
                                CircleAvatar(
                                  radius: 16.5,
                                  backgroundColor: Colors.grey.shade300,
                                  child: IconButton(
                                    padding: EdgeInsets.zero,
                                    icon: const Icon(Icons.add, size: 16.5,color: Colors.black,),
                                    onPressed: () => cart.updateQuantity(item, item.quantity + 1),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 30),
                      Row(
                         mainAxisAlignment: MainAxisAlignment.start,
                        spacing: 108
                        ,children: [
                          Container()
                          ,Container(
                            child: CircleAvatar(
                              radius: 16,

                              backgroundColor: Colors.pink,
                                    child: IconButton(
                                      icon: const Icon(Icons.delete_outline, color: Colors.white, size: 15.5),
                                      onPressed: () => _confirmDelete(context, item),
                                    ),
                                  ),
                          ),
                        ],
                      )
                          ],
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          // Bottom Checkout Section
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [ BoxShadow(color: Colors.grey.shade300, offset: const Offset(0, -2), spreadRadius: 1, blurRadius: 5) ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Articles: ${cart.itemCount}", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                    Text('Total: \$${cart.totalPrice.toStringAsFixed(2)}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87)),
                  ],
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: cart.items.isEmpty ? null : () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const OrderSummaryScreen()));
                  },
                  icon: const Icon(Icons.payment),
                  label: const Text('Passer à la caisse'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

