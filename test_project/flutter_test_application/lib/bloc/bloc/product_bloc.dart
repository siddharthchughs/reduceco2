import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_test_application/bloc/bloc/product_state.dart';
import 'package:flutter_test_application/init_getit.dart';
import 'package:flutter_test_application/repo/product_usecase.dart';

part 'product_event.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final GetProductsUsecase productsUsecase = getIt<GetProductsUsecase>();

  ProductBloc() : super(ProductModelFinalState()) {
    on<ProductsLoadedEvent>(_fetchProducts);
  }

  bool get _isBusy =>
      state.uiState == ProductUIState.loading ||
      state.uiState == ProductUIState.loaded;

  Future<void> _fetchProducts(
    ProductsLoadedEvent event,
    Emitter<ProductState> emit,
  ) async {
    if (_isBusy) return;
    emit(state.copyWith(uistate: ProductUIState.loading));
    try {
      var products = await productsUsecase(ProductsParams(limit: 10));

      products.fold(
        (failure) {
          return emit(state.copyWith(uistate: ProductUIState.failure));
        },
        (productsSuccess) {
          return emit(
            state.copyWith(
              uistate: ProductUIState.loaded,
              products: productsSuccess,
            ),
          );
        },
      );
    } on SocketException {
      emit(state);
    }
  }
}
