// lib/screens/wishlist_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/wishlist_provider.dart';
import '../models/product.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final wishlistProvider = Provider.of<WishlistProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Wishlist'),
      ),
      body: wishlistProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : wishlistProvider.errorMessage != null
          ? Center(child: Text(wishlistProvider.errorMessage!))
          : wishlistProvider.wishlist == null ||
          wishlistProvider.wishlist!.products.isEmpty
          ? const Center(child: Text('Your wishlist is empty.'))
          : ListView.builder(
        itemCount: wishlistProvider.wishlist!.products.length,
        itemBuilder: (context, index) {
          Product product =
          wishlistProvider.wishlist!.products[index];
          return ListTile(
            leading: product.imageUrl != null
                ? Image.network(
              product.imageUrl!,
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            )
                : const Icon(Icons.image),
            title: Text(product.name),
            subtitle:
            Text('\$${product.price.toStringAsFixed(2)}'),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () {
                wishlistProvider
                    .removeFromWishlist(product.id)
                    .then((_) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('Removed from Wishlist')),
                  );
                }).catchError((error) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('Failed to remove item')),
                  );
                });
              },
            ),
            onTap: () {
              // Optionally navigate to product detail
            },
          );
        },
      ),
    );
  }
}
