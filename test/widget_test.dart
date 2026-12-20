import 'package:activite2/main.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';

void main() {
  testWidgets('Accueil vide et navigation vers le formulaire', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: MonApplication()));
    expect(find.text('Aucun endroit favori pour le moment.'), findsOneWidget);
    await tester.tap(find.byTooltip('Ajouter un endroit'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Ajout d'), findsOneWidget);
    expect(find.text('Prendre une photo'), findsOneWidget);
    expect(find.text('Obtenir ma localisation'), findsOneWidget);
  });

  testWidgets('Une recherche vide de résultats affiche un message', (
    tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: MonApplication()));
    await tester.enterText(find.byType(TextField), 'inconnu');
    await tester.pump();
    expect(find.text('Aucun résultat.'), findsOneWidget);
  });
}
