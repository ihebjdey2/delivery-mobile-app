// lib/services/delivery_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/delivery_status.dart';
import 'api_service.dart';

class DeliveryService {
  final String _baseUrl = '${ApiService.baseUrl}/delivery';

  // Fetch delivery status by orderId
  Future<DeliveryStatus> getDeliveryStatus(String orderId) async {
    final response = await http.get(Uri.parse('$_baseUrl/$orderId'));

    if (response.statusCode == 200) {
      return DeliveryStatus.fromJson(jsonDecode(response.body));
    } else {
      final errorResponse = jsonDecode(response.body);
      throw Exception(
          'Failed to load delivery status: ${errorResponse['message']}');
    }
  }

  // Update delivery status
  Future<DeliveryStatus> updateDeliveryStatus(
      String orderId, String newStatus) async {
    final response = await http.put(
      Uri.parse('$_baseUrl/update'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'orderId': orderId,
        'status': newStatus,
      }),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return DeliveryStatus.fromJson(jsonDecode(response.body));
    } else {
      final errorResponse = jsonDecode(response.body);
      throw Exception(
          'Failed to update delivery status: ${errorResponse['message']}');
    }
  }
}
