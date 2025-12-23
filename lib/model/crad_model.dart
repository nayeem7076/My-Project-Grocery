import 'package:flutter/material.dart';

class CradModel extends ChangeNotifier {
  // list of items on sale (added isFavorite flag)
  final List _shopItems = [
    ["Fast", "10", "lib/images/grocery.jpeg", Colors.green, false],
    ["Biff", "40", "lib/images/biff.jpeg", Colors.green, false],
    ["Biskit", "5", "lib/images/biskit.jpeg", Colors.green, false],
    ["Chiken", "14", "lib/images/chiken.jpeg", Colors.brown, false],
    ["Jam", "70", "lib/images/jam.jpeg", Colors.red, false],
    ["Tomato Sosh", "5", "lib/images/tomato sosh.jpeg", Colors.red, false],
    ["Tomato", "10", "lib/images/tomato.jpeg", Colors.red, false],
  ];

  // List of cart items
  final List _cartItems = [];

  // Getters
  get shopItems => _shopItems;
  get cartItems => _cartItems;

  // Add item to cart
  void addItemToCart(int index) {
    _cartItems.add(_shopItems[index]);
    notifyListeners();
  }

  // Remove item from cart
  void removeItemFromCart(int index) {
    _cartItems.removeAt(index);
    notifyListeners();
  }

  // Toggle favorite status
  void toggleFavorite(int index) {
    _shopItems[index][4] = !_shopItems[index][4]; // toggle isFavorite
    notifyListeners();
  }

  // Get favorite items
  List get favoriteItems {
    return _shopItems.where((item) => item[4] == true).toList();
  }

  // Calculate total price
  String calculateTotal() {
    double totalPrice = 0;
    for (int i = 0; i < _cartItems.length; i++) {
      totalPrice += double.parse(_cartItems[i][1]);
    }
    return totalPrice.toStringAsFixed(2);
  }
}
