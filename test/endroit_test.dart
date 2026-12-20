import 'dart:io';

import 'package:activite2/modele/endroit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Deux endroits ont des UUID différents', () {
    final a = Endroit(nom: 'Gitega', image: File('a.jpg'));
    final b = Endroit(nom: 'Gitega', image: File('b.jpg'));
    expect(a.id, isNotEmpty);
    expect(a.id, isNot(b.id));
  });

  test('La localisation est facultative', () {
    final endroit = Endroit(nom: 'Musée', image: File('a.jpg'));
    expect(endroit.aLocalisation, isFalse);
  });

  test('La localisation nécessite les deux coordonnées', () {
    final endroit = Endroit(
      nom: 'Musée',
      image: File('a.jpg'),
      latitude: -3.43,
      longitude: 29.93,
      adresse: 'Gitega, Burundi',
    );
    expect(endroit.aLocalisation, isTrue);
    expect(endroit.adresse, 'Gitega, Burundi');
  });
}
