import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'features/auth/viewmodels/auth_viewmodel.dart';
import 'features/user/viewmodels/menu_viewmodel.dart';
import 'features/user/viewmodels/cart_viewmodel.dart';
import 'features/auth/views/login_screen.dart';
import 'features/auth/views/register_screen.dart';
import 'features/user/views/menu_screen.dart';
import 'features/user/views/profile_screen.dart';
import 'features/user/views/cart_screen.dart';
import 'features/admin/views/admin_dashboard_screen.dart';
import 'features/waiter/views/waiter_orders_screen.dart';
import 'core/theme/app_theme.dart';
import 'features/debug/views/api_debug_screen.dart';

class RestaurantMobileApp extends StatelessWidget {
  const RestaurantMobileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthViewModel()),
        ChangeNotifierProvider(create: (_) => MenuViewModel()),
        ChangeNotifierProvider(create: (_) => CartViewModel()),
      ],
      child: MaterialApp(
        title: 'Gusto Restaurant',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        debugShowCheckedModeBanner: false,
        initialRoute: '/login',
        routes: {
          '/login': (context) => const LoginScreen(),
          '/register': (context) => const RegisterScreen(),
          '/menu': (context) => const MenuScreen(),
          '/profile': (context) => const ProfileScreen(),
          '/cart': (context) => const CartScreen(),
          '/admin/dashboard': (context) => const AdminDashboardScreen(),
          '/waiter/orders': (context) => const WaiterOrdersScreen(),
          '/debug/api': (context) => const ApiDebugScreen(),
        },
      ),
    );
  }
}
