import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/endroits_provider.dart';
import '../widgets/image_prise.dart';
import '../widgets/localisation_prise.dart';

class AjoutEndroit extends ConsumerStatefulWidget {
  const AjoutEndroit({super.key});

  @override
  ConsumerState<AjoutEndroit> createState() {
    return _AjoutEndroitState();
  }
}

class _AjoutEndroitState extends ConsumerState<AjoutEndroit> {
  final _nomController = TextEditingController();

  File? _imageSelectionnee;

  double? _latitude;
  double? _longitude;
  String? _adresse;

  @override
  void dispose() {
    _nomController.dispose();
    super.dispose();
  }

  void _surPhotoSelectionnee(File image) {
    setState(() {
      _imageSelectionnee = image;
    });
  }

  void _surLocalisationSelectionnee(
    double latitude,
    double longitude,
    String adresse,
  ) {
    setState(() {
      _latitude = latitude;
      _longitude = longitude;
      _adresse = adresse;
    });
  }

  void _enregistrerEndroit() {
    final nom = _nomController.text.trim();

    if (nom.isEmpty || _imageSelectionnee == null) {
      return;
    }

    ref
        .read(endroitsProvider.notifier)
        .ajouterEndroit(
          nom,
          _imageSelectionnee!,
          latitude: _latitude,
          longitude: _longitude,
          adresse: _adresse,
        );

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ajout d’un nouvel endroit')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              controller: _nomController,
              decoration: const InputDecoration(labelText: 'Nom de l’endroit'),
            ),
            const SizedBox(height: 16),

            ImagePrise(onPhotoSelectionnee: _surPhotoSelectionnee),

            const SizedBox(height: 16),

            LocalisationPrise(
              onLocalisationSelectionnee: _surLocalisationSelectionnee,
            ),

            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: _enregistrerEndroit,
              icon: const Icon(Icons.save),
              label: const Text('Enregistrer l’endroit'),
            ),
          ],
        ),
      ),
    );
  }
}
