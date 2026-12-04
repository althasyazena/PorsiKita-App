
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/claim_model.dart';
import '../repositories/claim_repository.dart';

final claimRepositoryProvider = Provider<ClaimRepository>((ref) {
  return ClaimRepository();
});

final providerClaimsProvider =
    StreamProvider.family<List<ClaimModel>, String>((ref, providerId) {
  return ref
      .watch(claimRepositoryProvider)
      .getProviderClaims(providerId);
});