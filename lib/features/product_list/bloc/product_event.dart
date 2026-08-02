part of 'product_bloc.dart';

/// Base class for all product-related events.
abstract class ProductEvent extends Equatable {
  const ProductEvent();

  @override
  List<Object?> get props => [];
}

/// Dispatched on bloc initialization to load products from API.
class FetchProductsRequested extends ProductEvent {
  const FetchProductsRequested();
}

/// Dispatched when the user taps a category chip.
class CategoryFilterChanged extends ProductEvent {
  const CategoryFilterChanged(this.category);

  final String category;

  @override
  List<Object?> get props => [category];
}

/// Dispatched (debounced) when the search query changes.
class SearchQueryChanged extends ProductEvent {
  const SearchQueryChanged(this.query);

  final String query;

  @override
  List<Object?> get props => [query];
}
