// lib/providers/product_provider.dart
import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/product_service.dart';

class ProductProvider with ChangeNotifier {
  final ProductService _productService = ProductService();
  List<Product> _products = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Product> get products => _products;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchAllProducts() async {
    _isLoading = true;
    notifyListeners();
    print('Fetching all products...'); // Debugging

    try {
      _products = await _productService.getAllProducts();
      _errorMessage = null;
      print('Fetched ${_products.length} products.'); // Debugging
    } catch (e) {
      _errorMessage = e.toString();
      _products = [];
      print('Error fetching products: $_errorMessage'); // Debugging
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addProduct(Product product) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _productService.addProduct(product);
      _products.add(product);
      _errorMessage = null;
      print('Product added: ${product.name}'); // Debugging
    } catch (e) {
      _errorMessage = e.toString();
      print('Error adding product: $_errorMessage'); // Debugging
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
