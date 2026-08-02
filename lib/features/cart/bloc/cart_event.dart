part of 'cart_bloc.dart';

/// Base class for all cart-related events.
abstract class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object?> get props => [];
}

/// Add a [product] to the cart (or increment if already present).
class CartItemAdded extends CartEvent {
  const CartItemAdded(this.product);

  final Product product;

  @override
  List<Object?> get props => [product];
}

/// Remove the item with [productId] from the cart entirely.
class CartItemRemoved extends CartEvent {
  const CartItemRemoved(this.productId);

  final int productId;

  @override
  List<Object?> get props => [productId];
}

/// Increase the quantity of the item with [productId] by 1.
class CartItemQuantityIncreased extends CartEvent {
  const CartItemQuantityIncreased(this.productId);

  final int productId;

  @override
  List<Object?> get props => [productId];
}

/// Decrease the quantity of [productId] by 1 (removes if qty → 0).
class CartItemQuantityDecreased extends CartEvent {
  const CartItemQuantityDecreased(this.productId);

  final int productId;

  @override
  List<Object?> get props => [productId];
}

/// Clear all items from the cart (used after order placement).
class CartCleared extends CartEvent {
  const CartCleared();
}

/// Load persisted cart from Hive on app start.
class CartLoadedFromStorage extends CartEvent {
  const CartLoadedFromStorage();
}
