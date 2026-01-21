import '../../../core/models/order.dart';
import '../../../core/models/user.dart';
import 'order_service.dart';

class OrderManager {
  final OrderService _orderService = OrderService();

  Future<Order> placeOrder(
    List<OrderItem> items,
    User user, {
    int? tableNumber,
    String orderType = 'dine-in',
  }) async {
    final order = Order(
      id: '', // Will be set by backend
      items: items,
      totalAmount: items.fold(
        0,
        (sum, item) => sum + (item.price * item.quantity),
      ),
      status: 'pending',
      customerId: user.id,
      tableNumber: tableNumber,
      orderType: orderType,
      orderDate: DateTime.now(),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    return await _orderService.placeOrder(order);
  }

  Future<List<Order>> fetchUserOrders(String userId) async {
    return await _orderService.getOrders(userId);
  }
}
