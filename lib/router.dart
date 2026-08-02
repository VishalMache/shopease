import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'core/widgets/main_scaffold.dart';
import 'data/models/product_model.dart';
import 'features/auth/view/login_screen.dart';
import 'features/cart/view/cart_screen.dart';
import 'features/checkout/view/checkout_screen.dart';
import 'features/checkout/view/order_success_screen.dart';
import 'features/product_detail/view/product_detail_screen.dart';
import 'features/product_list/view/ai_search_bot_screen.dart';
import 'features/product_list/view/product_list_screen.dart';
import 'features/profile/view/profile_screen.dart';
import 'features/settings/view/settings_screen.dart';

/// GoRouter configuration for ShopEase.
GoRouter createRouter(bool isLoggedIn) => GoRouter(
      initialLocation: isLoggedIn ? '/' : '/login',
      debugLogDiagnostics: true,
      routes: [
        GoRoute(
          path: '/login',
          name: 'login',
          builder: (context, state) => const LoginScreen(),
        ),
        
        // ── Main Shell (Bottom Navigation Bar) ─────────────────────
        StatefulShellRoute.indexedStack(
          builder: (context, state, navigationShell) {
            return MainScaffold(navigationShell: navigationShell);
          },
          branches: [
            // Branch 0: Home
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: '/',
                  name: 'home',
                  builder: (context, state) => const ProductListScreen(),
                ),
              ],
            ),
            // Branch 1: Cart
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: '/cart',
                  name: 'cart',
                  builder: (context, state) => const CartScreen(),
                ),
              ],
            ),
            // Branch 2: Profile
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: '/profile',
                  name: 'profile',
                  builder: (context, state) => const ProfileScreen(),
                ),
              ],
            ),
            // Branch 3: Settings
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: '/settings',
                  name: 'settings',
                  builder: (context, state) => const SettingsScreen(),
                ),
              ],
            ),
          ],
        ),

        // ── Full Screen Routes (Outside Shell) ───────────────────────
        GoRoute(
          path: '/product/:id',
          name: 'product-detail',
          pageBuilder: (context, state) {
            final product = state.extra as Product?;
            if (product == null) return const MaterialPage(child: ProductListScreen());
            return CustomTransitionPage(
              key: state.pageKey,
              child: ProductDetailScreen(product: product),
              transitionDuration: const Duration(milliseconds: 300),
              transitionsBuilder: (context, animation, secondaryAnimation, child) {
                return FadeTransition(
                  opacity: CurveTween(curve: Curves.easeInOut).animate(animation),
                  child: child,
                );
              },
            );
          },
        ),
        GoRoute(
          path: '/checkout',
          name: 'checkout',
          builder: (context, state) => const CheckoutScreen(),
        ),
        GoRoute(
          path: '/order-success',
          name: 'order-success',
          builder: (context, state) => const OrderSuccessScreen(),
        ),
        GoRoute(
          path: '/ai-bot',
          name: 'ai-bot',
          builder: (context, state) => const AiSearchBotScreen(),
        ),
      ],
      errorBuilder: (context, state) => Scaffold(
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              Text('Page not found: ${state.uri}'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => context.go('/'),
                child: const Text('Go Home'),
              ),
            ],
          ),
        ),
      ),
    );
