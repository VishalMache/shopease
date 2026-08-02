import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/models/product_model.dart';
import '../../../data/models/cart_item_model.dart';
import '../../../data/repositories/cart_repository.dart';
import '../../../core/constants/app_constants.dart';

part 'cart_event.dart';
part 'cart_state.dart';

/// BLoC managing the shopping cart with Hive persistence.
///
/// Provided at the app root so state survives navigation between
/// ProductDetail, Cart, and Checkout screens.
///
/// Every mutating event:
///   1. Updates items immutably
///   2. Persists to Hive
///   3. Emits new [CartState]
class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc({required CartRepository cartRepository})
      : _cartRepository = cartRepository,
        super(const CartState()) {
    on<CartLoadedFromStorage>(_onLoadFromStorage);
    on<CartItemAdded>(_onItemAdded);
    on<CartItemRemoved>(_onItemRemoved);
    on<CartItemQuantityIncreased>(_onQuantityIncreased);
    on<CartItemQuantityDecreased>(_onQuantityDecreased);
    on<CartCleared>(_onCleared);
  }

  final CartRepository _cartRepository;

  // ── Handlers ─────────────────────────────────────────────

  Future<void> _onLoadFromStorage(
    CartLoadedFromStorage event,
    Emitter<CartState> emit,
  ) async {
    try {
      final items = await _cartRepository.loadCart();
      emit(CartState(items: items));
    } catch (_) {
      // Silently ignore — start with empty cart
      emit(const CartState());
    }
  }

  Future<void> _onItemAdded(
    CartItemAdded event,
    Emitter<CartState> emit,
  ) async {
    final existingIndex =
        state.items.indexWhere((i) => i.product.id == event.product.id);

    List<CartItem> updatedItems;

    if (existingIndex >= 0) {
      // Product already in cart — increment quantity
      updatedItems = List.from(state.items);
      updatedItems[existingIndex] = updatedItems[existingIndex].copyWith(
        quantity: updatedItems[existingIndex].quantity + 1,
      );
    } else {
      // New product — add with qty 1
      updatedItems = [
        ...state.items,
        CartItem(product: event.product, quantity: 1),
      ];
    }

    await _persist(updatedItems, emit);
  }

  Future<void> _onItemRemoved(
    CartItemRemoved event,
    Emitter<CartState> emit,
  ) async {
    final updatedItems =
        state.items.where((i) => i.product.id != event.productId).toList();
    await _persist(updatedItems, emit);
  }

  Future<void> _onQuantityIncreased(
    CartItemQuantityIncreased event,
    Emitter<CartState> emit,
  ) async {
    final updatedItems = state.items.map((item) {
      if (item.product.id == event.productId) {
        return item.copyWith(quantity: item.quantity + 1);
      }
      return item;
    }).toList();
    await _persist(updatedItems, emit);
  }

  Future<void> _onQuantityDecreased(
    CartItemQuantityDecreased event,
    Emitter<CartState> emit,
  ) async {
    final List<CartItem> updatedItems = [];

    for (final item in state.items) {
      if (item.product.id == event.productId) {
        if (item.quantity > 1) {
          // Decrease quantity
          updatedItems.add(item.copyWith(quantity: item.quantity - 1));
        }
        // else: quantity would become 0 → remove item (don't add)
      } else {
        updatedItems.add(item);
      }
    }

    await _persist(updatedItems, emit);
  }

  Future<void> _onCleared(
    CartCleared event,
    Emitter<CartState> emit,
  ) async {
    await _cartRepository.clearCart();
    emit(const CartState());
  }

  // ── Helper ───────────────────────────────────────────────

  /// Persists [items] to Hive and emits new state.
  Future<void> _persist(
    List<CartItem> items,
    Emitter<CartState> emit,
  ) async {
    await _cartRepository.saveCart(items);
    emit(state.copyWith(items: items));
  }
}
