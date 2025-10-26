import 'package:get/get.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/products_http/bindings/products_http_binding.dart';
import '../modules/products_http/views/products_http_view.dart';
import '../modules/products_dio/bindings/products_dio_binding.dart';
import '../modules/products_dio/views/products_dio_view.dart';
import '../modules/login_demo/views/login_demo_view.dart';
import 'app_routes.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: Routes.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: Routes.PRODUCTS_HTTP,
      page: () => const ProductsHttpView(),
      binding: ProductsHttpBinding(),
    ),
    GetPage(
      name: Routes.PRODUCTS_DIO,
      page: () => const ProductsDIOView(),
      binding: ProductsDIOBinding(),
    ),
    GetPage(name: Routes.LOGIN_DEMO, page: () => const LoginDemoView()),
  ];
}
