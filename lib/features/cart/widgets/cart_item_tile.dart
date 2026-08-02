import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../data/models/cart_item_model.dart';
import '../../cart/bloc/cart_bloc.dart';

/// A single cart item row with image, title, price, qty stepper, and swipe-to-dismiss.
class CartItemTile extends StatelessWidget {
  const CartItemTile({super.key, required this.cartItem});

  final CartItem cartItem;

  @override
  Widget build(BuildContext context) {
    final product = cartItem.product;
    final textTheme = Theme.of(context).textTheme;

    return Dismissible(
      key: ValueKey(product.id),
      direction: DismissDirection.endToStart,
      background: _buildDismissBackground(),
      onDismissed: (_) {
        context.read<CartBloc>().add(CartItemRemoved(product.id));
      },
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              // ── Product Image ─────────────────────────
              ClipRRect(
                borderRadius:
                    BorderRadius.circular(AppConstants.cardBorderRadius),
                child: CachedNetworkImage(
                  imageUrl: product.image,
                  width: 80,
                  height: 80,
                  fit: BoxFit.contain,
                  placeholder: (ctx, url) => Container(
                    width: 80,
                    height: 80,
                    color: AppColors.shimmerBase,
                  ),
                  errorWidget: (ctx, url, err) => const Icon(
                    Icons.broken_image_rounded,
                    color: AppColors.subtextLight,
                  ),
                ),
              ),
              const SizedBox(width: 12),

              // ── Product Info + Stepper ─────────────────
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      product.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.labelLarge?.copyWith(fontSize: 13),
                    ),
                    const SizedBox(height: 4),

                    // Unit price
                    Text(
                      '${AppConstants.currencySymbol}${cartItem.unitPriceInr.toStringAsFixed(0)} each',
                      style: textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 8),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Quantity stepper
                        QuantityStepper(
                          quantity: cartItem.quantity,
                          minQuantity: 0,
                          onIncrease: () => context
                              .read<CartBloc>()
                              .add(CartItemQuantityIncreased(product.id)),
                          onDecrease: () => context
                              .read<CartBloc>()
                              .add(CartItemQuantityDecreased(product.id)),
                        ),

                        // Total price for this item
                        Text(
                          '${AppConstants.currencySymbol}${cartItem.totalInr.toStringAsFixed(0)}',
                          style: textTheme.titleMedium?.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDismissBackground() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.error,
        borderRadius: BorderRadius.circular(AppConstants.cardBorderRadius),
      ),
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.only(right: 20),
      child: const Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.delete_rounded, color: Colors.white, size: 28),
          SizedBox(height: 4),
          Text(
            'Remove',
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
