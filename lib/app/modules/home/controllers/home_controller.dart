// lib/app/modules/home/controllers/home_controller.dart
import 'package:get/get.dart';

class HomeController extends GetxController {
  
  void navigateHttpDemo() {
    Get.toNamed('/httpdemo');
  }

  void navigateToDioDemo() {
    Get.toNamed('/diodemo');
  }

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }
}