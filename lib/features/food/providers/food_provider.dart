
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/food_model.dart';
import '../repositories/food_repository.dart';

final foodRepositoryProvider = Provider<FoodRepository>((ref) {
  return FoodRepository();
});

// Semua makanan
final allFoodsProvider = StreamProvider<List<FoodModel>>((ref) {
  return ref.watch(foodRepositoryProvider).getAllFoods();
});

// Makanan milik provider
final providerFoodsProvider =
    StreamProvider.family<List<FoodModel>, String>((ref, providerId) {
  return ref.watch(foodRepositoryProvider).getProviderFoods(providerId);
});