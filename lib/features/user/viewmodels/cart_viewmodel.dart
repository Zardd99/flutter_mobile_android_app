import 'package:flutter/material.dart';
import '../../../core/models/order.dart';

class CartViewModel extends ChangeNotifier {
  final List<OrderItem> _items = [];

  List<OrderItem> get items => List.unmodifiable(_items);

  double get totalAmount =>
      _items.fold(0, (sum, item) => sum + (item.price * item.quantity));

  int get itemCount => _items.length;

  void addItem(OrderItem item) {
    final existingIndex = _items.indexWhere(
      (i) => i.menuItemId == item.menuItemId,
    );

    if (existingIndex >= 0) {
      _items[existingIndex] = OrderItem(
        menuItemId: item.menuItemId,
        quantity: _items[existingIndex].quantity + item.quantity,
        specialInstructions: item.specialInstructions,
        price: item.price,
      );
    } else {
      _items.add(item);
    }
    notifyListeners();
  }

  void updateQuantity(String menuItemId, int newQuantity) {
    if (newQuantity <= 0) {
      removeItem(menuItemId);
      return;
    }

    final index = _items.indexWhere((item) => item.menuItemId == menuItemId);
    if (index >= 0) {
      _items[index] = OrderItem(
        menuItemId: menuItemId,
        quantity: newQuantity,
        specialInstructions: _items[index].specialInstructions,
        price: _items[index].price,
      );
      notifyListeners();
    }
  }

  void removeItem(String menuItemId) {
    _items.removeWhere((item) => item.menuItemId == menuItemId);
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  bool containsItem(String menuItemId) {
    return _items.any((item) => item.menuItemId == menuItemId);
  }

  int getItemQuantity(String menuItemId) {
    final item = _items.firstWhere(
      (item) => item.menuItemId == menuItemId,
      orElse: () => OrderItem(menuItemId: '', quantity: 0, price: 0),
    );
    return item.quantity;
  }
}
