import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../modele/endroit.dart';

class EndroitsNotifier extends Notifier<List<Endroit>> {
  @override
  List<Endroit> build() {
    return [];
  }

  void ajouterEndroit(
    String nom,
    File image, {
    double? latitude,
    double? longitude,
    String? adresse,
  }) {
    final endroit = Endroit(
      nom: nom,
      image: image,
      latitude: latitude,
      longitude: longitude,
      adresse: adresse,
    );

    state = [endroit, ...state];
  }

  void supprimerEndroit(String id) {
    state = state.where((e) => e.id != id).toList();
  }
}

final endroitsProvider =
    NotifierProvider<EndroitsNotifier, List<Endroit>>(
  EndroitsNotifier.new,
);