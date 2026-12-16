import 'package:kasirku_app/models/cartitem_model.dart';
import 'package:material_ui/material_ui.dart';

class CartProvider with ChangeNotifier {
  final List<CartItemModel> _items = [];
  final int _tax = 11;
  int get tax => _tax;

  List<CartItemModel> get item => _items;

  void addToCart(CartItemModel item) {
    final existingProduct = product(item.id);

    if (existingProduct != null) {
      item.copyWith(item.quantity + 1);
    } else {
      _items.add(item);
    }

    notifyListeners();
  }

  void incrementProduct(String id) {
    final index = _items.indexWhere((item) => item.id == id);

    if (index >= 0) {
      _items[index].quantity++;
    }
    notifyListeners();
  }

  void removeFromCart(String id) {
    final existingProduct = product(id);

    if (existingProduct != null && existingProduct.quantity > 1) {
      existingProduct.quantity--;
    } else {
      _items.remove(existingProduct);
    }

    notifyListeners();
  }

  CartItemModel? product(String id) {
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

  double get subPrice {
    double total = 0;

    for (var item in _items) {
      total = total + item.total;
    }
    return total;
  }

  double get totalQuantity {
    double total = 0;

    for (var item in _items) {
      total = total + item.quantity;
    }
    return total;
  }

  double get pajak {
    return subPrice * _tax / 100;
  }

  double get totalPrice {
    final discount = 0;
    return subPrice + pajak - discount;
  }
}
