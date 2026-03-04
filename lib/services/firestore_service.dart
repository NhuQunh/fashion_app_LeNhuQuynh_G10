import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/product_model.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  bool simulateError = false;

  Future<List<ProductModel>> fetchProducts() async {
    try {
      await Future.delayed(const Duration(seconds: 2));

      if (simulateError) {
        throw Exception('No Internet Connection');
      }

      final QuerySnapshot querySnapshot = await _firestore
          .collection('products')
          .get(const GetOptions(source: Source.server));

      final List<ProductModel> products = querySnapshot.docs
          .map((DocumentSnapshot doc) => ProductModel.fromFirestore(doc))
          .toList();

      return products;
    } catch (error) {
      print('Error fetching products: $error');
      rethrow;
    }
  }
}
