// lib/core/services/main_page_navigator.dart
import 'package:flutter/material.dart';
import 'package:irma_shop_2025start/features/main/view/main_page.dart';

class MainPageNavigator {
  // A GlobalKey allows us to access the MainPage's state from anywhere.
  static final GlobalKey<MainPageState> mainPageKey = GlobalKey<MainPageState>();

  // A helper function to command the MainPage to switch to the home tab (index 0).
  static void goHome() {
    mainPageKey.currentState?.navigateToTab(0);
  }
}
