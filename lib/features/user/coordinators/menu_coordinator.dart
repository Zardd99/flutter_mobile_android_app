import 'package:flutter/material.dart';

class MenuCoordinator {
  final BuildContext context;

  MenuCoordinator(this.context);

  void navigateToMenuItemDetail(String menuItemId) {
    // Navigate to menu item detail
    Navigator.of(context).pushNamed('/menu/$menuItemId');
  }

  void navigateToCart() {
    Navigator.of(context).pushNamed('/cart');
  }
}
