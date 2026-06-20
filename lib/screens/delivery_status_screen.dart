import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/delivery_provider.dart';
import '../widgets/delivery_status_card.dart';  // Adjust the path as necessary

class DeliveryStatusScreen extends StatefulWidget {
  const DeliveryStatusScreen({super.key});

  @override
  _DeliveryStatusScreenState createState() => _DeliveryStatusScreenState();
}

class _DeliveryStatusScreenState extends State<DeliveryStatusScreen> {
  final TextEditingController _orderIdController = TextEditingController();
  final TextEditingController _newStatusController = TextEditingController();

  @override
  void dispose() {
    _orderIdController.dispose();
    _newStatusController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final deliveryProvider = Provider.of<DeliveryProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Delivery Status'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Input for Order ID
              TextField(
                controller: _orderIdController,
                decoration: const InputDecoration(
                  labelText: 'Order ID',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  final orderId = _orderIdController.text.trim();
                  if (orderId.isNotEmpty) {
                    deliveryProvider.fetchDeliveryStatus(orderId);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Please enter an Order ID')),
                    );
                  }
                },
                child: const Text('Fetch Delivery Status'),
              ),
              const SizedBox(height: 20),

              // Display Delivery Status
              if (deliveryProvider.isLoading)
                const Center(child: CircularProgressIndicator())
              else if (deliveryProvider.errorMessage != null)
                Column(
                  children: [
                    Text(
                      'Error: ${deliveryProvider.errorMessage}',
                      style: const TextStyle(color: Colors.red),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () {
                        deliveryProvider.clearDeliveryStatus();
                      },
                      child: const Text('Clear'),
                    ),
                  ],
                )
              else if (deliveryProvider.deliveryStatus != null)
                  DeliveryStatusCard(
                      deliveryStatus: deliveryProvider.deliveryStatus!),
              const SizedBox(height: 20),

              // Input for Updating Status
              if (deliveryProvider.deliveryStatus != null)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Update Delivery Status',
                      style: TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _newStatusController,
                      decoration: const InputDecoration(
                        labelText: 'New Status',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () {
                        final newStatus =
                        _newStatusController.text.trim();
                        final orderId =
                        _orderIdController.text.trim();

                        if (newStatus.isNotEmpty) {
                          // Validate status against enum
                          if (['preparing', 'on the way', 'delivered']
                              .contains(newStatus.toLowerCase())) {
                            deliveryProvider.updateDeliveryStatus(
                                orderId, newStatus.toLowerCase());
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text(
                                      'Invalid status. Must be: preparing, on the way, delivered')),
                            );
                          }
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Please enter a new status')),
                          );
                        }
                      },
                      child: const Text('Update Status'),
                    ),
                    const SizedBox(height: 10),
                    if (deliveryProvider.isLoading)
                      const Center(child: CircularProgressIndicator())
                    else if (deliveryProvider.errorMessage != null)
                      Column(
                        children: [
                          Text(
                            'Error: ${deliveryProvider.errorMessage}',
                            style: const TextStyle(color: Colors.red),
                          ),
                          const SizedBox(height: 10),
                          ElevatedButton(
                            onPressed: () {
                              deliveryProvider.clearDeliveryStatus();
                            },
                            child: const Text('Clear'),
                          ),
                        ],
                      )
                    else if (deliveryProvider.deliveryStatus != null)
                        DeliveryStatusCard(
                            deliveryStatus: deliveryProvider.deliveryStatus!),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
