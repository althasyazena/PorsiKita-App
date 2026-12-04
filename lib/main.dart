import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'firebase_options.dart';
import 'core/theme/app_theme.dart';

import 'features/onboarding/screens/onboarding_screen.dart';
import 'features/auth/screens/register_screen.dart';
import 'features/auth/screens/login_screen.dart';
import 'features/auth/screens/role_selection_screen.dart';

import 'features/home/screens/provider_home_screen.dart';
import 'features/home/screens/receiver_home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PorsiKita',
      theme: AppTheme.lightTheme,

      home: const AuthGate(),

      routes: {
        '/register': (context) => const RegisterScreen(),
        '/login': (context) => const LoginScreen(),
        '/role-selection': (context) => const RoleSelectionScreen(),
        '/provider-home': (context) => const ProviderHomeScreen(),
        '/receiver-home': (context) => const ReceiverHomeScreen(),
      },
    );
  }
}

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  Future<Widget> _getInitialScreen(User user) async {
    final userDoc = await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .get();

    final role = userDoc.data()?['role'];

    if (role == 'foodProvider') {
      return const ProviderHomeScreen();
    }

    if (role == 'foodReceiver') {
      return const ReceiverHomeScreen();
    }

    return const RoleSelectionScreen();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, authSnapshot) {
        if (authSnapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(color: Color(0xFF009900)),
            ),
          );
        }

        final user = authSnapshot.data;

        if (user == null) {
          return const OnboardingScreen();
        }

        return FutureBuilder<Widget>(
          future: _getInitialScreen(user),
          builder: (context, screenSnapshot) {
            if (screenSnapshot.connectionState == ConnectionState.waiting) {
              return const Scaffold(
                body: Center(
                  child: CircularProgressIndicator(color: Color(0xFF009900)),
                ),
              );
            }

            if (screenSnapshot.hasError) {
              return Scaffold(
                body: Center(
                  child: Text(
                    'Gagal memuat akun: ${screenSnapshot.error}',
                    textAlign: TextAlign.center,
                  ),
                ),
              );
            }

            return screenSnapshot.data ?? const OnboardingScreen();
          },
        );
      },
    );
  }
}