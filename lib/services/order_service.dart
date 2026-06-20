// lib/services/order_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/order.dart';
import 'api_service.dart';

class OrderService {
  final String _baseUrl = '${ApiService.baseUrl}/orders';

  Future<void> createOrder(Order order, String address) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/create'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'products': order.products
            .map((item) => {'productId': item.productId, 'quantity': item.quantity})
            .toList(),
        'totalAmount': order.totalAmount,
        'address': address,
      }),
    );

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception('Failed to create order');
    }
  }

  Future<List<Order>> getOrders() async {
    final response = await http.get(Uri.parse(_baseUrl));

    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Order.fromJson(json)).toList();
    } else {
      throw Exception('Failed to retrieve orders');
    }
  }
}
