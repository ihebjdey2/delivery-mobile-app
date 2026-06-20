// lib/providers/delivery_provider.dart
import 'package:flutter/material.dart';
import '../models/delivery_status.dart';
import '../services/delivery_service.dart';

class DeliveryProvider with ChangeNotifier {
  final DeliveryService _deliveryService = DeliveryService();
  DeliveryStatus? _deliveryStatus;
  bool _isLoading = false;
  String? _errorMessage;

  DeliveryStatus? get deliveryStatus => _deliveryStatus;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // Fetch delivery status by orderId
  Future<void> fetchDeliveryStatus(String orderId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _deliveryStatus = await _deliveryService.getDeliveryStatus(orderId);
    } catch (e) {
      _errorMessage = e.toString();
      _deliveryStatus = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Update delivery status
  Future<void> updateDeliveryStatus(
      String orderId, String newStatus) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _deliveryStatus =
      await _deliveryService.updateDeliveryStatus(orderId, newStatus);
    } catch (e) {
      _errorMessage = e.toString();
      _deliveryStatus = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Clear delivery status
  void clearDeliveryStatus() {
    _deliveryStatus = null;
    _errorMessage = null;
    notifyListeners();
  }
}
