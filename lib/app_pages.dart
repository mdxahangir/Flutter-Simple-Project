import 'package:get/get.dart';
import './views/login_screen.dart';
import './views/customers_screen.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: '/login',
      page: () => LoginScreen(),
    ),
    GetPage(
      name: '/customers',
      page: () => CustomersScreen(),
    ),
  ];
}