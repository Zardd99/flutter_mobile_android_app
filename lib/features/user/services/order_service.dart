import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../core/constants/api_constants.dart';
import '../../../core/models/order.dart';

class OrderService {
  final http.Client _client = http.Client();

  Future<Order> placeOrder(Order order) async {
    final response = await _client.post(
      Uri.parse('$baseUrl/orders'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(order.toJson()),
    );

    if (response.statusCode == 201) {
      final data = jsonDecode(response.body);
      return Order.fromJson(data);
    } else {
      throw Exception('Failed to place order: ${response.body}');
    }
  }

  Future<List<Order>> getOrders(String userId) async {
    final response = await _client.get(
      Uri.parse('$baseUrl/orders?customer=$userId'),
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => Order.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load orders');
    }
  }
}
