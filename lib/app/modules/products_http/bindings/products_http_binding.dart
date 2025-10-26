import 'package:get/get.dart';
import 'package:mod2/app/data/services/product_http_service.dart';
import '../controllers/products_http_controller.dart';

class ProductsHttpBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HttpDemoController>(
      () => HttpDemoController(productService: ProductHttpService()),
    );
  }
}