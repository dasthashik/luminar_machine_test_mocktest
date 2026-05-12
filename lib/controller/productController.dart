import 'package:flutter/material.dart';
import 'package:luminar_machine_test_mocktest/model/RespProducts.dart';
import 'package:luminar_machine_test_mocktest/services/apiservice.dart';

class CartItem {
  final Products product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});
}

class Productcontroller extends ChangeNotifier {
  final Apiservice _apiService = Apiservice();

  List<Products> productList = [];
  List<Products> _allProducts = [];

  int _skip = 0;
  final int _limit = 10;

  bool isLoading = false;
  bool hasMore = true;
  String currentQuery = "";

  List<CartItem> cartItems = [];

  int get cartCount => cartItems.fold(0, (sum, item) => sum + item.quantity);

  double get totalAmount => cartItems.fold(0.0, (sum, item) => sum + ((item.product.price ?? 0) * item.quantity));

  void addToCart(Products product, {int quantity = 1}) {
    int index = cartItems.indexWhere((item) => item.product.id == product.id);
    if (index != -1) {
      cartItems[index].quantity += quantity;
    } else {
      cartItems.add(CartItem(product: product, quantity: quantity));
    }
    notifyListeners();
  }

  void removeAll() {
    cartItems.clear();
    notifyListeners();
  }

  void removeFromCart(Products product) {
    cartItems.removeWhere((item) => item.product.id == product.id);
    notifyListeners();
  }

  Future<void> fetchProducts({bool isRefresh = false}) async {
    if (isLoading || (!isRefresh && !hasMore)) return;


    try {
      isLoading = true;
      if (isRefresh) {
        _skip = 0;
        hasMore = true;
      }
      notifyListeners();

      final newProducts = await _apiService.fetchProducts(
        skip: _skip,
        limit: _limit,
      );

      if (isRefresh) {
        _allProducts = newProducts;
      } else {
        _allProducts.addAll(newProducts);
      }

      hasMore = newProducts.length == _limit;
      _skip = _allProducts.length;

      _applySearch();
    } catch (e) {
      debugPrint("Error: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refresh() => fetchProducts(isRefresh: true);

  void querySearch(String query) {
    currentQuery = query;
    _applySearch();
    notifyListeners();
  }

  void _applySearch() {
    if (currentQuery.isEmpty) {
      productList = List.from(_allProducts);
    } else {
      productList = _allProducts
          .where(
            (e) => (e.title ?? '').toLowerCase().contains(
              currentQuery.toLowerCase(),
            ),
          )
          .toList();
    }
  }
}
