
import 'package:cloud_firestore/cloud_firestore.dart';

class ClaimModel {
  final String id;
  final String foodId;
  final String providerId;
  final String receiverId;
  final String receiverName;
  final int quantity;
  final String status;
  final DateTime createdAt;

  const ClaimModel({
    required this.id,
    required this.foodId,
    required this.providerId,
    required this.receiverId,
    required this.receiverName,
    required this.quantity,
    required this.status,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'foodId': foodId,
      'providerId': providerId,
      'receiverId': receiverId,
      'receiverName': receiverName,
      'quantity': quantity,
      'status': status,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory ClaimModel.fromMap(
    String id,
    Map<String, dynamic> map,
  ) {
    return ClaimModel(
      id: id,
      foodId: map['foodId'] ?? '',
      providerId: map['providerId'] ?? '',
      receiverId: map['receiverId'] ?? '',
      receiverName: map['receiverName'] ?? '',
      quantity: map['quantity'] ?? 0,
      status: map['status'] ?? 'pending',
      createdAt:
          (map['createdAt'] as Timestamp?)?.toDate() ??
          DateTime.now(),
    );
  }
}