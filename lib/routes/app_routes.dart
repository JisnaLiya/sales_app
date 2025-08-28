import 'package:flutter/material.dart';
import '../screens/login/login_screen.dart';
import '../screens/dashboard/dashboard_screen.dart';
import '../screens/sales/sale_list_screen.dart';
import '../screens/profile/profile_screen.dart';
import '../screens/filter/filter_screen.dart';


class AppRoutes {
static const String login = '/login';
static const String dashboard = '/dashboard';
static const String saleList = '/sales';
static const String profile = '/profile';
static const String filter = '/filter';


static String get initial => login;


static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
switch (settings.name) {
case login:
return MaterialPageRoute(builder: (_) => const LoginScreen());
case dashboard:
return MaterialPageRoute(builder: (_) => const DashboardScreen());
case saleList:
return MaterialPageRoute(builder: (_) => const SaleListScreen());
case profile:
return MaterialPageRoute(builder: (_) => const ProfileScreen());
case filter:
return MaterialPageRoute(builder: (_) => const FilterScreen());
default:
return MaterialPageRoute(builder: (_) => const LoginScreen());
}
}
}