// lib/features/main/view/main_page.dart
import 'package:flutter/material.dart';
import 'package:irma_shop_2025start/features/cart/view/cart_screen.dart';
// ADDED: Import the new FavoritesScreen.
import 'package:irma_shop_2025start/features/favorites/view/favorites_screen.dart';
import 'package:irma_shop_2025start/features/main/widgets/custom_app_bar.dart';
import 'package:irma_shop_2025start/features/product_listing/view/home_screen.dart';
import 'package:irma_shop_2025start/features/profile/view/profile_screen.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  MainPageState createState() => MainPageState();
}

class MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  // UPDATED: Add FavoritesScreen to the list of pages.
  static const List<Widget> _pages = <Widget>[
    HomeScreen(),
    FavoritesScreen(), // <-- New page added here at index 1
    CartScreen(),
    ProfileScreen(),
  ];

  // UPDATED: Add a corresponding title for the new page.
  static const List<String> _pageTitles = <String>[
    'Irma Shop',
    'Your Favorites', // <-- New title added here
    'Your Cart',
    'Profile',
  ];

  void navigateToTab(int index) {
    if (index >= 0 && index < _pages.length) {
      setState(() {
        _selectedIndex = index;
      });
    }
  }

  void _onBottomNavBarTapped(int index) {
    navigateToTab(index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: _pageTitles[_selectedIndex],
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      // UPDATED: Add the new item to the BottomNavigationBar.
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onBottomNavBarTapped,
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
        // ADDED: This ensures the bar displays correctly with 4+ items.
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          // ADDED: The new navigation item for "Favorites".
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_outline),
            activeIcon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            activeIcon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
