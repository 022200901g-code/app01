import 'dart:convert';
import 'package:http/http.dart' as http;

class ProductApiService {
  static Future<Map<String, String>?> getProductByBarcode(
      String barcode) async {
    final url =
        Uri.parse('https://world.openfoodfacts.org/api/v0/product/$barcode.json');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      if (data['status'] == 1) {
        final product = data['product'];

        return {
          'name': product['product_name'] ?? 'Producto sin nombre',
          'unit': product['quantity'] ?? 'unidad',
        };
      }
    }
    return null;
  }
}
