import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/app_theme.dart';
import 'data/repositories/cart_repository.dart';
import 'data/repositories/product_repository.dart';
import 'features/cart/bloc/cart_bloc.dart';
import 'features/product_list/bloc/product_bloc.dart';
import 'router.dart';

/// Root of the ShopEase widget tree.
///
/// MultiBlocProvider is placed ABOVE MaterialApp.router so that
/// CartBloc survives navigation between all screens.
class App extends StatelessWidget {
  const App({super.key, required this.isLoggedIn});
  final bool isLoggedIn;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // CartBloc — app-root scoped for cross-screen persistence
        BlocProvider<CartBloc>(
          create: (_) => CartBloc(cartRepository: CartRepository())
            ..add(const CartLoadedFromStorage()),
        ),
        // ProductBloc — scoped here but only used in product screens
        BlocProvider<ProductBloc>(
          create: (_) => ProductBloc(
            productRepository: ProductRepository(),
          ),
        ),
      ],
      child: MaterialApp.router(
        title: 'ShopEase',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: ThemeMode.light,
        routerConfig: createRouter(isLoggedIn),
      ),
    );
  }
}
