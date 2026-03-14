// lib/core/services/navigation_service.dart
import 'package:flutter/material.dart';

class NavigationService {
  // A GlobalKey allows us to access the NavigatorState from anywhere.
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  // A helper function to get the current context of the navigator.
  static BuildContext get currentContext => navigatorKey.currentContext!;
}


