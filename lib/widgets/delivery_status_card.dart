
import 'package:flutter/material.dart';
import '../models/delivery_status.dart';
class DeliveryStatusCard extends StatelessWidget {
  final DeliveryStatus deliveryStatus;

  const DeliveryStatusCard({super.key, required this.deliveryStatus});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Order ID: ${deliveryStatus.orderId.id}', // Accessing orderId.id
              style: const TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              'Address: ${deliveryStatus.address}',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 10),
            Text(
              'Status: ${deliveryStatus.status}',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 10),
            Text(
              'Delivery Date: ${deliveryStatus.deliveryDate != null ? deliveryStatus.deliveryDate!.toLocal().toString() : 'N/A'}',
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
