import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Address Model
// ─────────────────────────────────────────────────────────────────────────────

class AddressModel {
  final String id;
  final String name;
  final String phone;
  final String address;
  final String city;
  final String pincode;
  final bool isDefault;

  const AddressModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.address,
    required this.city,
    required this.pincode,
    this.isDefault = false,
  });

  String get fullAddress => '$address, $city - $pincode';
}

// ─────────────────────────────────────────────────────────────────────────────
// Delivery Option Model
// ─────────────────────────────────────────────────────────────────────────────

class DeliveryOptionModel {
  final String id;
  final String title;
  final String subtitle;
  final double price;
  final Duration duration;

  const DeliveryOptionModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.duration,
  });

  String get priceLabel => price == 0 ? 'FREE' : '₹${price.toStringAsFixed(0)}';
}

// ─────────────────────────────────────────────────────────────────────────────
// Payment Method Model
// ─────────────────────────────────────────────────────────────────────────────

class PaymentMethodModel {
  final String id;
  final String name;
  final String icon;
  final bool isDefault;

  const PaymentMethodModel({
    required this.id,
    required this.name,
    required this.icon,
    this.isDefault = false,
  });
}

// ─────────────────────────────────────────────────────────────────────────────
// Checkout State
// ─────────────────────────────────────────────────────────────────────────────

class CheckoutState {
  final AddressModel? selectedAddress;
  final DeliveryOptionModel? selectedDelivery;
  final PaymentMethodModel? selectedPayment;
  final String? couponCode;
  final double discountPercent;

  const CheckoutState({
    this.selectedAddress,
    this.selectedDelivery,
    this.selectedPayment,
    this.couponCode,
    this.discountPercent = 10,
  });

  CheckoutState copyWith({
    AddressModel? selectedAddress,
    DeliveryOptionModel? selectedDelivery,
    PaymentMethodModel? selectedPayment,
    String? couponCode,
    double? discountPercent,
  }) {
    return CheckoutState(
      selectedAddress: selectedAddress ?? this.selectedAddress,
      selectedDelivery: selectedDelivery ?? this.selectedDelivery,
      selectedPayment: selectedPayment ?? this.selectedPayment,
      couponCode: couponCode ?? this.couponCode,
      discountPercent: discountPercent ?? this.discountPercent,
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Checkout Notifier
// ─────────────────────────────────────────────────────────────────────────────

class CheckoutNotifier extends StateNotifier<CheckoutState> {
  CheckoutNotifier()
    : super(
        const CheckoutState(
          selectedAddress: _defaultAddress,
          selectedDelivery: _defaultDelivery,
          selectedPayment: _defaultPayment,
        ),
      );

  static const _defaultAddress = AddressModel(
    id: 'addr001',
    name: 'Rahul Sharma',
    phone: '+91 98765 43210',
    address: '42, Green Valley Colony',
    city: 'Bengaluru',
    pincode: '560001',
    isDefault: true,
  );

  static const _defaultDelivery = DeliveryOptionModel(
    id: 'del001',
    title: 'Standard Delivery',
    subtitle: 'Get it by Mar 25 - Mar 27',
    price: 0,
    duration: Duration(days: 3),
  );

  static const _defaultPayment = PaymentMethodModel(
    id: 'pay001',
    name: 'UPI',
    icon: 'upi',
    isDefault: true,
  );

  void selectAddress(AddressModel address) {
    state = state.copyWith(selectedAddress: address);
  }

  void selectDelivery(DeliveryOptionModel delivery) {
    state = state.copyWith(selectedDelivery: delivery);
  }

  void selectPayment(PaymentMethodModel payment) {
    state = state.copyWith(selectedPayment: payment);
  }

  void applyCoupon(String code) {
    state = state.copyWith(couponCode: code);
  }

  void removeCoupon() {
    state = CheckoutState(
      selectedAddress: state.selectedAddress,
      selectedDelivery: state.selectedDelivery,
      selectedPayment: state.selectedPayment,
      couponCode: null,
      discountPercent: state.discountPercent,
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Providers
// ─────────────────────────────────────────────────────────────────────────────

final checkoutProvider = StateNotifierProvider<CheckoutNotifier, CheckoutState>(
  (ref) {
    return CheckoutNotifier();
  },
);

// ─────────────────────────────────────────────────────────────────────────────
// Static Data Providers
// ─────────────────────────────────────────────────────────────────────────────

final addressListProvider = Provider<List<AddressModel>>((ref) {
  return [
    const AddressModel(
      id: 'addr001',
      name: 'Rahul Sharma',
      phone: '+91 98765 43210',
      address: '42, Green Valley Colony',
      city: 'Bengaluru',
      pincode: '560001',
      isDefault: true,
    ),
    const AddressModel(
      id: 'addr002',
      name: 'Priya Patel',
      phone: '+91 87654 32109',
      address: '15, MG Road Block B',
      city: 'Mumbai',
      pincode: '400001',
    ),
    const AddressModel(
      id: 'addr003',
      name: 'Amit Kumar',
      phone: '+91 76543 21098',
      address: '88, Sector 15',
      city: 'Gurugram',
      pincode: '122001',
    ),
  ];
});

final deliveryOptionsProvider = Provider<List<DeliveryOptionModel>>((ref) {
  return [
    const DeliveryOptionModel(
      id: 'del001',
      title: 'Standard Delivery',
      subtitle: 'Get it by Mar 25 - Mar 27',
      price: 0,
      duration: Duration(days: 3),
    ),
    const DeliveryOptionModel(
      id: 'del002',
      title: 'Express Delivery',
      subtitle: 'Get it by Mar 22 - Mar 23',
      price: 49,
      duration: Duration(days: 1),
    ),
    const DeliveryOptionModel(
      id: 'del003',
      title: 'Priority Delivery',
      subtitle: 'Get it by Mar 21 (Today)',
      price: 99,
      duration: Duration(hours: 6),
    ),
  ];
});

final paymentMethodsProvider = Provider<List<PaymentMethodModel>>((ref) {
  return const [
    PaymentMethodModel(id: 'pay001', name: 'UPI', icon: 'upi'),
    PaymentMethodModel(id: 'pay002', name: 'Credit Card', icon: 'card'),
    PaymentMethodModel(id: 'pay003', name: 'Debit Card', icon: 'card'),
    PaymentMethodModel(id: 'pay004', name: 'Net Banking', icon: 'bank'),
    PaymentMethodModel(id: 'pay005', name: 'Cash on Delivery', icon: 'cod'),
  ];
});
