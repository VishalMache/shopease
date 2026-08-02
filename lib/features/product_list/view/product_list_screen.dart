import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/empty_state_widget.dart';
import '../../../core/constants/app_constants.dart';
import '../bloc/product_bloc.dart';
import '../widgets/product_card.dart';

/// Vibrant & Organic Product List Screen
class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<ProductBloc>().add(const FetchProductsRequested());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    // We add a soft gradient background to the entire screen
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFE2F4FA), // Very light cyan
              Color(0xFFFFFFFF), // White
              Color(0xFFEAF5F9), // Soft cyan/blue
            ],
            stops: [0.0, 0.4, 1.0],
          ),
        ),
        child: Stack(
          children: [
            // ── Background Graphics ──────────────────
            // Large filled circle top right
            Positioned(
              top: -100,
              right: -100,
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primary.withValues(alpha: 0.1),
                ),
              ),
            ),
            // Outlined circle top left
            Positioned(
              top: 50,
              left: -50,
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.15),
                    width: 2,
                  ),
                ),
              ),
            ),
            // Accent circle middle right
            Positioned(
              top: size.height * 0.4,
              right: -50,
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFC1F1E8).withValues(alpha: 0.5),
                ),
              ),
            ),
            // Large outlined circle bottom left
            Positioned(
              bottom: -150,
              left: -100,
              child: Container(
                width: 400,
                height: 400,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.05),
                    width: 40,
                  ),
                ),
              ),
            ),
            // ── Main Content ──────────────────────────────────
            SafeArea(
              bottom: false,
              child: CustomScrollView(
                slivers: [
                  _buildHeader(),
                  const SliverToBoxAdapter(child: SizedBox(height: 24)),
                  _buildSearchBar(),
                  const SliverToBoxAdapter(child: SizedBox(height: 24)),
                  const SliverToBoxAdapter(child: _PromoSlideshow()),
                  const SliverToBoxAdapter(child: SizedBox(height: 24)),
                  _buildSectionTitle('Discover Products'),
                  SliverToBoxAdapter(
                    child: BlocBuilder<ProductBloc, ProductState>(
                      builder: (context, state) {
                        if (state is ProductLoaded) {
                          return _CategoryChipsList(
                            categories: state.categories,
                            activeCategory: state.activeCategory,
                          );
                        }
                        return const SizedBox(height: 56);
                      },
                    ),
                  ),
                  BlocBuilder<ProductBloc, ProductState>(
                    builder: (context, state) {
                      if (state is ProductLoading || state is ProductInitial) {
                        return _buildShimmerGrid();
                      }
                      if (state is ProductError) {
                        return SliverToBoxAdapter(
                          child: _buildErrorState(context, state.message),
                        );
                      }
                      if (state is ProductLoaded) {
                        return _buildGrid(context, state);
                      }
                      return const SliverToBoxAdapter(child: SizedBox.shrink());
                    },
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 120)), // Space for floating bar
                ],
              ),
            ),
            // ── Floating AI Search Button ──────────────────
            Positioned(
              right: 24,
              bottom: MediaQuery.of(context).padding.bottom + 24,
              child: _FloatingAIToggleButton(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'HEY ADMIN!',
                        style: GoogleFonts.poppins(
                          fontSize: 28,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -0.5,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text('👋', style: TextStyle(fontSize: 24)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Explore the best items here.',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: AppColors.subtextLight,
                    ),
                  ),
                ],
              ),
            ),
            // Actions
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 4)),
                ],
              ),
              child: IconButton(
                icon: const Icon(Icons.notifications_none_rounded, color: AppColors.primary, size: 22),
                onPressed: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.03),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: 'Search items, sellers, or brands',
              hintStyle: GoogleFonts.poppins(color: AppColors.subtextLight, fontSize: 13),
              prefixIcon: const Icon(Icons.search_rounded, color: AppColors.subtextLight),
              suffixIcon: const Icon(Icons.tune_rounded, color: AppColors.subtextLight),
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            ),
            onChanged: (query) {
              context.read<ProductBloc>().add(SearchQueryChanged(query));
            },
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: AppColors.primary,
              ),
            ),
            Text(
              'See All >',
              style: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.subtextLight,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGrid(BuildContext context, ProductLoaded state) {
    if (state.filteredProducts.isEmpty) {
      return SliverToBoxAdapter(
        child: EmptyStateWidget(
          title: 'No products found',
          subtitle: 'Try a different category.',
          icon: Icons.inventory_2_outlined,
          actionLabel: 'Clear Filters',
          onAction: () => context.read<ProductBloc>().add(const CategoryFilterChanged(AppConstants.allCategory)),
        ),
      );
    }
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      sliver: SliverGrid(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.58, // Taller cards for masonry-like look
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        delegate: SliverChildBuilderDelegate(
          (context, index) => ProductCard(product: state.filteredProducts[index]),
          childCount: state.filteredProducts.length,
        ),
      ),
    );
  }

  Widget _buildShimmerGrid() {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      sliver: SliverGrid(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.58,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        delegate: SliverChildBuilderDelegate(
          (context, index) => const ProductCardShimmer(),
          childCount: 4,
        ),
      ),
    );
  }

  Widget _buildErrorState(BuildContext context, String message) {
    return Padding(
      padding: const EdgeInsets.only(top: 40),
      child: EmptyStateWidget(
        title: 'Oops! Something went wrong',
        subtitle: message,
        icon: Icons.wifi_off_rounded,
        actionLabel: 'Retry',
        onAction: () => context.read<ProductBloc>().add(const FetchProductsRequested()),
      ),
    );
  }
}

// ── Promo Slideshow ───────────────────────────────────────

class _PromoSlideshow extends StatefulWidget {
  const _PromoSlideshow();

  @override
  State<_PromoSlideshow> createState() => _PromoSlideshowState();
}

class _PromoSlideshowState extends State<_PromoSlideshow> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  
  final List<String> _promoImages = [
    'https://images.unsplash.com/photo-1607082348824-0a96f2a4b9da?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80',
    'https://images.unsplash.com/photo-1555529771-835f59fc5efe?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80',
    'https://images.unsplash.com/photo-1441986300917-64674bd600d8?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80',
  ];

  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 4), (Timer timer) {
      if (_pageController.hasClients) {
        int nextPage = (_currentPage + 1) % _promoImages.length;
        _pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 160,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (index) => setState(() => _currentPage = index),
            itemCount: _promoImages.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.network(
                    _promoImages[index],
                    fit: BoxFit.cover,
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            _promoImages.length,
            (index) => AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              height: 8,
              width: _currentPage == index ? 24 : 8,
              decoration: BoxDecoration(
                color: _currentPage == index ? AppColors.primary : AppColors.shimmerBase,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ── Category Chips ───────────────────────────────────────

class _CategoryChipsList extends StatelessWidget {
  const _CategoryChipsList({
    required this.categories,
    required this.activeCategory,
  });

  final List<String> categories;
  final String activeCategory;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        itemCount: categories.length,
        separatorBuilder: (ctx, idx) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final cat = categories[index];
          final isActive = cat == activeCategory;
          return GestureDetector(
            onTap: () {
              context.read<ProductBloc>().add(CategoryFilterChanged(cat));
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isActive ? AppColors.primary : Colors.transparent,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Text(
                cat,
                style: GoogleFonts.poppins(
                  color: isActive ? Colors.white : AppColors.subtextLight,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ── Floating AI Toggle ───────────────────────────────────

class _FloatingAIToggleButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () => context.push('/ai-bot'),
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      elevation: 6,
      shape: const CircleBorder(),
      child: const Icon(Icons.auto_awesome_rounded),
    );
  }
}
