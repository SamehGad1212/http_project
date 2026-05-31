import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:http_project/features/home/models/product_model.dart';

// ignore: must_be_immutable
class HomeView extends StatelessWidget {
  HomeView({super.key});

  List<ProductModel> products = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("E-Commerce App"),
        centerTitle: true,
        surfaceTintColor: Colors.transparent,
      ),
      body: FutureBuilder(
        future: fetchAllProducts(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          return GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisExtent: 250,
              mainAxisSpacing: 10,
              childAspectRatio: 1,
            ),
            itemCount: 10,
            itemBuilder: (BuildContext context, int index) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: GestureDetector(
                  onTap: () {
Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Scaffold(
                          appBar: AppBar(),
                          body: Column(
                            children: [
                              Image.network(products[index].thumbnail),
                              Text(products[index].title),
                              Text('${products[index].price} \$'),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    margin: const EdgeInsets.all(10),
                    color: Colors.white,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Image.network(
                          products[index].thumbnail,
                          height: 150,
                          width: 120,
                          fit: BoxFit.fill,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(products[index].title),
                            Text(
                              '${products[index].price} \$',
                              style: TextStyle(color: Colors.blue),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  fetchAllProducts() async {
    Response response = await Dio().get('https://dummyjson.com/products');
    for (int i = 0; i < response.data['products'].length; i++) {
      ProductModel productModel = ProductModel.fromJson(
        response.data['products'][i],
      );
      products.add(productModel);
      // setState(() {});
    }

    // List<ProductModel> productsList = (response.data['products'] as List)
    //     .map((e) => ProductModel.fromJson(e))
    //     .toList();
    // setState(() {});
  }
}
