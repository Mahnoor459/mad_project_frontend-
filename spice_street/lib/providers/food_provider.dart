import 'package:flutter/material.dart';
import '../models/food_item.dart';
import '../services/api_service.dart';

class FoodProvider with ChangeNotifier {
  List<FoodItem> _items = [];
  List<Map<String, dynamic>> _cart = [];
  bool _isLoading = false;

  List<FoodItem> get items => _items;
  List<Map<String, dynamic>> get cart => _cart;
  bool get isLoading => _isLoading;

  final ApiService _api = ApiService();

  // Load food from API
  Future<void> getFoods() async {
    _isLoading = true;
    notifyListeners();
    try {
      _items = await _api.fetchFoods();
    } catch (e) {
      print("Error fetching food: $e");
    }
    _isLoading = false;
    notifyListeners();
  }

  // Add to local cart and notify UI
  void addToCartLocal(FoodItem food, int qty) {
    _cart.add({"product": food, "quantity": qty});
    notifyListeners();
  }

  // Calculate Total Price
  double get totalAmount {
    double total = 0.0;
    for (var item in _cart) {
      total += (item['product'] as FoodItem).price * item['quantity'];
    }
    return total;
  }

  // Function to remove a specific item from the cart list
  void removeFromCart(int index) {
    _cart.removeAt(index);
    notifyListeners(); // This refreshes the UI automatically
  }
}