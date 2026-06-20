// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delivery_status.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeliveryStatus _$DeliveryStatusFromJson(Map<String, dynamic> json) =>
    DeliveryStatus(
      id: json['_id'] as String,
      orderId: OrderId.fromJson(json['orderId'] as Map<String, dynamic>),
      address: json['address'] as String,
      status: json['status'] as String,
      deliveryDate: json['deliveryDate'] == null
          ? null
          : DateTime.parse(json['deliveryDate'] as String),
    );

Map<String, dynamic> _$DeliveryStatusToJson(DeliveryStatus instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'orderId': instance.orderId,
      'address': instance.address,
      'status': instance.status,
      'deliveryDate': instance.deliveryDate?.toIso8601String(),
    };

OrderId _$OrderIdFromJson(Map<String, dynamic> json) => OrderId(
      id: json['_id'] as String,
      products: (json['products'] as List<dynamic>)
          .map((e) => Product.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalAmount: (json['totalAmount'] as num).toDouble(),
      status: json['status'] as String,
      orderDate: DateTime.parse(json['orderDate'] as String),
    );

Map<String, dynamic> _$OrderIdToJson(OrderId instance) => <String, dynamic>{
      '_id': instance.id,
      'products': instance.products,
      'totalAmount': instance.totalAmount,
      'status': instance.status,
      'orderDate': instance.orderDate.toIso8601String(),
    };

Product _$ProductFromJson(Map<String, dynamic> json) => Product(
      productId: json['productId'] as String,
      quantity: (json['quantity'] as num).toInt(),
    );

Map<String, dynamic> _$ProductToJson(Product instance) => <String, dynamic>{
      'productId': instance.productId,
      'quantity': instance.quantity,
    };
