// lib/app/bindings/product_binding.dart
import 'package:get/get.dart';
import 'package:mod2/app/data/services/product_dio_service.dart';
import 'package:mod2/app/modules/products_dio/controllers/products_dio_controller.dart';

class ProductsDIOBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProductController>(
      () => ProductController(productService: ProductDioService()),
    );
  }
}