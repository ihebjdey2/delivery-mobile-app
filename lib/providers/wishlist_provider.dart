// lib/providers/wishlist_provider.dart
import 'package:flutter/material.dart';
import '../models/wishlist.dart';
import '../services/wishlist_service.dart';

class WishlistProvider with ChangeNotifier {
  final WishlistService _wishlistService = WishlistService();
  Wishlist? _wishlist;
  bool _isLoading = false;
  String? _errorMessage;

  Wishlist? get wishlist => _wishlist;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchWishlist() async {
    _isLoading = true;
    notifyListeners();

    try {
      _wishlist = await _wishlistService.getWishlist();
      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString();
      _wishlist = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addToWishlist(String productId) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _wishlistService.addToWishlist(productId);
      await fetchWishlist();
      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> removeFromWishlist(String productId) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _wishlistService.removeFromWishlist(productId);
      await fetchWishlist();
      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
