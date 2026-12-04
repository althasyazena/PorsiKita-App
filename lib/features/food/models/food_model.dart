
import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';

class FoodModel {
  final String id;
  final String providerId;
  final String name;
  final String category;
  final String description;
  final int portions;
  final int availablePortions;
  final Uint8List imageBytes;
  final String location;
  final String readyTime;
  final String deadline;
  final String status;
  final DateTime createdAt;

  const FoodModel({
    required this.id,
    required this.providerId,
    required this.name,
    required this.category,
    required this.description,
    required this.portions,
    required this.availablePortions,
    required this.imageBytes,
    required this.location,
    required this.readyTime,
    required this.deadline,
    required this.status,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'providerId': providerId,
      'name': name,
      'category': category,
      'description': description,
      'portions': portions,
      'availablePortions': availablePortions,
      'imageBytes': Blob(imageBytes),
      'location': location,
      'readyTime': readyTime,
      'deadline': deadline,
      'status': status,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory FoodModel.fromMap(
    String id,
    Map<String, dynamic> map,
  ) {
    return FoodModel(
      id: id,
      providerId: map['providerId'] ?? '',
      name: map['name'] ?? '',
      category: map['category'] ?? '',
      description: map['description'] ?? '',
      portions: map['portions'] ?? 0,
      availablePortions: map['availablePortions'] ?? 0,
      imageBytes: (map['imageBytes'] as Blob).bytes,
      location: map['location'] ?? '',
      readyTime: map['readyTime'] ?? '',
      deadline: map['deadline'] ?? '',
      status: map['status'] ?? 'available',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ??
          DateTime.now(),
    );
  }
}