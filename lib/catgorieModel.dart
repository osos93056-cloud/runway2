import 'package:flutter/src/painting/box_fit.dart';

class CatgorieModel {
  final String image;
  final String name;

  CatgorieModel({required this.image, required this.name});
}

class ProductsModel {

  static List<ProductsModel> cart = [];

  final String image;
  final String name;
  final String price;
  bool isfavorite;

  ProductsModel({required this.image, required this.name, required this.price , this.isfavorite = false});

 static List<ProductsModel> products = [
    ProductsModel(
      image: 'assets/Product/image 2.png',
      name: 'Deep gray essential regul..',
      price: '25',
    ),
    ProductsModel(
      image: 'assets/Product/image 3.png',
      name: 'Top man black with Trous..',
      price: '30',
    ),
    ProductsModel(
      image: 'assets/Product/image 1.png',
      name: 'Top man black',
      price: '20',
    ),
    ProductsModel(
      image: 'assets/Product/image 4.png',
      name: 'Gray coat and white T-sh..',
      price: '35',
    ),
  ];


}
