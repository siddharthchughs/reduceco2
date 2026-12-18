import 'package:equatable/equatable.dart';
import 'package:flutter_test_application/product_datamodel/product_model.dart';

enum ProductUIState { intial, loading, loaded, failure }

class ProductState extends Equatable {
  const ProductState({
    this.uiState = ProductUIState.intial,
    this.products = const [],
  });

  final ProductUIState uiState;
  final List<ProductModel> products;

  @override
  List<Object?> get props => [uiState, products];

  ProductState copyWith({
    ProductUIState? uistate,
    List<ProductModel>? products,
  }) {
    return ProductState(
      uiState: uistate ?? uiState,
      products: products ?? this.products,
    );
  }
}

final class ProductModelFinalState extends ProductState {}
