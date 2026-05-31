class ProductModel {
  int id;
  String title;
  String thumbnail;
  double price;
  String category;
  String description;

  ProductModel({
    required this.id,
    required this.title,
    required this.thumbnail,
    required this.price,
    required this.category,
    required this.description,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      title: json['title'],
      thumbnail: json['thumbnail'],
      price: json['price'],
      category: json['category'],
      description: json['description'],
    );
  }
}
