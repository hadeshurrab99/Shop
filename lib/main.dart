// lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import 'core/di/service_locator.dart';
// ADDED: Import the new navigation service
import 'core/services/navigation_service.dart';
import 'features/cart/model/cart_model.dart';
import 'features/favorites/viewmodel/favorite_viewmodel.dart';
import 'features/main/view/main_page.dart';
import 'features/product_listing/viewmodel/product_viewmodel.dart';
import 'features/splash/animated_splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);
  setupLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => locator<ProductViewModel>()..fetchProducts(),
        ),
        ChangeNotifierProvider(
          create: (_) => CartModel(),
        ),
        ChangeNotifierProvider(
          create: (_) => FavoriteViewModel(),
        ),
      ],
      child: MaterialApp(
        // UPDATED: Assign the navigatorKey from our service
        navigatorKey: NavigationService.navigatorKey,
        title: 'Irma Shop',
        theme: ThemeData(
          primarySwatch: Colors.orange,
          visualDensity: VisualDensity.adaptivePlatformDensity,
          scaffoldBackgroundColor: Colors.grey.shade200,
          appBarTheme: const AppBarTheme(
            foregroundColor: Colors.black87,
            titleTextStyle: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ),
        home: const AnimatedSplashScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
