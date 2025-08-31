import 'dart:math';

import 'package:app1/feature/home/model/productModel.dart';
import 'package:dio/dio.dart';

Future<List<ProductModel>> getData() async {
  final Dio dio = Dio();
  var response = await dio.get("https://dummyjson.com/products?limit=10");
  print(response);
  List data = response.data["products"];

  List<ProductModel> product = data
      .map((e) => ProductModel.fromJson(e))
      .toList();
  print(product[0].title);
  return product;
}
