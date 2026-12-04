
import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/claim_model.dart';

class ClaimRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _claimCollection =>
      _firestore.collection('claims');

  // Menambahkan klaim baru
  Future<String> addClaim(ClaimModel claim) async {
    final docRef = await _claimCollection.add(claim.toMap());
    return docRef.id;
  }

  // Mengambil semua klaim untuk Provider
  Stream<List<ClaimModel>> getProviderClaims(String providerId) {
    return _claimCollection
        .where('providerId', isEqualTo: providerId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return ClaimModel.fromMap(doc.id, doc.data());
      }).toList();
    });
  }

  // Mengubah status klaim
  Future<void> updateClaimStatus(
    String claimId,
    String status,
  ) async {
    await _claimCollection.doc(claimId).update({
      'status': status,
    });
  }
}