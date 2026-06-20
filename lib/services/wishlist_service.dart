// lib/services/wishlist_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/wishlist.dart';
import 'api_service.dart';

class WishlistService {
  final String _baseUrl = '${ApiService.baseUrl}/wishlist';

  Future<void> addToWishlist(String productId) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/add'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'productId': productId}),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to add to wishlist');
    }
  }

  Future<Wishlist> getWishlist() async {
    final response = await http.get(Uri.parse(_baseUrl));

    if (response.statusCode == 200) {
      return Wishlist.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to retrieve wishlist');
    }
  }

  Future<void> removeFromWishlist(String productId) async {
    final response = await http.delete(
      Uri.parse('$_baseUrl/remove'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'productId': productId}),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to remove from wishlist');
    }
  }
}
