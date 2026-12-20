import 'dart:io';

import 'package:activite2/providers/endroits_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late ProviderContainer container;
  setUp(() => container = ProviderContainer());
  tearDown(() => container.dispose());

  test('La liste initiale est vide', () {
    expect(container.read(endroitsProvider), isEmpty);
  });

  test('Les nouveaux endroits sont ajoutés en tête', () {
    final notifier = container.read(endroitsProvider.notifier);
    notifier.ajouterEndroit(nom: 'Musée', image: File('a.jpg'));
    notifier.ajouterEndroit(nom: ' Parc ', image: File('b.jpg'));
    final endroits = container.read(endroitsProvider);
    expect(endroits.map((e) => e.nom), ['Parc', 'Musée']);
  });

  test('La suppression utilise uniquement l’identifiant', () {
    final notifier = container.read(endroitsProvider.notifier);
    notifier.ajouterEndroit(nom: 'Parc', image: File('a.jpg'));
    notifier.ajouterEndroit(nom: 'Parc', image: File('b.jpg'));
    final endroits = container.read(endroitsProvider);
    final id = endroits.first.id;
    final idRestant = endroits.last.id;
    notifier.supprimerEndroit(id);
    expect(container.read(endroitsProvider).single.id, idRestant);
  });

  test('Un nom vide ne modifie pas la liste', () {
    final notifier = container.read(endroitsProvider.notifier);
    expect(
      () => notifier.ajouterEndroit(nom: '  ', image: File('a.jpg')),
      throwsArgumentError,
    );
    expect(container.read(endroitsProvider), isEmpty);
  });

  test('Une coordonnée isolée est refusée', () {
    final notifier = container.read(endroitsProvider.notifier);
    expect(
      () => notifier.ajouterEndroit(
        nom: 'Parc',
        image: File('a.jpg'),
        latitude: -3.43,
      ),
      throwsArgumentError,
    );
    expect(container.read(endroitsProvider), isEmpty);
  });
}
