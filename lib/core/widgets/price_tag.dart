import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_constants.dart';
import '../theme/app_colors.dart';

/// Displays a formatted price in INR.
class PriceTag extends StatelessWidget {
  const PriceTag({
    super.key,
    required this.priceUsd,
    this.fontSize = 16,
    this.fontWeight = FontWeight.w700,
    this.color,
    this.strikethrough = false,
  });

  final double priceUsd;
  final double fontSize;
  final FontWeight fontWeight;
  final Color? color;

  /// If true, shows price with strikethrough (original price).
  final bool strikethrough;

  double get _inrPrice => priceUsd * AppConstants.usdToInr;

  String get _formatted {
    if (_inrPrice >= 1000) {
      return '${AppConstants.currencySymbol}${_inrPrice.toStringAsFixed(0)}';
    }
    return '${AppConstants.currencySymbol}${_inrPrice.toStringAsFixed(2)}';
  }

  @override
  Widget build(BuildContext context) {
    final effectiveColor = color ??
        (strikethrough ? AppColors.subtextLight : AppColors.primary);

    return Text(
      _formatted,
      style: GoogleFonts.poppins(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: effectiveColor,
        decoration: strikethrough ? TextDecoration.lineThrough : null,
        decorationColor: effectiveColor,
      ),
    );
  }
}

/// A row showing original price (strikethrough) + discounted price.
class PriceTagRow extends StatelessWidget {
  const PriceTagRow({
    super.key,
    required this.priceUsd,
    this.discountPercent = 20,
  });

  final double priceUsd;
  final int discountPercent;

  double get _discountedPriceUsd => priceUsd * (1 - discountPercent / 100);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        PriceTag(priceUsd: _discountedPriceUsd, fontSize: 17),
        const SizedBox(width: 6),
        PriceTag(priceUsd: priceUsd, fontSize: 12, strikethrough: true),
        const SizedBox(width: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            color: AppColors.discountBadge,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            '$discountPercent% off',
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}
