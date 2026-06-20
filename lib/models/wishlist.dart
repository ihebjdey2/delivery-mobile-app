// lib/models/wishlist.dart
import 'package:json_annotation/json_annotation.dart';
import 'product.dart';

part 'wishlist.g.dart';

@JsonSerializable(explicitToJson: true)
class Wishlist {
  final List<Product> products;

  Wishlist({required this.products});

  factory Wishlist.fromJson(Map<String, dynamic> json) =>
      _$WishlistFromJson(json);
  Map<String, dynamic> toJson() => _$WishlistToJson(this);
}
