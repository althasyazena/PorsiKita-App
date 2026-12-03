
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

      var snapshot = await userDoc.get();

      if (!snapshot.exists) {
        await userDoc.set({
          'uid': user.uid,
          'name': user.displayName ?? '',
          'email': user.email ?? '',
          'phone': user.phoneNumber ?? '',
          'createdAt': FieldValue.serverTimestamp(),
        });

        snapshot = await userDoc.get();
      }

      if (!context.mounted) return;

      final role = snapshot.data()?['role'];

      String destination;

      if (role == 'foodProvider') {
        destination = '/provider-home';
      } else if (role == 'foodReceiver') {
        destination = '/receiver-home';
      } else {
        destination = '/role-selection';
      }

      Navigator.pushReplacementNamed(context, destination);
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

              const AuthHeader(
                title: 'Buat Akun',
                subtitle: 'Selamatkan makanan bersama BiteBeat',
              ),

              const SizedBox(height: 40),

              const RegisterForm(),

              const SizedBox(height: 24),

              AuthSocialSection(
                onGooglePressed: () =>
                    _signUpWithGoogle(context),
              ),

              const SizedBox(height: 24),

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