import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImagePrise extends StatefulWidget {
  const ImagePrise({super.key, required this.onPhotoSelectionnee});

  final void Function(File image) onPhotoSelectionnee;

  @override
  State<ImagePrise> createState() => _ImagePriseState();
}

class _ImagePriseState extends State<ImagePrise> {
  File? _photoSelectionnee;
  bool _chargement = false;

  Future<void> _prendrePhoto() async {
    if (_chargement) return;
    setState(() => _chargement = true);
    try {
      final photo = await ImagePicker().pickImage(
        source: ImageSource.camera,
        maxWidth: 1000,
        imageQuality: 85,
      );
      if (!mounted || photo == null) return;
      final fichier = File(photo.path);
      setState(() => _photoSelectionnee = fichier);
      widget.onPhotoSelectionnee(fichier);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Caméra indisponible. Veuillez réessayer.'),
        ),
      );
    } finally {
      if (mounted) setState(() => _chargement = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_chargement) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_photoSelectionnee == null) {
      return OutlinedButton.icon(
        onPressed: _prendrePhoto,
        icon: const Icon(Icons.camera_alt_outlined),
        label: const Text('Prendre une photo'),
      );
    }
    return Column(
      children: [
        GestureDetector(
          onTap: _prendrePhoto,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.file(
              _photoSelectionnee!,
              width: double.infinity,
              height: 200,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => const Text('Photo inaccessible'),
            ),
          ),
        ),
        TextButton.icon(
          onPressed: _prendrePhoto,
          icon: const Icon(Icons.refresh),
          label: const Text('Reprendre la photo'),
        ),
      ],
    );
  }
}
