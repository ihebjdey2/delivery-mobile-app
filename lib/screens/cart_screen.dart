// lib/screens/cart_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../providers/order_provider.dart';
import 'order_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final orderProvider = Provider.of<OrderProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Cart'),
      ),
      body: cartProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : cartProvider.errorMessage != null
          ? Center(child: Text(cartProvider.errorMessage!))
          : cartProvider.cart == null ||
          cartProvider.cart!.products.isEmpty
          ? const Center(child: Text('Your cart is empty.'))
          : Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cartProvider.cart!.products.length,
              itemBuilder: (context, index) {
                var cartItem = cartProvider.cart!.products[index];
                return ListTile(
                  leading: cartItem.productId.imageUrl != null
                      ? Image.network(
                    cartItem.productId.imageUrl!,
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                  )
                      : const Icon(Icons.image),
                  title: Text(cartItem.productId.name),
                  subtitle: Text(
                      'Quantity: ${cartItem.quantity}\nPrice: \$${(cartItem.productId.price * cartItem.quantity).toStringAsFixed(2)}'),
                  isThreeLine: true,
                  trailing: IconButton(
                    icon: const Icon(Icons.remove_circle),
                    onPressed: () {
                      cartProvider
                          .removeFromCart(cartItem.productId.id)
                          .then((_) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content:
                              Text('Removed from Cart')),
                        );
                      }).catchError((error) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content:
                              Text('Failed to remove item')),
                        );
                      });
                    },
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: () async {
                // Navigate to Order Screen to place order
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const OrderScreen()),
                );
              },
              child: const Text('Place Order'),
            ),
          ),
        ],
      ),
    );
  }
}
