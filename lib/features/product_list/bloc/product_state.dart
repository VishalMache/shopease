part of 'product_bloc.dart';

/// Base class for all product states.
abstract class ProductState extends Equatable {
  const ProductState();

  @override
  List<Object?> get props => [];
}

/// Initial state before any event is dispatched.
class ProductInitial extends ProductState {
  const ProductInitial();
}

/// Products are being loaded from the API.
class ProductLoading extends ProductState {
  const ProductLoading();
}

/// Products have been loaded and may be filtered.
class ProductLoaded extends ProductState {
  const ProductLoaded({
    required this.allProducts,
    required this.filteredProducts,
    required this.categories,
    this.activeCategory = 'All',
    this.searchQuery = '',
  });

  /// The full unfiltered product list from the API.
  final List<Product> allProducts;

  /// The currently displayed (filtered + searched) list.
  final List<Product> filteredProducts;

  /// All available category labels including 'All'.
  final List<String> categories;

  /// The currently selected category chip.
  final String activeCategory;

  /// The current search query.
  final String searchQuery;

  ProductLoaded copyWith({
    List<Product>? allProducts,
    List<Product>? filteredProducts,
    List<String>? categories,
    String? activeCategory,
    String? searchQuery,
  }) =>
      ProductLoaded(
        allProducts: allProducts ?? this.allProducts,
        filteredProducts: filteredProducts ?? this.filteredProducts,
        categories: categories ?? this.categories,
        activeCategory: activeCategory ?? this.activeCategory,
        searchQuery: searchQuery ?? this.searchQuery,
      );

  @override
  List<Object?> get props => [
        allProducts,
        filteredProducts,
        categories,
        activeCategory,
        searchQuery,
      ];
}

/// Product loading failed with an error message.
class ProductError extends ProductState {
  const ProductError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
