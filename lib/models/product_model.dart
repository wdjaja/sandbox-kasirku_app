import 'package:kasirku_app/models/cartitem_model.dart';

class ProductModel {
  final String id;
  final String name;
  final double price;
  final String image;

  new({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
  });

  CartItemModel toCart() {
    return CartItemModel(
      id: id,
      name: name,
      price: price,
      image: image,
      quantity: 1,
    );
  }

  Map<String, dynamic> toMap() {
    return {'id': id, 'name': name, 'price': price, 'image': image};
  }

  ProductModel fromMap(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      name: json['name'],
      price: json['price'],
      image: json['image'],
    );
  }
}
