import 'package:equatable/equatable.dart';
import '../../core/constants/app_constants.dart';
import 'product_model.dart';

/// Represents a single item in the shopping cart.
class CartItem extends Equatable {
  const CartItem({
    required this.product,
    required this.quantity,
  });

  final Product product;
  final int quantity;

  /// Price of this item in INR (quantity × unit price converted).
  double get totalInr => product.price * AppConstants.usdToInr * quantity;

  /// Price per unit in INR.
  double get unitPriceInr => product.price * AppConstants.usdToInr;

  /// Returns a copy with updated quantity.
  CartItem copyWith({Product? product, int? quantity}) => CartItem(
        product: product ?? this.product,
        quantity: quantity ?? this.quantity,
      );

  factory CartItem.fromJson(Map<String, dynamic> json) => CartItem(
        product: Product.fromJson(json['product'] as Map<String, dynamic>),
        quantity: json['quantity'] as int,
      );

  Map<String, dynamic> toJson() => {
        'product': product.toJson(),
        'quantity': quantity,
      };

  @override
  List<Object?> get props => [product, quantity];
}
