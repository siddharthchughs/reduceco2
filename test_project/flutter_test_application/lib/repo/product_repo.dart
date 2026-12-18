import 'package:flutter_test_application/product_datamodel/product_model.dart';
import 'package:fpdart/fpdart.dart';

import '../constant/failure.dart';

abstract interface class ProductRepo {
  Future<Either<Failures, List<ProductModel>>> getProductInfo({
    required int limit,
  });
}
