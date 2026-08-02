import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/models/product_model.dart';
import '../../../data/repositories/product_repository.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/exceptions/server_exception.dart';

part 'product_event.dart';
part 'product_state.dart';

/// BLoC managing product listing, category filtering, and search.
///
/// Fetches products once from the API, caches the full list,
/// and applies category + search filters client-side on every change.
class ProductBloc extends Bloc<ProductEvent, ProductState> {
  ProductBloc({required ProductRepository productRepository})
      : _productRepository = productRepository,
        super(const ProductInitial()) {
    on<FetchProductsRequested>(_onFetchProductsRequested);
    on<CategoryFilterChanged>(_onCategoryFilterChanged);
    on<SearchQueryChanged>(_onSearchQueryChanged);
    on<_SearchFilterApply>(_onSearchFilterApply);
  }

  final ProductRepository _productRepository;
  Timer? _debounceTimer;

  // ── Event Handlers ───────────────────────────────────────

  Future<void> _onFetchProductsRequested(
    FetchProductsRequested event,
    Emitter<ProductState> emit,
  ) async {
    emit(const ProductLoading());
    try {
      final products = await _productRepository.fetchProducts();
      final categories = _extractCategories(products);
      emit(ProductLoaded(
        allProducts: products,
        filteredProducts: products,
        categories: categories,
      ));
    } on ServerException catch (e) {
      emit(ProductError(e.message));
    } catch (e) {
      emit(ProductError('Unexpected error occurred. Please try again.'));
    }
  }

  void _onCategoryFilterChanged(
    CategoryFilterChanged event,
    Emitter<ProductState> emit,
  ) {
    if (state is! ProductLoaded) return;
    final current = state as ProductLoaded;
    final filtered = _applyFilters(
      products: current.allProducts,
      category: event.category,
      query: current.searchQuery,
    );
    emit(current.copyWith(
      activeCategory: event.category,
      filteredProducts: filtered,
    ));
  }

  void _onSearchQueryChanged(
    SearchQueryChanged event,
    Emitter<ProductState> emit,
  ) {
    if (state is! ProductLoaded) return;
    _debounceTimer?.cancel();
    _debounceTimer = Timer(AppConstants.searchDebounce, () {
      add(_SearchFilterApply(query: event.query));
    });
  }

  void _onSearchFilterApply(
    _SearchFilterApply event,
    Emitter<ProductState> emit,
  ) {
    if (state is! ProductLoaded) return;
    final current = state as ProductLoaded;
    final filtered = _applyFilters(
      products: current.allProducts,
      category: current.activeCategory,
      query: event.query,
    );
    emit(current.copyWith(
      searchQuery: event.query,
      filteredProducts: filtered,
    ));
  }

  // ── Private Helpers ──────────────────────────────────────

  List<String> _extractCategories(List<Product> products) {
    final cats = products.map((p) => p.category).toSet().toList()..sort();
    return [AppConstants.allCategory, ...cats];
  }

  List<Product> _applyFilters({
    required List<Product> products,
    required String category,
    required String query,
  }) {
    return products.where((p) {
      final matchesCategory =
          category == AppConstants.allCategory || p.category == category;
      final matchesSearch = query.isEmpty ||
          p.title.toLowerCase().contains(query.toLowerCase()) ||
          p.category.toLowerCase().contains(query.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();
  }

  @override
  Future<void> close() {
    _debounceTimer?.cancel();
    return super.close();
  }
}

/// Internal event used to apply debounced search back to state.
class _SearchFilterApply extends ProductEvent {
  const _SearchFilterApply({required this.query});

  final String query;

  @override
  List<Object?> get props => [query];
}
