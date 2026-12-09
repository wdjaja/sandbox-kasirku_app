class ProductModel {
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
    this.quantity = 0,
  });
}
