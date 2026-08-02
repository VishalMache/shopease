import 'dart:ui';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_snackbar.dart';
import '../../../data/models/product_model.dart';
import '../../cart/bloc/cart_bloc.dart';

/// Vibrant & Organic Product Detail Screen
class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key, required this.product});

  final Product product;

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _quantity = 1;
  bool _showDetails = true; // Toggle between DETAILS and SPECIFICATIONS

  void _increment() => setState(() => _quantity++);
  void _decrement() {
    if (_quantity > 1) setState(() => _quantity--);
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final size = MediaQuery.of(context).size;

    return BlocListener<CartBloc, CartState>(
      listener: (context, state) {},
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            // ── Top Image Area (Gradient Backdrop) ───────────────
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: size.height * 0.55,
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFFE2F4FA), Colors.white],
                  ),
                ),
                child: SafeArea(
                  child: Hero(
                    tag: 'product-image-${product.id}',
                    child: Padding(
                      padding: const EdgeInsets.all(40),
                      child: CachedNetworkImage(
                        imageUrl: product.image,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // ── Floating Action Buttons (Top) ────────────
            Positioned(
              top: MediaQuery.of(context).padding.top + 16,
              left: 24,
              child: _CircularButton(
                icon: Icons.arrow_back_ios_new_rounded,
                onTap: () => context.pop(),
              ),
            ),
            // ── Bottom Sheet Details ──────────────────────
            Positioned(
              top: size.height * 0.45,
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
                  boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 20, offset: Offset(0, -5))],
                ),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(24, 32, 24, 120),
                  children: [
                    // Title
                    Text(
                      product.title,
                      style: GoogleFonts.poppins(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: AppColors.onSurfaceLight,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Rating & Sold
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.star_rounded, color: AppColors.primary, size: 16),
                              const SizedBox(width: 4),
                              Text(
                                product.rating.rate.toString(),
                                style: GoogleFonts.poppins(color: AppColors.primary, fontSize: 13, fontWeight: FontWeight.w700),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text('${product.rating.count} Ratings', style: GoogleFonts.poppins(color: AppColors.subtextLight, fontSize: 13)),
                        const SizedBox(width: 12),
                        Text('•', style: GoogleFonts.poppins(color: AppColors.subtextLight, fontSize: 13)),
                        const SizedBox(width: 12),
                        Text('1.5K+ Reviews', style: GoogleFonts.poppins(color: AppColors.subtextLight, fontSize: 13)),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Price
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '${AppConstants.currencySymbol}${product.priceInr.toStringAsFixed(0)}',
                          style: GoogleFonts.poppins(fontSize: 32, fontWeight: FontWeight.w800, color: AppColors.onSurfaceLight),
                        ),
                        const SizedBox(width: 12),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Text(
                            '${AppConstants.currencySymbol}${(product.priceInr * 1.3).toStringAsFixed(0)}',
                            style: GoogleFonts.poppins(fontSize: 16, color: AppColors.subtextLight, decoration: TextDecoration.lineThrough),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),

                    // Tabs
                    Container(
                      height: 48,
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: AppColors.backgroundLight,
                        borderRadius: BorderRadius.circular(32),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () => setState(() => _showDetails = true),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: _showDetails ? AppColors.primary : Colors.transparent,
                                  borderRadius: BorderRadius.circular(32),
                                ),
                                child: Text(
                                  'Details',
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: _showDetails ? Colors.white : AppColors.subtextLight,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () => setState(() => _showDetails = false),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: !_showDetails ? AppColors.primary : Colors.transparent,
                                  borderRadius: BorderRadius.circular(32),
                                ),
                                child: Text(
                                  'Specifications',
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: !_showDetails ? Colors.white : AppColors.subtextLight,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Options (Size & Color)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Size
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Size', style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w600)),
                              const SizedBox(height: 12),
                              Row(
                                children: ['S', 'M', 'L', 'XL'].map((s) => _OptionCircle(label: s, isSelected: s == 'M')).toList(),
                              ),
                            ],
                          ),
                        ),
                        // Color
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Color', style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w600)),
                              const SizedBox(height: 12),
                              Row(
                                children: [Colors.black, Colors.brown[700]!, Colors.brown[300]!, Colors.grey].map((c) => _ColorCircle(color: c, isSelected: c == Colors.black)).toList(),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),

                    // Description text
                    Text(
                      product.description,
                      style: GoogleFonts.inter(fontSize: 14, color: AppColors.subtextLight, height: 1.8),
                    ),
                  ],
                ),
              ),
            ),

            // ── Sticky Glassmorphic Bottom Bar ───────────────────────
            Positioned(
              left: 24,
              right: 24,
              bottom: MediaQuery.of(context).padding.bottom + 24,
              child: _FloatingAddToCart(
                product: product,
                quantity: _quantity,
                onIncrease: _increment,
                onDecrease: _decrement,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Components ───────────────────────────────────────────

class _CircularButton extends StatelessWidget {
  const _CircularButton({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.6),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
            ),
            child: Icon(icon, size: 22, color: AppColors.onSurfaceLight),
          ),
        ),
      ),
    );
  }
}

class _OptionCircle extends StatelessWidget {
  const _OptionCircle({required this.label, required this.isSelected});
  final String label;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      width: 36,
      height: 36,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primary : AppColors.backgroundLight,
        shape: BoxShape.circle,
      ),
      child: Text(
        label,
        style: GoogleFonts.poppins(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: isSelected ? Colors.white : AppColors.onSurfaceLight,
        ),
      ),
    );
  }
}

class _ColorCircle extends StatelessWidget {
  const _ColorCircle({required this.color, required this.isSelected});
  final Color color;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: isSelected ? AppColors.primary : Colors.transparent, width: 2),
      ),
    );
  }
}

class _FloatingAddToCart extends StatelessWidget {
  const _FloatingAddToCart({
    required this.product,
    required this.quantity,
    required this.onIncrease,
    required this.onDecrease,
  });

  final Product product;
  final int quantity;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(40),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.8),
            borderRadius: BorderRadius.circular(40),
            border: Border.all(color: Colors.white.withValues(alpha: 0.5), width: 1.5),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Row(
            children: [
              // Quantity Stepper
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: quantity > 1 ? onDecrease : null,
                      child: Icon(Icons.remove, color: quantity > 1 ? AppColors.primary : Colors.black26, size: 20),
                    ),
                    const SizedBox(width: 16),
                    Text(
                      '$quantity',
                      style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.onSurfaceLight),
                    ),
                    const SizedBox(width: 16),
                    GestureDetector(
                      onTap: onIncrease,
                      child: const Icon(Icons.add, color: AppColors.primary, size: 20),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              // Price and Add to Cart Button
              GestureDetector(
                onTap: () {
                  for (int i = 0; i < quantity; i++) {
                    context.read<CartBloc>().add(CartItemAdded(product));
                  }
                  AppSnackbar.showSuccess(
                    context,
                    '${quantity}x added to cart',
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(32),
                    boxShadow: [
                      BoxShadow(color: AppColors.primary.withValues(alpha: 0.3), blurRadius: 10, offset: const Offset(0, 4)),
                    ],
                  ),
                  child: Row(
                    children: [
                      Text(
                        '${AppConstants.currencySymbol}${(product.priceInr * quantity).toStringAsFixed(0)}',
                        style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white),
                      ),
                      const SizedBox(width: 12),
                      Container(width: 1, height: 16, color: Colors.white54),
                      const SizedBox(width: 12),
                      Text(
                        'ADD',
                        style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
