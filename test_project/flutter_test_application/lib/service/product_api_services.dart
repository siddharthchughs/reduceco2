import 'dart:convert';

import 'package:flutter_test_application/product_datamodel/product_model.dart';
import 'package:flutter_test_application/repo/product_remote_datasource.dart';
import 'package:http/http.dart' as http;

class ProductApiServices implements ProductRemoteDatasource {
  @override
  Future<List<ProductModel>> getProducts({required int limit}) async {
    final url = Uri.parse('https://dummyjson.com/products?limit=${limit}');
    final response = await http.get(url).timeout(Duration(seconds: 4));
    print('Products:: ${response.body}');
    switch (response.statusCode) {
      case 200:
        final resultBody = jsonDecode(response.body);
        final productData = resultBody['products'];
        return List.from(
          productData.map((elements) => ProductModel.fromJson(elements)),
        );

      default:
        return throw Exception(
          'Failed to load the products:: ${response.statusCode}',
        );
    }

    // if (response.statusCode == 200) {
    //   final dataResponse = jsonDecode(response.body);
    //   return List.from(
    //     dataResponse['products'].map(
    //       (elements) => ProductModel.fromJson(elements),
    //     ),
    //   );
    // } else {
    //   throw Exception('Failed to load the products:: ${response.statusCode}');
    // }
  }
}
