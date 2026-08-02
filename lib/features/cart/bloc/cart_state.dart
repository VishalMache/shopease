part of 'cart_bloc.dart';

/// The single state for the cart BLoC.
///
/// All computed pricing fields (subtotal, tax, delivery, grand total)
/// are derived lazily from [items] — never stored separately.
class CartState extends Equatable {
  const CartState({this.items = const []});

  final List<CartItem> items;

  // ── Computed getters (INR) ────────────────────────────────

  /// Total value of all cart items in INR.
  double get subtotal => items.fold(0.0, (sum, item) => sum + item.totalInr);

  /// 5% tax on subtotal.
  double get estimatedTax => subtotal * AppConstants.taxRate;

  /// ₹40 delivery fee; free when subtotal exceeds ₹999.
  double get deliveryFee =>
      subtotal >= AppConstants.freeDeliveryThreshold ? 0.0 : AppConstants.deliveryFee;

  /// Final amount payable.
  double get grandTotal => subtotal + estimatedTax + deliveryFee;

  /// Total number of items (sum of quantities).
  int get totalItemCount => items.fold(0, (sum, item) => sum + item.quantity);

  bool get isEmpty => items.isEmpty;
  bool get isNotEmpty => items.isNotEmpty;

  CartState copyWith({List<CartItem>? items}) =>
      CartState(items: items ?? this.items);

  @override
  List<Object?> get props => [items];
}
