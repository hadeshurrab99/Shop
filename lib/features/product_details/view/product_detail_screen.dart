// lib/features/product_details/view/product_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../domain/entities/product.dart';
import '../../cart/model/cart_model.dart';
import '../../cart/widgets/cart_icon_with_badge.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartModel>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Product Details"),
        backgroundColor: Colors.grey.shade200, // Your design is preserved
        foregroundColor: Colors.black87,        // Your design is preserved
        actions: [ // 'const' is removed to allow for the dynamic onTap
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: GestureDetector(
              onTap: () {
                // --- THIS IS THE CORRECTED LOGIC ---
                // Pop the current page and send a 'true' signal back.
                Navigator.of(context).pop(true);
              },
              // We reuse the visual part of the CartIconWithBadge.
              child: const CartIconWithBadge(),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          // ... (The rest of your body code remains completely unchanged)
          children: [

            //Details img
            Card(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),elevation: 3,margin: const EdgeInsets.symmetric(vertical: 8),child: Image.network(widget.product.image, height: 260)),
            const SizedBox(height: 10),

            //Details Sub prod
            Text(widget.product.title,
                style:
                const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),


            const SizedBox(height: 5),




    Card(
    color: Color(0xFFF6E7C7),
    shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(30),
    ),
    elevation: 3,
    margin: const EdgeInsets.symmetric(vertical: 8),
    child: Padding(
    padding: const EdgeInsets.all(20),
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(

        width: 100,
        height: 40,

        decoration: BoxDecoration(border: Border.all(color: Colors.grey,width: 1.5),borderRadius: BorderRadius.circular(20)),
        child: Row(mainAxisAlignment: MainAxisAlignment.center,children: [ const Icon(Icons.star, color: Colors.orange, size: 18),
          const SizedBox(width: 4), Center(
            child: Text("${widget.product.rating.rate} ★",
                style: const TextStyle(fontSize: 14)),
          ), ],
         ),
      ),

      const SizedBox(height: 10),
      Text( widget.product.description, style: const TextStyle(fontSize: 14, color: Colors.black87), ),
      const SizedBox(height: 20),

      Row( children: [
        const Text("Quantity:", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        IconButton( onPressed: () { if (quantity > 1) setState(() => quantity--); },
            icon: CircleAvatar( radius: 12,
                backgroundColor: Colors.black,child: const Icon(Icons.remove_circle_outline,color: Colors.white,))),
        CircleAvatar(radius: 26,backgroundColor: Colors.white,child: Text(quantity.toString(), style: const TextStyle(fontSize: 19,color: Colors.black,fontWeight: FontWeight.bold))),
        IconButton( onPressed: () => setState(() => quantity++),
            icon: CircleAvatar( radius: 12,
                backgroundColor: Colors.black,child: const Icon(Icons.add_circle_outline,color: Colors.white,))), ], ), const SizedBox(height: 20),


      Row(
        spacing: 100,
        children: [

          Text( "\$${widget.product.price}", style: const TextStyle( fontSize: 25, color: Colors.black, fontWeight: FontWeight.bold), ),

          ElevatedButton.icon( onPressed: () { cart.addToCart(widget.product, quantity);
            ScaffoldMessenger.of(context).showSnackBar( const SnackBar(content: Text("Added to cart successfully!")), ); },
            icon: const Icon(Icons.shopping_cart_outlined),
            label: const Text("Add to Cart"),
            style: ElevatedButton.styleFrom( backgroundColor: Colors.black87, foregroundColor: Colors.white,
              minimumSize: const Size(50, 50), ),
          ),
        ],
      ),


    ],
    ),
    ),
    )








    ],
        ),
      ),
    );
  }
}
