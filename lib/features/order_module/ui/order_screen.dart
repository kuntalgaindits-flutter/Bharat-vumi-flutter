import 'package:bharat_bhumi/core/constants/app_colors.dart';
import 'package:bharat_bhumi/features/order_module/model/order_model.dart';
import 'package:bharat_bhumi/features/order_module/provider/order_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ionicons/ionicons.dart';
import 'package:intl/intl.dart';

class OrderScreen extends ConsumerWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final orders = ref.watch(orderProvider);

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.darkScaffoldBackground
          : AppColors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: isDark ? AppColors.darkSurface1 : AppColors.white,
        surfaceTintColor: isDark ? AppColors.darkSurface1 : AppColors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: isDark
                ? AppColors.darkSecondaryText
                : const Color(0xff435B71),
            size: 24,
          ),
        ),
        title: Text(
          'My Orders',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: isDark ? AppColors.darkPrimaryText : const Color(0xff002140),
          ),
        ),
        centerTitle: true,
      ),
      body: orders.isEmpty
          ? const _EmptyOrders()
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: orders.length,
              itemBuilder: (context, index) => _OrderCard(order: orders[index]),
            ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// EMPTY STATE
// ─────────────────────────────────────────────────────────────────────────────

class _EmptyOrders extends StatelessWidget {
  const _EmptyOrders();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeGreen = isDark ? AppColors.leafGreenDark : AppColors.leafGreen;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: activeGreen.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(Ionicons.receipt_outline, size: 48, color: activeGreen),
          ),
          const SizedBox(height: 20),
          Text(
            'No orders yet',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isDark
                  ? AppColors.darkPrimaryText
                  : const Color(0xff002140),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Start shopping to see your orders here',
            style: TextStyle(
              fontSize: 14,
              color: isDark
                  ? AppColors.darkSecondaryText
                  : const Color(0xff435B71),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// ORDER CARD
// ─────────────────────────────────────────────────────────────────────────────

class _OrderCard extends StatelessWidget {
  final OrderModel order;
  const _OrderCard({required this.order});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardBg = isDark ? AppColors.darkSurface2 : AppColors.white;
    final cardBorder = isDark
        ? AppColors.darkBorder
        : AppColors.leafGreen.withOpacity(0.1);
    final dividerColor = isDark ? AppColors.darkDivider : AppColors.gray3;
    final activeGreen = isDark ? AppColors.leafGreenDark : AppColors.leafGreen;
    final numberBg = activeGreen.withOpacity(0.12);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: cardBorder, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Header ──────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: numberBg,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    order.orderNumber,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: activeGreen,
                    ),
                  ),
                ),
                const Spacer(),
                _StatusBadge(status: order.status),
              ],
            ),
          ),
          Divider(height: 1, thickness: 1, color: dividerColor),

          // ── Order items ──────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ...order.items.map((item) => _OrderItemRow(item: item)),
                const SizedBox(height: 12),
                Divider(color: dividerColor, thickness: 1),
                const SizedBox(height: 12),
                _PriceSummaryRow(order: order),
              ],
            ),
          ),
          Divider(height: 1, thickness: 1, color: dividerColor),

          // ── Delivery address ─────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.all(16),
            child: _InfoRow(
              icon: Ionicons.location_outline,
              label: 'Delivery Address',
              value: order.deliveryAddress,
            ),
          ),
          Divider(height: 1, thickness: 1, color: dividerColor),

          // ── Payment method ───────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.all(16),
            child: _InfoRow(
              icon: Ionicons.wallet_outline,
              label: 'Payment Method',
              value: order.paymentMethod,
            ),
          ),

          // ── Tracker ──────────────────────────────────────────────────
          if (order.status != OrderStatus.delivered)
            _OrderTracker(order: order),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// STATUS BADGE
// ─────────────────────────────────────────────────────────────────────────────

class _StatusBadge extends StatelessWidget {
  final OrderStatus status;
  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    Color bgColor;
    Color textColor;
    IconData icon;

    switch (status) {
      case OrderStatus.placed:
        textColor = isDark ? AppColors.darkWarning : AppColors.sunYellow;
        bgColor = textColor.withOpacity(0.15);
        icon = Ionicons.time_outline;
        break;
      case OrderStatus.pickedUp:
        textColor = isDark ? AppColors.darkInfo : AppColors.info;
        bgColor = textColor.withOpacity(0.15);
        icon = Ionicons.rocket_outline;
        break;
      case OrderStatus.delivered:
        textColor = isDark ? AppColors.leafGreenDark : AppColors.leafGreen;
        bgColor = textColor.withOpacity(0.15);
        icon = Ionicons.checkmark_circle;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: textColor),
          const SizedBox(width: 4),
          Text(
            status.label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// ORDER ITEM ROW
// ─────────────────────────────────────────────────────────────────────────────

class _OrderItemRow extends StatelessWidget {
  final OrderItemModel item;
  const _OrderItemRow({required this.item});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final imageBg = isDark
        ? AppColors.darkSurface3
        : AppColors.cardBackgroundLight;
    final activeGreen = isDark ? AppColors.leafGreenDark : AppColors.leafGreen;
    final titleColor = isDark
        ? AppColors.darkPrimaryText
        : const Color(0xff002140);
    final subtitleColor = isDark
        ? AppColors.darkSecondaryText
        : const Color(0xff435B71);

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: imageBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                item.image,
                fit: BoxFit.cover,
                color: isDark ? Colors.white.withOpacity(0.88) : null,
                colorBlendMode: isDark ? BlendMode.modulate : null,
                errorBuilder: (_, __, ___) =>
                    Icon(Icons.local_florist, color: activeGreen, size: 24),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: titleColor,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  'Qty: ${item.quantity}',
                  style: TextStyle(fontSize: 12, color: subtitleColor),
                ),
              ],
            ),
          ),
          Text(
            '₹${(item.price * item.quantity).toStringAsFixed(0)}',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: titleColor,
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// PRICE SUMMARY ROW
// ─────────────────────────────────────────────────────────────────────────────

class _PriceSummaryRow extends StatelessWidget {
  final OrderModel order;
  const _PriceSummaryRow({required this.order});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeGreen = isDark ? AppColors.leafGreenDark : AppColors.leafGreen;
    final subtitleColor = isDark
        ? AppColors.darkSecondaryText
        : const Color(0xff435B71);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          '${order.items.length} Item${order.items.length > 1 ? 's' : ''}',
          style: TextStyle(fontSize: 13, color: subtitleColor),
        ),
        Text(
          '₹${order.total.toStringAsFixed(0)}',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: activeGreen,
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// INFO ROW
// ─────────────────────────────────────────────────────────────────────────────

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeGreen = isDark ? AppColors.leafGreenDark : AppColors.leafGreen;
    final iconBg = activeGreen.withOpacity(0.08);
    final labelColor = isDark
        ? AppColors.darkSecondaryText
        : const Color(0xff435B71);
    final valueColor = isDark
        ? AppColors.darkPrimaryText
        : const Color(0xff002140);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: iconBg,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 18, color: activeGreen),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: TextStyle(fontSize: 11, color: labelColor)),
              const SizedBox(height: 2),
              Text(
                value,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: valueColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// ORDER TRACKER
// ─────────────────────────────────────────────────────────────────────────────

class _OrderTracker extends StatelessWidget {
  final OrderModel order;
  const _OrderTracker({required this.order});

  String _formatDate(DateTime date) => DateFormat('MMM d').format(date);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final currentStep = order.status.stepIndex;
    final activeGreen = isDark ? AppColors.leafGreenDark : AppColors.leafGreen;
    final trackerBg = isDark
        ? AppColors.darkSurface1
        : AppColors.leafGreen.withOpacity(0.04);
    final titleColor = isDark
        ? AppColors.darkPrimaryText
        : const Color(0xff002140);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: trackerBg,
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(20)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Track Order',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: titleColor,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _TrackerStep(
                icon: Ionicons.checkmark_circle,
                label: 'Placed',
                date: _formatDate(order.placedAt),
                isCompleted: currentStep >= 0,
                isActive: currentStep == 0,
                activeGreen: activeGreen,
                isDark: isDark,
              ),
              _TrackerLine(isCompleted: currentStep >= 1, isDark: isDark),
              _TrackerStep(
                icon: Ionicons.rocket,
                label: 'Picked Up',
                date: order.status == OrderStatus.placed
                    ? 'Est. ${_formatDate(order.placedAt.add(const Duration(days: 2)))}'
                    : _formatDate(order.deliveredAt ?? DateTime.now()),
                isCompleted: currentStep >= 1,
                isActive: currentStep == 1,
                activeGreen: activeGreen,
                isDark: isDark,
              ),
              _TrackerLine(isCompleted: currentStep >= 2, isDark: isDark),
              _TrackerStep(
                icon: Ionicons.home_outline,
                label: 'Delivered',
                date: order.status == OrderStatus.delivered
                    ? _formatDate(order.deliveredAt ?? DateTime.now())
                    : 'Est. ${_formatDate(order.placedAt.add(const Duration(days: 4)))}',
                isCompleted: currentStep >= 2,
                isActive: currentStep == 2,
                activeGreen: activeGreen,
                isDark: isDark,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// TRACKER STEP
// ─────────────────────────────────────────────────────────────────────────────

class _TrackerStep extends StatelessWidget {
  final IconData icon;
  final String label;
  final String date;
  final bool isCompleted;
  final bool isActive;
  final Color activeGreen;
  final bool isDark;

  const _TrackerStep({
    required this.icon,
    required this.label,
    required this.date,
    required this.isCompleted,
    required this.isActive,
    required this.activeGreen,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final inactiveBg = isDark ? AppColors.darkSurface3 : AppColors.gray3;
    final inactiveIcon = isDark ? AppColors.darkDisabledText : Colors.grey;
    final activeLabel = isDark
        ? AppColors.darkPrimaryText
        : const Color(0xff002140);
    final inactiveLabel = isDark
        ? AppColors.darkDisabledText
        : const Color(0xff9E9E9E);
    final activeDate = isDark
        ? AppColors.darkSecondaryText
        : const Color(0xff435B71);
    final inactiveDate = isDark
        ? AppColors.darkDisabledText
        : const Color(0xffBDBDBD);

    return Expanded(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: isCompleted
                  ? activeGreen
                  : isActive
                  ? activeGreen.withOpacity(0.3)
                  : inactiveBg,
              shape: BoxShape.circle,
              boxShadow: isActive
                  ? [
                      BoxShadow(
                        color: activeGreen.withOpacity(0.35),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ]
                  : null,
            ),
            child: Icon(
              icon,
              size: 18,
              color: isCompleted || isActive ? Colors.white : inactiveIcon,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: isCompleted || isActive ? activeLabel : inactiveLabel,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 2),
          Text(
            date,
            style: TextStyle(
              fontSize: 10,
              color: isCompleted || isActive ? activeDate : inactiveDate,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// TRACKER LINE
// ─────────────────────────────────────────────────────────────────────────────

class _TrackerLine extends StatelessWidget {
  final bool isCompleted;
  final bool isDark;
  const _TrackerLine({required this.isCompleted, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final activeGreen = isDark ? AppColors.leafGreenDark : AppColors.leafGreen;
    final inactiveColor = isDark ? AppColors.darkSurface3 : AppColors.gray3;

    return Expanded(
      child: Container(
        height: 3,
        margin: const EdgeInsets.only(bottom: 24),
        decoration: BoxDecoration(
          color: isCompleted ? activeGreen : inactiveColor,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }
}
