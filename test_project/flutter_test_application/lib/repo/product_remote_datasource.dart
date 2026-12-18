import 'package:flutter_test_application/product_datamodel/product_model.dart';

abstract interface class ProductRemoteDatasource {
  Future<List<ProductModel>> getProducts({required int limit});
}
