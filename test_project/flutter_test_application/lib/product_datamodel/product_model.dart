import 'package:fpdart/fpdart.dart';

class ProductModel {
  const ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.images,
    required this.thumbnail,
  });
  final int id;
  final String title;
  final String description;
  final String thumbnail;
  final List<dynamic> images;

  factory ProductModel.fromJson(Map mapJson) {
    final imagesList = List.from(mapJson['images'] as List<dynamic>)
        .map((e) => e)
        .toList();

    return ProductModel(
      id: mapJson['id'],
      title: mapJson['title'],
      description: mapJson['description'],
      thumbnail: mapJson['thumbnail'],
      images: imagesList,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['description'] = description;

    return data;
  }
}
