import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/empty_state_widget.dart';
import '../bloc/cart_bloc.dart';
import '../widgets/cart_item_tile.dart';

/// Cart screen showing all cart items, pricing summary, and checkout button.
class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cart'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        actions: [
          BlocBuilder<CartBloc, CartState>(
            builder: (context, state) {
              if (state.isEmpty) return const SizedBox.shrink();
              return TextButton.icon(
                onPressed: () => _showClearConfirmation(context),
                icon: const Icon(Icons.delete_sweep_outlined,
                    size: 18, color: AppColors.error),
                label: Text(
                  'Clear',
                  style: GoogleFonts.inter(
                    color: AppColors.error,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<CartBloc, CartState>(
        builder: (context, state) {
          if (state.isEmpty) {
            return EmptyStateWidget(
              title: 'Your cart is empty',
              subtitle: 'Add items to your cart to get started.',
              icon: Icons.shopping_cart_outlined,
              actionLabel: 'Browse Products',
              onAction: () => context.go('/'),
            );
          }
          return _CartContent(state: state);
        },
      ),
      bottomNavigationBar: BlocBuilder<CartBloc, CartState>(
        builder: (context, state) {
          return _CheckoutBar(state: state);
        },
      ),
    );
  }

  void _showClearConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Clear Cart?'),
        content: const Text('All items will be removed from your cart.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
            onPressed: () {
              context.read<CartBloc>().add(const CartCleared());
              Navigator.of(ctx).pop();
            },
            child: const Text('Clear'),
          ),
        ],
      ),
    );
  }
}

// ── Cart Content List ─────────────────────────────────────

class _CartContent extends StatelessWidget {
  const _CartContent({required this.state});

  final CartState state;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.only(top: 8, bottom: 16),
      itemCount: state.items.length,
      itemBuilder: (context, index) => CartItemTile(
        cartItem: state.items[index],
      ),
    );
  }
}

// ── Summary + Checkout Bar ────────────────────────────────

class _CheckoutBar extends StatelessWidget {
  const _CheckoutBar({required this.state});

  final CartState state;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: EdgeInsets.fromLTRB(
          20, 16, 20, MediaQuery.of(context).padding.bottom + 16),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Summary rows
          _SummaryRow(
            label: 'Subtotal (${state.totalItemCount} items)',
            value: '${AppConstants.currencySymbol}${state.subtotal.toStringAsFixed(0)}',
            textTheme: textTheme,
          ),
          const SizedBox(height: 4),
          _SummaryRow(
            label: 'Delivery',
            value: state.deliveryFee == 0
                ? 'FREE'
                : '${AppConstants.currencySymbol}${state.deliveryFee.toStringAsFixed(0)}',
            valueColor:
                state.deliveryFee == 0 ? AppColors.success : null,
            textTheme: textTheme,
          ),
          const Divider(height: 16),
          _SummaryRow(
            label: 'Grand Total',
            value:
                '${AppConstants.currencySymbol}${state.grandTotal.toStringAsFixed(0)}',
            isTotal: true,
            textTheme: textTheme,
          ),
          const SizedBox(height: 14),

          PrimaryButton(
            label: 'Proceed to Checkout',
            icon: Icons.arrow_forward_rounded,
            onPressed: state.isEmpty ? null : () => context.push('/checkout'),
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    required this.textTheme,
    this.isTotal = false,
    this.valueColor,
  });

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
