class ProductModel {
  final String title;
  final String description;
  final List<String> images;
  final double price;
  final double rating;

  ProductModel({
    required this.title,
    required this.description,
    required this.images,
    required this.price,
    required this.rating,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      title: json['title'],
      description: json['description'],
      images: List<String>.from(json["images"]),
      price: double.parse(json['price'].toString()),
      rating: json['rating'],
    );
  }
}
