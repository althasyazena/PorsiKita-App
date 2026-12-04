
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;

import 'food_preview_screen.dart';
import 'capture_food_screen.dart';
import '../widgets/upload/food_image_picker.dart';
import '../widgets/upload/food_category_dropdown.dart';
import '../widgets/upload/food_time_picker.dart';
import '../widgets/food_form_field.dart';

class UploadFoodScreen extends StatefulWidget {
  const UploadFoodScreen({super.key});

  @override
  State<UploadFoodScreen> createState() => _UploadFoodScreenState();
}

class _UploadFoodScreenState extends State<UploadFoodScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _portionController = TextEditingController();
  final _locationController = TextEditingController();

  File? _selectedImage;
  String? _selectedCategory;
  TimeOfDay? _readyTime;
  TimeOfDay? _deadline;

  Future<void> _openCamera() async {
    final File? image = await Navigator.push<File>(
      context,
      MaterialPageRoute(
        builder: (context) => const CaptureFoodScreen(),
      ),
    );

    if (!mounted) return;

    if (image != null) {
      setState(() {
        _selectedImage = image;
      });
    }
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: Color(0xFF263238),
        ),
      ),
    );
  }

  Future<void> _continue() async {
    if (!_formKey.currentState!.validate()) return;

    if (_selectedImage == null ||
        _selectedCategory == null ||
        _readyTime == null ||
        _deadline == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Lengkapi semua informasi makanan terlebih dahulu.',
          ),
        ),
      );
      return;
    }

    if (_deadline!.hour * 60 + _deadline!.minute <=
        _readyTime!.hour * 60 + _readyTime!.minute) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Batas pengambilan harus setelah waktu siap diambil.',
          ),
        ),
      );
      return;
    }

    try {
      final imageBytes = await _compressImage(_selectedImage!);

      if (!mounted) return;

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => FoodPreviewScreen(
            imageBytes: imageBytes,
            name: _nameController.text.trim(),
            category: _selectedCategory!,
            description: _descriptionController.text.trim(),
            portions: int.parse(_portionController.text.trim()),
            readyTime: _readyTime!,
            deadline: _deadline!,
            location: _locationController.text.trim(),
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal memproses foto: $e')),
      );
    }
  }

  Future<Uint8List> _compressImage(File file) async {
    final originalBytes = await file.readAsBytes();

    final decodedImage = img.decodeImage(originalBytes);

    if (decodedImage == null) {
      throw Exception('Gagal membaca gambar.');
    }

    final resizedImage = img.copyResize(
      decodedImage,
      width: 800,
    );

    final compressedBytes = img.encodeJpg(
      resizedImage,
      quality: 70,
    );

    return Uint8List.fromList(compressedBytes);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _portionController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Bagikan Makanan',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Yuk, bagikan makanan berlebihmu!',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF263238),
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Isi informasi makanan agar orang lain bisa mengambilnya.',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 28),

              _buildLabel('Foto Makanan'),
              FoodImagePicker(
                selectedImage: _selectedImage,
                onImageSelected: (image) {
                  setState(() {
                    _selectedImage = image;
                  });
                },
                onCameraTap: _openCamera,
              ),

              const SizedBox(height: 24),

              FoodFormField(
                label: 'Nama Makanan',
                hint: 'Contoh: Nasi Kotak Ayam',
                controller: _nameController,
                validator: (value) =>
                    value == null || value.trim().isEmpty
                        ? 'Nama makanan wajib diisi'
                        : null,
              ),

              const SizedBox(height: 20),

              _buildLabel('Kategori'),
              FoodCategoryDropdown(
                selectedCategory: _selectedCategory,
                onChanged: (value) {
                  setState(() {
                    _selectedCategory = value;
                  });
                },
              ),

              const SizedBox(height: 20),

              FoodFormField(
                label: 'Deskripsi Makanan',
                hint: 'Jelaskan isi makanan dan kondisinya...',
                controller: _descriptionController,
                maxLines: 4,
                validator: (value) =>
                    value == null || value.trim().isEmpty
                        ? 'Deskripsi wajib diisi'
                        : null,
              ),
              
              const SizedBox(height: 20),

              FoodFormField(
                label: 'Jumlah Porsi',
                hint: 'Contoh: 20',
                controller: _portionController,
                keyboardType: TextInputType.number,
                validator: (value) {
                  final portions = int.tryParse(value ?? '');
                  if (portions == null || portions <= 0) {
                    return 'Masukkan jumlah porsi yang valid';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 24),

              _buildLabel('Jadwal Pengambilan'),
              Row(
                children: [
                  FoodTimePicker(
                    title: 'Siap Diambil',
                    selectedTime: _readyTime,
                    onTimeSelected: (time) {
                      setState(() => _readyTime = time);
                    },
                  ),
                  const SizedBox(width: 12),
                  FoodTimePicker(
                    title: 'Batas Pengambilan',
                    selectedTime: _deadline,
                    onTimeSelected: (time) {
                      setState(() => _deadline = time);
                    },
                  ),
                ],
              ),

              const SizedBox(height: 24),

              FoodFormField(
                label: 'Lokasi Pengambilan',
                hint: 'Masukkan alamat lengkap pengambilan',
                controller: _locationController,
                maxLines: 2,
                validator: (value) =>
                    value == null || value.trim().isEmpty
                        ? 'Lokasi wajib diisi'
                        : null,
              ),

              const SizedBox(height: 32),

              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: _continue,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF009900),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'Lanjutkan',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}