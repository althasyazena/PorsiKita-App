
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../widgets/auth_header.dart';
import '../widgets/auth_switch_text.dart';
import '../widgets/register_form.dart';
import '../widgets/auth_social_section.dart';
import '../repositories/auth_repository.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  Future<void> _signUpWithGoogle(BuildContext context) async {
    try {
      final userCredential =
          await AuthRepository().signInWithGoogle();

      final user = userCredential.user!;

      final userDoc = FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid);

      final snapshot = await userDoc.get();

      final isNewUser = !snapshot.exists;

      if (isNewUser) {
        await userDoc.set({
          'uid': user.uid,
          'name': user.displayName ?? '',
          'email': user.email ?? '',
          'phone': user.phoneNumber ?? '',
          'createdAt': FieldValue.serverTimestamp(),
        });
      }

      if (!context.mounted) return;

      await showDialog(
        context: context,
        builder: (dialogContext) {
          return AlertDialog(
            title: Text(
              isNewUser ? 'Registrasi Berhasil!' : 'Berhasil Masuk!',
            ),
            content: Text(
              isNewUser
                  ? 'Akun Google kamu berhasil didaftarkan. Yuk, pilih peran untuk mulai menggunakan PorsiKita!'
                  : 'Kamu berhasil masuk menggunakan akun Google.',
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(dialogContext);
                },
                child: const Text('Lanjutkan'),
              ),
            ],
          );
        },
      );

      if (!context.mounted) return;

      Navigator.pushReplacementNamed(
        context,
        '/role-selection',
      );
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Google Sign-In gagal: $e'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 32,
          ),
          child: Column(
            children: [
              const SizedBox(height: 24),

              // Header
              const AuthHeader(
                title: 'Buat Akun',
                subtitle: 'Selamatkan makanan bersama BiteBeat',
              ),

              const SizedBox(height: 40),

              // Register Form
              const RegisterForm(),

              const SizedBox(height: 24),

              // Social Register
              AuthSocialSection(
                onGooglePressed: () =>
                    _signUpWithGoogle(context),
              ),

              const SizedBox(height: 24),

              // Login Navigation
              AuthSwitchText(
                question: 'Sudah punya akun?',
                actionText: 'Masuk',
                onTap: () {
                  Navigator.pushReplacementNamed(
                    context,
                    '/login',
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}