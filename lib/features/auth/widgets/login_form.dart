
import 'package:flutter/material.dart';

import 'auth_text_field.dart';
import 'auth_button.dart';

class LoginForm extends StatefulWidget {
  final bool isLoading;
  final Function(String email, String password) onLoginPressed;

  const LoginForm({
    super.key,
    required this.isLoading,
    required this.onLoginPressed,
  });

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (!_formKey.currentState!.validate()) return;

    widget.onLoginPressed(
      _emailController.text.trim(),
      _passwordController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          AuthTextField(
            label: 'Email',
            hintText: '@gmail.com',
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
          ),

          const SizedBox(height: 28),

          AuthTextField(
            label: 'Password',
            hintText: 'Password',
            controller: _passwordController,
            isPassword: true,
          ),

          const SizedBox(height: 48),

          AuthButton(
            text: widget.isLoading ? 'Memproses...' : 'Masuk',
            onPressed: widget.isLoading ? () {} : _submitForm,
          ),
        ],
      ),
    );
  }
}