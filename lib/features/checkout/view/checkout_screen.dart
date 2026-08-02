import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/custom_button.dart';
import '../../cart/bloc/cart_bloc.dart';

/// Checkout screen showing order summary, mock address/payment, and place order.
class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartBloc, CartState>(
      builder: (context, cartState) {
        return Scaffold(
          appBar: AppBar(title: const Text('Checkout')),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SectionHeader(title: 'Delivery Address'),
                const SizedBox(height: 10),
                _AddressCard(),
                const SizedBox(height: 20),

                _SectionHeader(title: 'Payment Method'),
                const SizedBox(height: 10),
                _PaymentCard(),
                const SizedBox(height: 20),

                _SectionHeader(title: 'Order Summary'),
                const SizedBox(height: 10),
                _OrderSummaryCard(cartState: cartState),
                const SizedBox(height: 20),

                _SectionHeader(title: 'Price Details'),
                const SizedBox(height: 10),
                _PriceBreakdownCard(cartState: cartState),
                const SizedBox(height: 100),
              ],
            ),
          ),
          bottomNavigationBar: _PlaceOrderBar(cartState: cartState),
        );
      },
    );
  }
}

// ── Components ────────────────────────────────────────────

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
    );
  }
}

class _AddressCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.location_on, color: AppColors.primary, size: 22),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Rahul Sharma',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '42, MG Road, Koramangala\nBengaluru, Karnataka 560034\n+91 98765 43210',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            TextButton(
              onPressed: null,
              child: const Text('Change'),
            ),
          ],
        ),
      ),
    );
  }
}

class _PaymentCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          children: [
            _PaymentOption(
              icon: Icons.credit_card,
              label: 'Credit / Debit Card',
              subtitle: '•••• •••• •••• 4242',
              isSelected: true,
            ),
            const Divider(),
            _PaymentOption(
              icon: Icons.account_balance_wallet_outlined,
              label: 'UPI',
              subtitle: 'rahul@ybl',
              isSelected: false,
            ),
            const Divider(),
            _PaymentOption(
              icon: Icons.money,
              label: 'Cash on Delivery',
              subtitle: 'Pay when delivered',
              isSelected: false,
            ),
          ],
        ),
      ),
    );
  }
}

class _PaymentOption extends StatelessWidget {
  const _PaymentOption({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.isSelected,
  });

  final IconData icon;
  final String label;
  final String subtitle;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon,
              size: 22,
              color: isSelected ? AppColors.primary : AppColors.subtextLight),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontWeight:
                              isSelected ? FontWeight.w600 : FontWeight.normal,
                        )),
                Text(subtitle,
                    style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
          ),
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected ? AppColors.primary : AppColors.subtextLight,
                width: 2,
              ),
              color: isSelected ? AppColors.primary : Colors.transparent,
            ),
            child: isSelected
                ? const Icon(Icons.check, color: Colors.white, size: 14)
                : null,
          ),
        ],
      ),
    );
  }
}

class _OrderSummaryCard extends StatelessWidget {
  const _OrderSummaryCard({required this.cartState});
  final CartState cartState;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: cartState.items.map((item) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      item.product.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '×${item.quantity}',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    '${AppConstants.currencySymbol}${item.totalInr.toStringAsFixed(0)}',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class _PriceBreakdownCard extends StatelessWidget {
  const _PriceBreakdownCard({required this.cartState});
  final CartState cartState;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _Row('Subtotal', '${AppConstants.currencySymbol}${cartState.subtotal.toStringAsFixed(0)}', textTheme),
            const SizedBox(height: 6),
            _Row(
              'Tax (5%)',
              '${AppConstants.currencySymbol}${cartState.estimatedTax.toStringAsFixed(0)}',
              textTheme,
            ),
            const SizedBox(height: 6),
            _Row(
              'Delivery',
              cartState.deliveryFee == 0
                  ? 'FREE'
                  : '${AppConstants.currencySymbol}${cartState.deliveryFee.toStringAsFixed(0)}',
              textTheme,
              valueColor: cartState.deliveryFee == 0 ? AppColors.success : null,
            ),
            const Divider(height: 16),
            _Row(
              'Grand Total',
              '${AppConstants.currencySymbol}${cartState.grandTotal.toStringAsFixed(0)}',
              textTheme,
              isTotal: true,
            ),
          ],
        ),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row(this.label, this.value, this.textTheme,
      {this.isTotal = false, this.valueColor});

  final String label;
  final String value;
  final TextTheme textTheme;
  final bool isTotal;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: isTotal
              ? textTheme.titleMedium
              : textTheme.bodyLarge?.copyWith(color: AppColors.subtextLight),
        ),
        Text(
          value,
          style: isTotal
              ? textTheme.titleMedium?.copyWith(color: AppColors.primary)
              : textTheme.bodyLarge?.copyWith(
                  color: valueColor,
                  fontWeight: FontWeight.w600,
                ),
        ),
      ],
    );
  }
}

// ── Place Order Bar ───────────────────────────────────────

class _PlaceOrderBar extends StatelessWidget {
  const _PlaceOrderBar({required this.cartState});
  final CartState cartState;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
          20, 12, 20, MediaQuery.of(context).padding.bottom + 12),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total Payable', style: Theme.of(context).textTheme.titleMedium),
              Text(
                '${AppConstants.currencySymbol}${cartState.grandTotal.toStringAsFixed(0)}',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w800,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          PrimaryButton(
            label: 'Place Order',
            icon: Icons.check_circle_outline,
            onPressed: () {
              context.read<CartBloc>().add(const CartCleared());
              context.go('/order-success');
            },
          ),
        ],
      ),
    );
  }
}
