import 'package:flutter/material.dart';
import '../../../core/models/menu_item.dart';
import '../../../core/models/category.dart';
import '../services/menu_manager.dart';

class MenuViewModel extends ChangeNotifier {
  final MenuManager _menuManager = MenuManager();

  List<MenuItem> _menuItems = [];
  List<Category> _categories = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<MenuItem> get menuItems => _menuItems;
  List<Category> get categories => _categories;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> loadMenu() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      print('Loading menu data...');
      final menuItems = await _menuManager.fetchMenuItems();
      final categories = await _menuManager.fetchCategories();

      _menuItems = menuItems;
      _categories = categories;

      print(
        'Menu loaded successfully: ${menuItems.length} items, ${categories.length} categories',
      );

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      print('Error loading menu: $e');
      _errorMessage = _formatErrorMessage(e);
      _isLoading = false;
      notifyListeners();
    }
  }

  String _formatErrorMessage(dynamic error) {
    final errorString = error.toString();

    if (errorString.contains('Failed host lookup')) {
      return 'Unable to connect to server. Please check your internet connection.';
    } else if (errorString.contains('Connection refused')) {
      return 'Server is not reachable. Please try again later.';
    } else if (errorString.contains('Invalid JSON')) {
      return 'Server returned an invalid response. Please check server configuration.';
    } else if (errorString.contains('401') || errorString.contains('403')) {
      return 'Authentication required. Please log in again.';
    } else if (errorString.contains('404')) {
      return 'Menu data not found on server.';
    } else if (errorString.contains('500')) {
      return 'Server error occurred. Please try again later.';
    } else if (errorString.contains('timed out')) {
      return 'Request timed out. Please check your connection.';
    } else {
      return 'Error loading menu: $error';
    }
  }
}
