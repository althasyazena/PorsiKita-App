import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../repositories/auth_repository.dart';

// Menyediakan AuthRepository ke seluruh aplikasi
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository();
});

// Memantau status login pengguna secara otomatis
final authStateProvider = StreamProvider<User?>((ref) {
  return FirebaseAuth.instance.authStateChanges();
});