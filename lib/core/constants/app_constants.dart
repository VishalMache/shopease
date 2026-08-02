/// Central constants for the ShopEase application.
class AppConstants {
  AppConstants._();

  // ── API ────────────────────────────────────────────────────
  static const String baseUrl = 'https://fakestoreapi.com';
  static const String productsEndpoint = '/products';

  // ── Currency ───────────────────────────────────────────────
  /// USD → INR multiplier (fixed rate for demo)
  static const double usdToInr = 84.0;
  static const String currencySymbol = '₹';

  // ── Cart / Pricing ─────────────────────────────────────────
  static const double taxRate = 0.05; // 5%
  static const double deliveryFee = 40.0; // ₹40
  static const double freeDeliveryThreshold = 999.0; // free above ₹999

  // ── UI ─────────────────────────────────────────────────────
  static const double cardBorderRadius = 12.0;
  static const Duration searchDebounce = Duration(milliseconds: 400);

  // ── Storage ────────────────────────────────────────────────
  static const String cartBoxName = 'cart_box';
  static const String cartItemsKey = 'cart_items';

  // ── Categories ─────────────────────────────────────────────
  static const String allCategory = 'All';
}
