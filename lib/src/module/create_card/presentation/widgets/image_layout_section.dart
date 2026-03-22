import 'dart:io'; 

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart'; 

class ImageLayoutSection extends StatefulWidget {
  const ImageLayoutSection({super.key});

  @override
  State<ImageLayoutSection> createState() => _ImageLayoutSectionState();
}

class _ImageLayoutSectionState extends State<ImageLayoutSection> {
  final ImagePicker _picker = ImagePicker();
  File? _image; 

  Future<void> _pickImage() async {
    final XFile? selectedImage = await _picker.pickImage(
      source: ImageSource.gallery, 
      maxWidth: 1080,
      maxHeight: 1080,
    );

    if (selectedImage != null) {
      setState(() {
        _image = File(selectedImage.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Images & layout', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        
        Container(
          height: 150,
          width: double.infinity,
          decoration: BoxDecoration(
            color: const Color(0xFF333639),
            borderRadius: BorderRadius.circular(12),
            image: _image != null 
              ? DecorationImage(image: FileImage(_image!), fit: BoxFit.cover)
              : null,
          ),
          child: _image == null 
            ? const Center(child: Icon(Icons.image, color: Colors.white54, size: 50))
            : null,
        ),
        
        const SizedBox(height: 16),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _buildImageButton(Icons.add, 'Profile picture', _pickImage),
              _buildImageButton(Icons.add, 'Company logo', _pickImage),
              _buildImageButton(Icons.add, 'Cover photo', _pickImage),
            ],
          ),
        ),
        const SizedBox(height: 12),
        
        OutlinedButton(
          onPressed: _pickImage, 
          style: OutlinedButton.styleFrom(
            minimumSize: const Size(double.infinity, 48),
            side: const BorderSide(color: Colors.black12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          child: const Text('Change image layout', style: TextStyle(color: Colors.black)),
        ),
      ],
    );
  }


  Widget _buildImageButton(IconData icon, String label, VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      child: ActionChip(
        onPressed: onTap, 
        avatar: Icon(icon, size: 18, color: Colors.redAccent),
        label: Text(label),
        backgroundColor: const Color(0xFFF5F5F5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }
}