import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test_application/product_datamodel/product_model.dart';

class ProductItemView extends StatelessWidget {
  const ProductItemView({super.key, required this._productModel});
  final ProductModel _productModel;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(left: 8, right: 8, bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(4),
        side: BorderSide.none,
      ),
      elevation: 3,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 20.0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: Image.network(_productModel.thumbnail)),
                Expanded(
                  child: Column(
                    children: [
                      Text(_productModel.title, style: TextStyle(fontSize: 20)),
                      Text(
                        _productModel.description,
                        style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
