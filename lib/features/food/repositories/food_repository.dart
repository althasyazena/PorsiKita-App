
import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/food_model.dart';

class FoodRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _foodCollection =>
      _firestore.collection('foods');

  Future<String> addFood(FoodModel food) async {
    final docRef = await _foodCollection.add(food.toMap());
    return docRef.id;
  }

  Stream<List<FoodModel>> getAllFoods() {
    return _foodCollection
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return FoodModel.fromMap(doc.id, doc.data());
      }).toList();
    });
  }

  Stream<List<FoodModel>> getProviderFoods(String providerId) {
    return _foodCollection
        .where('providerId', isEqualTo: providerId)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return FoodModel.fromMap(doc.id, doc.data());
      }).toList();
    });
  }

  Future<void> updateFood(
    String foodId,
    Map<String, dynamic> data,
  ) async {
    await _foodCollection.doc(foodId).update(data);
  }

  Future<void> deleteFood(String foodId) async {
    await _foodCollection.doc(foodId).delete();
  }
}