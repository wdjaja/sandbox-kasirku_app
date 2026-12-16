class CartItemModel {
  final String id;
  final String name;
  final double price;
  final String image;
  double quantity;

  new({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.quantity,
  });

  double get total => price * quantity;

  CartItemModel copyWith(double quantity) {
    return CartItemModel(
      id: id,
      name: name,
      price: price,
      image: image,
      quantity: quantity,
    );
  }
}
