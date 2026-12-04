
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/food_model.dart';
import '../repositories/food_repository.dart';

class FoodPreviewScreen extends StatefulWidget {
  final Uint8List imageBytes;
  final String name;
  final String category;
  final String description;
  final int portions;
  final TimeOfDay readyTime;
  final TimeOfDay deadline;
  final String location;

  const FoodPreviewScreen({
    super.key,
    required this.imageBytes,
    required this.name,
    required this.category,
    required this.description,
    required this.portions,
    required this.readyTime,
    required this.deadline,
    required this.location,
  });

  @override
  State<FoodPreviewScreen> createState() =>
      _FoodPreviewScreenState();
}

class _FoodPreviewScreenState extends State<FoodPreviewScreen> {
  bool _isLoading = false;

  Future<void> _postFood() async {
    if (_isLoading) return;

    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Silakan login terlebih dahulu.'),
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final food = FoodModel(
        id: '',
        providerId: user.uid,
        name: widget.name,
        category: widget.category,
        description: widget.description,
        portions: widget.portions,
        availablePortions: widget.portions,
        imageBytes: widget.imageBytes,
        location: widget.location,
        readyTime: widget.readyTime.format(context),
        deadline: widget.deadline.format(context),
        status: 'available',
        createdAt: DateTime.now(),
      );

      await FoodRepository().addFood(food);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Makanan berhasil diposting!'),
        ),
      );

      Navigator.popUntil(
        context,
        (route) => route.isFirst,
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal memposting makanan: $e'),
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
      appBar: AppBar(
        title: const Text(
          'Preview Makanan',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.memory(
                widget.imageBytes,
                width: double.infinity,
                height: 220,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),

            Text(
              widget.name,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),

            Text(
              widget.category,
              style: const TextStyle(
                color: Color(0xFF009900),
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 20),

            const Text(
              'Deskripsi',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 6),
            Text(widget.description),

            const SizedBox(height: 20),

            const Text(
              'Jumlah Porsi',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 6),
            Text('${widget.portions} porsi'),

            const SizedBox(height: 20),

            const Text(
              'Jadwal Pengambilan',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 6),
            Text('Siap diambil: ${widget.readyTime.format(context)}'),
            Text('Batas pengambilan: ${widget.deadline.format(context)}'),

            const SizedBox(height: 20),

            const Text(
              'Lokasi Pengambilan',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 6),
            Text(widget.location),

            const SizedBox(height: 32),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _postFood,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF009900),
                  foregroundColor: Colors.white,
                ),
                child: _isLoading
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Text('Posting Makanan'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}