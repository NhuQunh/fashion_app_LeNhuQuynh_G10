import 'package:cloud_firestore/cloud_firestore.dart';

class ProductModel {
  final String id;
  final String name;
  final double price;
  final int quantity;
  final String imageUrl;
  final String description;
  final String category;

  const ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.quantity,
    required this.imageUrl,
    required this.description,
    required this.category,
  });

  factory ProductModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>?;
    final image = _readFirstString(data, [
      'imageUrl',
      'imageURL',
      'image_url',
      'image',
      'thumbnail',
    ]);

    return ProductModel(
      id: doc.id,
      name: (data?['name'] as String?) ?? '',
      price: (data?['price'] as num?)?.toDouble() ?? 0.0,
      quantity: _readInt(data?['quantity']),
      imageUrl: image,
      description: (data?['description'] as String?) ?? '',
      category: (data?['category'] as String?) ?? '',
    );
  }

  static int _readInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) {
      return int.tryParse(value.trim()) ?? 0;
    }
    return 0;
  }

  static String _readFirstString(
    Map<String, dynamic>? data,
    List<String> keys,
  ) {
    if (data == null) return '';

    for (final key in keys) {
      final value = data[key];
      if (value == null) continue;

      final parsed = value.toString().trim();
      if (parsed.isNotEmpty) {
        return parsed;
      }
    }

    return '';
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'price': price,
      'quantity': quantity,
      'imageUrl': imageUrl,
      'description': description,
      'category': category,
    };
  }
}
