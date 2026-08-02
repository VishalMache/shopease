import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Renders a row of filled/empty stars based on [rating] (0–5).
class RatingStars extends StatelessWidget {
  const RatingStars({
    super.key,
    required this.rating,
    this.count,
    this.size = 14,
    this.showCount = true,
  });

  final double rating;
  final int? count;
  final double size;
  final bool showCount;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ...List.generate(5, (i) {
          final value = rating - i;
          IconData iconData;
          if (value >= 1) {
            iconData = Icons.star_rounded;
          } else if (value >= 0.5) {
            iconData = Icons.star_half_rounded;
          } else {
            iconData = Icons.star_outline_rounded;
          }
          return Icon(
            iconData,
            size: size,
            color: iconData == Icons.star_outline_rounded
                ? AppColors.starEmpty
                : AppColors.starFilled,
          );
        }),
        if (showCount && count != null) ...[
          const SizedBox(width: 4),
          Text(
            '(${_formatCount(count!)})',
            style: TextStyle(
              fontSize: size - 2,
              color: AppColors.subtextLight,
            ),
          ),
        ],
      ],
    );
  }

  String _formatCount(int count) {
    if (count >= 1000) return '${(count / 1000).toStringAsFixed(1)}k';
    return '$count';
  }
}
