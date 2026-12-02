
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../widgets/auth_header.dart';
import '../widgets/auth_switch_text.dart';
import '../widgets/auth_social_section.dart';
import '../widgets/login_form.dart';
import '../repositories/auth_repository.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isLoading = false;

  // Email Login
  Future<void> _signInWithEmail(
    String email,
    String password,
  ) async {
    setState(() => _isLoading = true);

    try {
      await AuthRepository().signInWithEmail(
        email: email,
        password: password,
      );

      if (!mounted) return;

      Navigator.pushReplacementNamed(
        context,
        '/role-selection',
      );
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.message ?? 'Login gagal.'),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Terjadi kesalahan: $e')),
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  // Google Login
  Future<void> _signInWithGoogle() async {
    setState(() => _isLoading = true);

    try {
      final userCredential =
          await AuthRepository().signInWithGoogle();

      final user = userCredential.user!;

      final userDoc = FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid);

      final snapshot = await userDoc.get();

      if (!snapshot.exists) {
        await userDoc.set({
          'uid': user.uid,
          'name': user.displayName ?? '',
          'email': user.email ?? '',
          'phone': user.phoneNumber ?? '',
          'createdAt': FieldValue.serverTimestamp(),
        });
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            snapshot.exists
                ? 'Berhasil masuk dengan Google!'
                : 'Akun Google berhasil dibuat!',
          ),
        ),
      );

      Navigator.pushReplacementNamed(
        context,
        '/role-selection',
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Google Sign-In gagal: $e'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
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
                title: 'Masuk akun',
                subtitle: 'Selamatkan makanan bersama BiteBeat',
              ),

              const SizedBox(height: 64),

              // Login Form
              LoginForm(
                isLoading: _isLoading,
                onLoginPressed: _signInWithEmail,
              ),

              const SizedBox(height: 32),

              // Social Login
              AuthSocialSection(
                onGooglePressed: _signInWithGoogle,
              ),

              const SizedBox(height: 32),

              // Register Navigation
              AuthSwitchText(
                question: 'Belum punya akun?',
                actionText: 'Daftar',
                onTap: () {
                  Navigator.pushReplacementNamed(
                    context,
                    '/register',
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