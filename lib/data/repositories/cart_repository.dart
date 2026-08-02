import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/cart_item_model.dart';
import '../../core/constants/app_constants.dart';
import '../../core/exceptions/server_exception.dart';

/// Repository for persisting cart items using Hive.
class CartRepository {
  CartRepository();

  Box<String> get _box => Hive.box<String>(AppConstants.cartBoxName);

  /// Loads cart items from Hive. Returns empty list if none stored.
  Future<List<CartItem>> loadCart() async {
    try {
      final jsonString = _box.get(AppConstants.cartItemsKey);
      if (jsonString == null || jsonString.isEmpty) return [];

      final List<dynamic> jsonList =
          jsonDecode(jsonString) as List<dynamic>;
      return jsonList
          .map((e) => CartItem.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      // Corrupt data — return empty cart rather than crashing.
      return [];
    }
  }

  /// Persists [items] to Hive as JSON.
  Future<void> saveCart(List<CartItem> items) async {
    try {
      final jsonString =
          jsonEncode(items.map((e) => e.toJson()).toList());
      await _box.put(AppConstants.cartItemsKey, jsonString);
    } catch (e) {
      throw const CacheException(message: 'Failed to save cart.');
    }
  }

  /// Removes all cart items from storage.
  Future<void> clearCart() async {
    try {
      await _box.delete(AppConstants.cartItemsKey);
    } catch (e) {
      throw const CacheException(message: 'Failed to clear cart.');
    }
  }
}
