class Order {
  final String id;
  final List<OrderItem> items;
  final double totalAmount;
  final String status;
  final String customerId;
  final int? tableNumber;
  final String orderType;
  final DateTime orderDate;
  final DateTime createdAt;
  final DateTime updatedAt;

  Order({
    required this.id,
    required this.items,
    required this.totalAmount,
    required this.status,
    required this.customerId,
    this.tableNumber,
    required this.orderType,
    required this.orderDate,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['_id'] ?? json['id'],
      items: (json['items'] as List).map((e) => OrderItem.fromJson(e)).toList(),
      totalAmount: json['totalAmount'].toDouble(),
      status: json['status'],
      customerId: json['customer'],
      tableNumber: json['tableNumber'],
      orderType: json['orderType'],
      orderDate: DateTime.parse(json['orderDate']),
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'items': items.map((e) => e.toJson()).toList(),
      'totalAmount': totalAmount,
      'status': status,
      'customer': customerId,
      'tableNumber': tableNumber,
      'orderType': orderType,
      'orderDate': orderDate.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}

class OrderItem {
  final String menuItemId;
  final int quantity;
  final String? specialInstructions;
  final double price;

  OrderItem({
    required this.menuItemId,
    required this.quantity,
    this.specialInstructions,
    required this.price,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      menuItemId: json['menuItem'],
      quantity: json['quantity'],
      specialInstructions: json['specialInstructions'],
      price: json['price'].toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'menuItem': menuItemId,
      'quantity': quantity,
      'specialInstructions': specialInstructions,
      'price': price,
    };
  }
}
