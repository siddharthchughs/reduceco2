import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test_application/bloc/bloc/product_bloc.dart';
import 'package:flutter_test_application/bloc/bloc/product_state.dart';
import 'package:flutter_test_application/presentation/widget/product_item/product_item_view.dart';

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ProductView();
  }
}

class ProductView extends StatefulWidget {
  const ProductView({super.key});

  @override
  State<ProductView> createState() => _ProductView();
}

class _ProductView extends State<ProductView> {
  @override
  void initState() {
    super.initState();
    context.read<ProductBloc>().add(ProductsLoadedEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Products')),
      body: BlocBuilder<ProductBloc, ProductState>(
        builder: (context, state) {
          switch (state.uiState) {
            case ProductUIState.intial:
              return const Center(child: Text('No Products Yet Loaded'));
            case ProductUIState.loading:
              return const Center(child: CircularProgressIndicator.adaptive());
            case ProductUIState.loaded:
              return ListView.builder(
                padding: EdgeInsets.fromLTRB(16, 10, 16, 0),
                itemCount: state.products.length,
                itemBuilder: (context, index) {
                  print(
                    'Loaded movies loading more CP: ${state.products.length}',
                  );
                  return ProductItemView(productModel: state.products[index]);

                  // MovieItemWidgetRppvdr(
                  //   moviesModel: state is MoviesLoadedState
                  //       ? state.movieList[index]
                  //       : (state as MoviesLoadingMoreState).movieList[index],
                  // );
                },
              );
            case ProductUIState.failure:
              throw UnimplementedError();
          }
        },
      ),
    );
  }
}
