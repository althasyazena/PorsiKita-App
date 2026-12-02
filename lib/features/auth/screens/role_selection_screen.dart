import 'package:flutter/material.dart';

import '../repositories/auth_repository.dart';
import '../widgets/role_card.dart';
import '../widgets/role_header.dart';
import '../widgets/role_selection_content.dart';
import '../widgets/role_continue_button.dart';

class RoleSelectionScreen extends StatefulWidget {
  final ValueChanged<UserRole>? onContinue;

  const RoleSelectionScreen({super.key, this.onContinue});

  @override
  State<RoleSelectionScreen> createState() => _RoleSelectionScreenState();
}

class _RoleSelectionScreenState extends State<RoleSelectionScreen> {
  UserRole selectedRole = UserRole.foodReceiver;
  bool _isSaving = false;

  void _selectRole(UserRole role) {
    setState(() {
      selectedRole = role;
    });
  }

  Future<void> _continue() async {
    if (_isSaving) return;

    setState(() {
      _isSaving = true;
    });

    try {
      await AuthRepository().saveUserRole(selectedRole.name);

      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Role berhasil disimpan!')));

      widget.onContinue?.call(selectedRole);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Gagal menyimpan role: $e')));
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
          child: Column(
            children: [
              const RoleHeader(),

              RoleSelectionContent(
                selectedRole: selectedRole,
                onRoleSelected: _selectRole,
              ),

              const SizedBox(height: 32),

              RoleContinueButton(
                selectedRole: selectedRole,
                onPressed: _continue,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
