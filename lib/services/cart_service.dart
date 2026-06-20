// lib/services/cart_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/cart.dart';
import 'api_service.dart';

class CartService {
  final String _baseUrl = '${ApiService.baseUrl}/cart';

  Future<void> addToCart(String productId, int quantity) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/add'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'productId': productId, 'quantity': quantity}),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to add to cart');
    }
  }

  Future<Cart> getCart() async {
    final response = await http.get(Uri.parse(_baseUrl));

    if (response.statusCode == 200) {
      return Cart.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to retrieve cart');
    }
  }

  Future<void> removeFromCart(String productId) async {
    final response = await http.delete(
      Uri.parse('$_baseUrl/remove'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'productId': productId}),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to remove from cart');
    }
  }
}
