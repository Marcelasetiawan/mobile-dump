import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:mod2/app/data/models/product_model.dart';

class ProductHttpService {
  // YOUR MOCKAPI endpoint
  static const String endpoint =
      'https://68fe3e347c700772bb133f00.mockapi.io/api/v1/products';

  /// Fetch products using package:http
  static Future<List<Product>> fetchProducts() async {
    final stopwatch = Stopwatch()..start();
    try {
      final res = await http.get(Uri.parse(endpoint));
      stopwatch.stop();
      print('HTTP: elapsed ${stopwatch.elapsedMilliseconds} ms');

      if (res.statusCode == 200) {
        final List data = jsonDecode(res.body) as List;
        return data
            .map((e) => Product.fromJson(e as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception('HTTP Error ${res.statusCode}');
      }
    } catch (e) {
      stopwatch.stop();
      print('HTTP: error after ${stopwatch.elapsedMilliseconds} ms -> $e');
      rethrow;
    }
  }
}
