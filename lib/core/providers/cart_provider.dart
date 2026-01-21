import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../../data/models/models.dart';

/// Cart Provider for managing shopping cart state
class CartProvider extends ChangeNotifier {
  static const String _cartKey = 'shopping_cart';
  Cart _cart = Cart(items: []);
  SharedPreferences? _prefs;

  CartProvider() {
    _loadCart();
  }

  Cart get cart => _cart;

  int get itemCount => _cart.itemCount;

  double get total => _cart.total;

  bool get isEmpty => _cart.isEmpty;

  List<CartItem> get items => _cart.items;

  Future<void> _loadCart() async {
    _prefs = await SharedPreferences.getInstance();
    final cartJson = _prefs?.getString(_cartKey);
    if (cartJson != null) {
      try {
        final cartData = json.decode(cartJson);
        _cart = Cart.fromJson(cartData);
        notifyListeners();
      } catch (e) {
        // If there's an error loading the cart, start with empty cart
        _cart = Cart(items: []);
      }
    }
  }

  Future<void> _saveCart() async {
    _prefs ??= await SharedPreferences.getInstance();
    final cartJson = json.encode(_cart.toJson());
    await _prefs!.setString(_cartKey, cartJson);
  }

  Future<void> addItem({
    required String productId,
    required String productName,
    required double price,
    String? imageUrl,
    String? category,
    int quantity = 1,
  }) async {
    final existingIndex =
        _cart.items.indexWhere((item) => item.productId == productId);

    if (existingIndex >= 0) {
      // Update quantity if item already exists
      final updatedItems = List<CartItem>.from(_cart.items);
      updatedItems[existingIndex] = updatedItems[existingIndex].copyWith(
        quantity: updatedItems[existingIndex].quantity + quantity,
      );
      _cart = _cart.copyWith(items: updatedItems);
    } else {
      // Add new item
      final newItem = CartItem(
        productId: productId,
        productName: productName,
        price: price,
        quantity: quantity,
        imageUrl: imageUrl,
        category: category,
      );
      _cart = _cart.copyWith(items: [..._cart.items, newItem]);
    }

    await _saveCart();
    notifyListeners();
  }

  Future<void> removeItem(String productId) async {
    final updatedItems =
        _cart.items.where((item) => item.productId != productId).toList();
    _cart = _cart.copyWith(items: updatedItems);
    await _saveCart();
    notifyListeners();
  }

  Future<void> updateQuantity(String productId, int quantity) async {
    if (quantity <= 0) {
      await removeItem(productId);
      return;
    }

    final updatedItems = _cart.items.map((item) {
      if (item.productId == productId) {
        return item.copyWith(quantity: quantity);
      }
      return item;
    }).toList();

    _cart = _cart.copyWith(items: updatedItems);
    await _saveCart();
    notifyListeners();
  }

  Future<void> incrementQuantity(String productId) async {
    final item = _cart.items.firstWhere((item) => item.productId == productId);
    await updateQuantity(productId, item.quantity + 1);
  }

  Future<void> decrementQuantity(String productId) async {
    final item = _cart.items.firstWhere((item) => item.productId == productId);
    await updateQuantity(productId, item.quantity - 1);
  }

  Future<void> clearCart() async {
    _cart = Cart(items: []);
    await _saveCart();
    notifyListeners();
  }

  Future<void> setDeliveryCharge(double charge) async {
    _cart = _cart.copyWith(deliveryCharge: charge);
    await _saveCart();
    notifyListeners();
  }

  Future<void> setTaxRate(double rate) async {
    _cart = _cart.copyWith(taxRate: rate);
    await _saveCart();
    notifyListeners();
  }

  bool hasItem(String productId) {
    return _cart.items.any((item) => item.productId == productId);
  }

  int getItemQuantity(String productId) {
    final item = _cart.items.firstWhere(
      (item) => item.productId == productId,
      orElse: () => CartItem(
        productId: '',
        productName: '',
        price: 0,
        quantity: 0,
      ),
    );
    return item.quantity;
  }
}
