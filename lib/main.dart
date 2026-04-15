import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'app/theme.dart';
import 'app/routes.dart';
import 'features/splash/presentation/splash_screen.dart';
import 'features/auth/presentation/login_screen.dart';
import 'features/home/presentation/home_screen.dart';
import 'features/category/presentation/sub_categories_screen.dart';
import 'features/category/presentation/products_list_screen.dart';
import 'features/category/presentation/product_detail_screen.dart';
import 'features/cart/presentation/cart_screen.dart';
import 'features/profile/presentation/profile_screen.dart';
import 'features/profile/presentation/orders_screen.dart';
import 'features/profile/presentation/addresses_screen.dart';
import 'features/profile/presentation/settings_screen.dart';
import 'data/dummy_data.dart';
import 'core/models/product_model.dart';
import 'core/models/sub_category_model.dart';   // ✅ استيراد النوع الجديد

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'أناقة العصر',
      theme: AppTheme.lightTheme,
      initialRoute: Routes.splash,
      routes: {
        Routes.splash: (_) => const SplashScreen(),
        Routes.login: (_) => const LoginScreen(),
        Routes.home: (_) => const HomeScreen(),
        Routes.subCategories: (context) => SubCategoriesScreen(
              mainCategory: ModalRoute.of(context)!.settings.arguments as String,
            ),
        Routes.productsList: (context) => ProductsListScreen(
              subCategory: ModalRoute.of(context)!.settings.arguments as SubCategory,
            ),
        Routes.productDetail: (context) => ProductDetailScreen(
              product: ModalRoute.of(context)!.settings.arguments as Product,
            ),
        Routes.cart: (_) => const CartScreen(),
        Routes.profile: (_) => const ProfileScreen(),
        Routes.orders: (_) => const OrdersScreen(),
        Routes.addresses: (_) => const AddressesScreen(),
        Routes.settings: (_) => const SettingsScreen(),
      },
      locale: const Locale('ar', 'SA'),
      supportedLocales: const [Locale('ar', 'SA')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        );
      },
    );
  }
}