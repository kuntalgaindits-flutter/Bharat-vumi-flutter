import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bharat_bhumi/features/order_module/model/order_model.dart';

class OrderNotifier extends Notifier<List<OrderModel>> {
  @override
  List<OrderModel> build() {
    return _dummyOrders;
  }

  void updateStatus(String orderId, OrderStatus status) {
    state = [
      for (final order in state)
        if (order.id == orderId)
          order.copyWith(
            status: status,
            deliveredAt: status == OrderStatus.delivered ? DateTime.now() : null,
          )
        else
          order,
    ];
  }
}

final orderProvider = NotifierProvider<OrderNotifier, List<OrderModel>>(
  OrderNotifier.new,
);

final orderByIdProvider = Provider.family<OrderModel?, String>((ref, id) {
  final orders = ref.watch(orderProvider);
  try {
    return orders.firstWhere((o) => o.id == id);
  } catch (_) {
    return null;
  }
});

final _dummyOrders = [
  OrderModel(
    id: 'ord001',
    orderNumber: '#BB-10234',
    items: [
      const OrderItemModel(
        productId: 'prod001',
        name: 'Monstera Adansonii',
        image: 'assets/temp/temp-1.png',
        price: 1200,
        quantity: 1,
      ),
      const OrderItemModel(
        productId: 'prod003',
        name: 'Aloe Vera',
        image: 'assets/temp/temp-3.png',
        price: 500,
        quantity: 2,
      ),
    ],
    subtotal: 2200,
    delivery: 0,
    discount: 220,
    total: 1980,
    status: OrderStatus.pickedUp,
    deliveryAddress: '42, Green Valley Colony, Bengaluru - 560001',
    paymentMethod: 'UPI',
    placedAt: DateTime.now().subtract(const Duration(days: 1)),
  ),
  OrderModel(
    id: 'ord002',
    orderNumber: '#BB-10230',
    items: [
      const OrderItemModel(
        productId: 'prod005',
        name: 'Peace Lily',
        image: 'assets/temp/temp-2.png',
        price: 950,
        quantity: 1,
      ),
      const OrderItemModel(
        productId: 'prod008',
        name: 'Rubber Plant',
        image: 'assets/temp/temp-2.png',
        price: 1100,
        quantity: 1,
      ),
    ],
    subtotal: 2050,
    delivery: 49,
    discount: 0,
    total: 2099,
    status: OrderStatus.placed,
    deliveryAddress: '42, Green Valley Colony, Bengaluru - 560001',
    paymentMethod: 'Credit Card',
    placedAt: DateTime.now().subtract(const Duration(hours: 6)),
  ),
  OrderModel(
    id: 'ord003',
    orderNumber: '#BB-10215',
    items: [
      const OrderItemModel(
        productId: 'prod009',
        name: 'Spider Plant',
        image: 'assets/temp/temp-3.png',
        price: 450,
        quantity: 3,
      ),
    ],
    subtotal: 1350,
    delivery: 0,
    discount: 135,
    total: 1215,
    status: OrderStatus.delivered,
    deliveryAddress: '42, Green Valley Colony, Bengaluru - 560001',
    paymentMethod: 'Cash on Delivery',
    placedAt: DateTime.now().subtract(const Duration(days: 5)),
    deliveredAt: DateTime.now().subtract(const Duration(days: 2)),
  ),
];
