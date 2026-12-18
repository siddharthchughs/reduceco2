import 'package:equatable/equatable.dart';
import 'package:flutter_test_application/product_datamodel/product_model.dart';
import 'package:flutter_test_application/repo/product_repo.dart';
import 'package:flutter_test_application/repo/usecase/usecase_interface.dart';
import 'package:fpdart/fpdart.dart';

import '../constant/failure.dart';

class ProductsParams extends Equatable {
  const ProductsParams({required this.limit});

  final int limit;

  @override
  List<Object?> get props => [limit];
}

class GetProductsUsecase
    implements Usecase<List<ProductModel>, ProductsParams> {
  const GetProductsUsecase({required ProductRepo productRepo})
    : _productRepo = productRepo;

  final ProductRepo _productRepo;

  @override
  Future<Either<Failures, List<ProductModel>>> call(
    ProductsParams params,
  ) async {
    return await _productRepo.getProductInfo(limit: params.limit);
  }
}
