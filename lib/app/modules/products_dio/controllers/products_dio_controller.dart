// lib/app/modules/product/controllers/product_controller.dart
import 'package:get/get.dart';
import 'package:mod2/app/data/models/product_model.dart';
import 'package:mod2/app/data/services/product_dio_service.dart';

class ProductController extends GetxController {
  final ProductDioService productService;
  
  ProductController({required this.productService});

  var products = <Product>[].obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs;
  var filteredProducts = <Product>[].obs;
  var selectedCategory = 'Semua'.obs;
  var searchQuery = ''.obs;

  // List kategori unik
  List<String> get categories {
    var allCategories = products.map((p) => p.category).toSet().toList();
    allCategories.insert(0, 'Semua');
    return allCategories;
  }

  @override
  void onInit() {
    fetchProducts();
    super.onInit();
  }

  Future<void> fetchProducts() async {
    try {
      isLoading(true);
      errorMessage('');
      final fetchedProducts = await ProductDioService.fetchProducts();
      products.assignAll(fetchedProducts);
      filteredProducts.assignAll(fetchedProducts);
    } catch (e) {
      errorMessage('Gagal memuat produk: $e');
      products.clear();
      filteredProducts.clear();
    } finally {
      isLoading(false);
    }
  }

  void filterProducts() {
    if (products.isEmpty) return;

    var filtered = products.where((product) {
      // Filter berdasarkan kategori
      final categoryMatch = selectedCategory.value == 'Semua' || 
                           product.category == selectedCategory.value;
      
      // Filter berdasarkan pencarian
      final searchMatch = searchQuery.value.isEmpty ||
                         product.name.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
                         product.description.toLowerCase().contains(searchQuery.value.toLowerCase());
      
      return categoryMatch && searchMatch;
    }).toList();

    filteredProducts.assignAll(filtered);
  }

  void setCategory(String category) {
    selectedCategory.value = category;
    filterProducts();
  }

  void setSearchQuery(String query) {
    searchQuery.value = query;
    filterProducts();
  }

  void clearFilters() {
    selectedCategory.value = 'Semua';
    searchQuery.value = '';
    filteredProducts.assignAll(products);
  }

  // Get products by category
  List<Product> getProductsByCategory(String category) {
    return products.where((p) => p.category == category).toList();
  }

  // Refresh data
  Future<void> refreshProducts() async {
    await fetchProducts();
  }
}