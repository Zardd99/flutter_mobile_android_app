import '../../../core/models/menu_item.dart';
import '../../../core/models/category.dart';
import 'menu_service.dart';

class MenuManager {
  final MenuService _menuService = MenuService();

  Future<List<MenuItem>> fetchMenuItems() async {
    return await _menuService.getMenuItems();
  }

  Future<List<Category>> fetchCategories() async {
    return await _menuService.getCategories();
  }
}
