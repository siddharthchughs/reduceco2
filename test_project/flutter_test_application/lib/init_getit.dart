import 'package:flutter_test_application/bloc/bloc/product_bloc.dart';
import 'package:flutter_test_application/service/product_api_services.dart';
import 'package:flutter_test_application/repo/product_impl.dart';
import 'package:flutter_test_application/repo/product_remote_datasource.dart';
import 'package:flutter_test_application/repo/product_repo.dart';
import 'package:flutter_test_application/repo/product_usecase.dart';
import 'package:get_it/get_it.dart';

final GetIt getIt = GetIt.instance;

void initializeDependencies() {
  getIt.registerLazySingleton<ProductApiServices>(() => ProductApiServices());
  getIt.registerLazySingleton<ProductRemoteDatasource>(
    () => ProductApiServices(),
  );
  getIt.registerLazySingleton<ProductRepo>(
    () =>
        ProductImpl(productRemoteDataSource: getIt<ProductRemoteDatasource>()),
  );
  getIt.registerLazySingleton<GetProductsUsecase>(
    () => GetProductsUsecase(productRepo: getIt<ProductRepo>()),
  );
  getIt.registerLazySingleton<ProductBloc>(() => ProductBloc());
}
