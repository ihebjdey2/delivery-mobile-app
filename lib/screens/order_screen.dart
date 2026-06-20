// lib/screens/order_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../providers/order_provider.dart';
import '../models/order.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  _OrderScreenState createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  final _formKey = GlobalKey<FormState>();
  String _address = '';

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final orderProvider = Provider.of<OrderProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Place Order'),
      ),
      body: cartProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : cartProvider.errorMessage != null
          ? Center(child: Text(cartProvider.errorMessage!))
          : cartProvider.cart == null || cartProvider.cart!.products.isEmpty
          ? const Center(child: Text('Your cart is empty.'))
          : Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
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
                  );
                },
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Total Amount: \$${cartProvider.cart!.products.fold(0.0, (sum, item) => sum + (item.productId.price * item.quantity)).toStringAsFixed(2)}',
              style: const TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Form(
              key: _formKey,
              child: TextFormField(
                decoration:
                const InputDecoration(labelText: 'Delivery Address'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your address';
                  }
                  return null;
                },
                onSaved: (value) {
                  _address = value!;
                },
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                if (_formKey.currentState!.validate()) {
                  _formKey.currentState!.save();
                  double totalAmount = cartProvider
                      .cart!.products
                      .fold(
                    0.0,
                        (sum, item) =>
                    sum + (item.productId.price * item.quantity),
                  );
                  Order newOrder = Order(
                    id: '', // Backend assigns ID
                    products: cartProvider.cart!.products
                        .map((item) => OrderItem(
                      productId: item.productId.id,
                      quantity: item.quantity,
                    ))
                        .toList(),
                    totalAmount: totalAmount,
                    status: 'pending',
                    orderDate: DateTime.now(),
                  );
                  try {
                    await orderProvider.createOrder(
                        newOrder, _address);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content:
                          Text('Order placed successfully')),
                    );
                    cartProvider.fetchCart(); // Refresh cart
                    Navigator.pop(context);
                  } catch (e) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text('Failed to place order')),
                    );
                  }
                }
              },
              child: const Text('Place Order'),
            ),
          ],
        ),
      ),
    );
  }
}
