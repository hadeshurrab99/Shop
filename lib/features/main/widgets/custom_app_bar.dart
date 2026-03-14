import 'package:flutter/material.dart';
import 'package:irma_shop_2025start/features/cart/widgets/cart_icon_with_badge.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;

  const CustomAppBar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title),
      backgroundColor: Colors.grey.shade200,
      actions: const [
        Padding(
          padding: EdgeInsets.only(right: 16.0),
          child: CartIconWithBadge(), // Notre nouvelle icône de panier
        ),
      ],
      automaticallyImplyLeading: false, // Empêche le bouton "retour" automatique
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
