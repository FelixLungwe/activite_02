import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../modele/endroit.dart';

class EndroitsNotifier extends Notifier<List<Endroit>> {
  @override
  List<Endroit> build() => [];

  void ajouterEndroit({
    required String nom,
    required File image,
    double? latitude,
    double? longitude,
    String? adresse,
  }) {
    final nomValide = nom.trim();
    if (nomValide.isEmpty) {
      throw ArgumentError('Le nom est obligatoire.');
    }
    if ((latitude == null) != (longitude == null)) {
      throw ArgumentError('Les deux coordonnées doivent être renseignées.');
    }
    final nouvelEndroit = Endroit(
      nom: nomValide,
      image: image,
      latitude: latitude,
      longitude: longitude,
      adresse: adresse,
    );
    state = [nouvelEndroit, ...state];
  }

  void supprimerEndroit(String id) {
    state = state.where((e) => e.id != id).toList();
  }
}

final endroitsProvider = NotifierProvider<EndroitsNotifier, List<Endroit>>(
  EndroitsNotifier.new,
);
