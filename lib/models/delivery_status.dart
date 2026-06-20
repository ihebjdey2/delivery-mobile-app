import 'package:json_annotation/json_annotation.dart';

part 'delivery_status.g.dart';

@JsonSerializable()
class DeliveryStatus {
  @JsonKey(name: '_id')
  final String id; // Mapped from '_id'

  final OrderId orderId; // Now it's an object instead of String
  final String address;
  final String status;
  final DateTime? deliveryDate;

  DeliveryStatus({
    required this.id,
    required this.orderId,
    required this.address,
    required this.status,
    this.deliveryDate,
  });

  factory DeliveryStatus.fromJson(Map<String, dynamic> json) =>
      _$DeliveryStatusFromJson(json);

  Map<String, dynamic> toJson() => _$DeliveryStatusToJson(this);
}

// This represents the 'orderId' object inside the delivery status.
@JsonSerializable()
class OrderId {
  @JsonKey(name: '_id')
  final String id; // Mapped from '_id'

  // If you want to include more properties related to 'orderId', you can add them here
  final List<Product> products;
  final double totalAmount;
  final String status;
  final DateTime orderDate;

  OrderId({
    required this.id,
    required this.products,
    required this.totalAmount,
    required this.status,
    required this.orderDate,
  });

  factory OrderId.fromJson(Map<String, dynamic> json) => _$OrderIdFromJson(json);

  Map<String, dynamic> toJson() => _$OrderIdToJson(this);
}

// The 'Product' model
@JsonSerializable()
class Product {
  final String productId;
  final int quantity;

  Product({
    required this.productId,
    required this.quantity,
  });

  factory Product.fromJson(Map<String, dynamic> json) => _$ProductFromJson(json);

  Map<String, dynamic> toJson() => _$ProductToJson(this);
}
