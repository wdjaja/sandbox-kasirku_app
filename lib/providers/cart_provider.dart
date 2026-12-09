import 'package:kasirku_app/models/product_model.dart';
import 'package:material_ui/material_ui.dart';

class CartProvider with ChangeNotifier {
  final List<ProductModel> _items = [];

  List<ProductModel> get item => _items;

  void addToCart(ProductModel item) {
    final existingProduct = product(item.id);

    if (existingProduct != null) {
      item.quantity++;
    } else {
      item.quantity = 1;
      _items.add(item);
    }

    notifyListeners();
  }

  void removeFromCart(ProductModel item) {
    final existingProduct = product(item.id);

    if (existingProduct != null && item.quantity > 1) {
      item.quantity--;
    } else {
      _items.remove(item);
    }

    notifyListeners();
  }

  ProductModel? product(String id) {
    return _items.where((item) => item.id == id).firstOrNull;
  }

  double productQuantity(String id) {
    final existingProduct = product(id);

    if (existingProduct != null) {
      return existingProduct.quantity;
    } else {
      return 0;
    }
  }

  double get totalPrice {
    double total = 0;

    for (var item in _items) {
      total = total + (item.price * item.quantity);
    }
    return total;
  }
}
