import 'dart:io';

import 'package:flutter_test_application/constant/exception.dart';
import 'package:flutter_test_application/constant/failure.dart';
import 'package:flutter_test_application/product_datamodel/product_model.dart';
import 'package:flutter_test_application/repo/product_remote_datasource.dart';
import 'package:flutter_test_application/repo/product_repo.dart';
import 'package:fpdart/fpdart.dart';

class ProductImpl implements ProductRepo {
  const ProductImpl({required ProductRemoteDatasource productRemoteDataSource})
    : _productRemoteDataSource = productRemoteDataSource;
  final ProductRemoteDatasource _productRemoteDataSource;

  @override
  Future<Either<Failures, List<ProductModel>>> getProductInfo({
    required int limit,
  }) async {
    try {
      final result = await _productRemoteDataSource.getProducts(limit: limit);
      return Right(result);
    } on UnknownException catch (e) {
      return Left(UnknownFailure(message: e.message));
    }
  }
}
