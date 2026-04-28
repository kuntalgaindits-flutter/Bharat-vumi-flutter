class OrderModel {
  final String id;
  final String orderNumber;
  final List<OrderItemModel> items;
  final double subtotal;
  final double delivery;
  final double discount;
  final double total;
  final OrderStatus status;
  final String deliveryAddress;
  final String paymentMethod;
  final DateTime placedAt;
  final DateTime? deliveredAt;

  const OrderModel({
    required this.id,
    required this.orderNumber,
    required this.items,
    required this.subtotal,
    required this.delivery,
    required this.discount,
    required this.total,
    required this.status,
    required this.deliveryAddress,
    required this.paymentMethod,
    required this.placedAt,
    this.deliveredAt,
  });

  OrderModel copyWith({
    String? id,
    String? orderNumber,
    List<OrderItemModel>? items,
    double? subtotal,
    double? delivery,
    double? discount,
    double? total,
    OrderStatus? status,
    String? deliveryAddress,
    String? paymentMethod,
    DateTime? placedAt,
    DateTime? deliveredAt,
  }) {
    return OrderModel(
      id: id ?? this.id,
      orderNumber: orderNumber ?? this.orderNumber,
      items: items ?? this.items,
      subtotal: subtotal ?? this.subtotal,
      delivery: delivery ?? this.delivery,
      discount: discount ?? this.discount,
      total: total ?? this.total,
      status: status ?? this.status,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      placedAt: placedAt ?? this.placedAt,
      deliveredAt: deliveredAt ?? this.deliveredAt,
    );
  }
}

class OrderItemModel {
  final String productId;
  final String name;
  final String image;
  final double price;
  final int quantity;

  const OrderItemModel({
    required this.productId,
    required this.name,
    required this.image,
    required this.price,
    required this.quantity,
  });
}

enum OrderStatus {
  placed,
  pickedUp,
  delivered,
}

extension OrderStatusExtension on OrderStatus {
  String get label {
    switch (this) {
      case OrderStatus.placed:
        return 'Placed';
      case OrderStatus.pickedUp:
        return 'Picked Up';
      case OrderStatus.delivered:
        return 'Delivered';
    }
  }

  int get stepIndex {
    switch (this) {
      case OrderStatus.placed:
        return 0;
      case OrderStatus.pickedUp:
        return 1;
      case OrderStatus.delivered:
        return 2;
    }
  }
}
