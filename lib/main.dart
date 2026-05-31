import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:http_project/features/auth/views/login_view.dart';
import 'package:http_project/features/home/models/product_model.dart';
// import 'package:http/http.dart' as http;

void main() async {
  // var url = Uri.https('dummyjson.com', '/products');
  // var response = await http.get(url);
  // // print(response.headers);
  // print(response.statusCode);
  // print(response.body);

  Dio dio = Dio();

  var response = await dio.get('https://dummyjson.com/products');

  ProductModel productModel = ProductModel.fromJson(
    response.data['products'][0],
  );
  print(productModel.title);

  runApp(const ECommerceApp());
}

class ECommerceApp extends StatelessWidget {
  const ECommerceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: LoginView());
  }
}
