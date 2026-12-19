# Tests manuels et captures à réaliser sur Android

Ces scénarios sont à vérifier après configuration de la clé Maps.
Aucune capture simulée n'est présentée comme une capture de l'application réelle.

| N° | Action | Résultat attendu | Capture proposée |
|---|---|---|---|
| 1 | Démarrer | Accueil vide et bouton + | accueil.png |
| 2 | Appuyer sur + | Formulaire avec nom, photo et GPS | formulaire.png |
| 3 | Enregistrer sans nom ni photo | Message demandant le nom | validation.png |
| 4 | Saisir un nom sans photo puis enregistrer | Message demandant une photo | — |
| 5 | Prendre une photo | Aperçu cliquable | photo.png |
| 6 | Activer le GPS puis demander la position | Carte, adresse ou coordonnées réelles | localisation.png |
| 7 | Enregistrer | Retour accueil, nouvel endroit en tête | liste.png |
| 8 | Ouvrir l'endroit | Détails et carte | details.png |
| 9 | Ajouter un autre endroit sans GPS | Enregistrement accepté et aucune carte dans ses détails | sans_gps.png |
| 10 | Rechercher par nom | La liste est filtrée | recherche.png |
| 11 | Appuyer sur supprimer puis annuler | Liste inchangée | — |
| 12 | Confirmer la suppression | Endroit supprimé, message de succès | suppression.png |
| 13 | Désactiver le GPS ou refuser l'autorisation | Message d'erreur, pas de position inventée | permission.png |
| 14 | Annuler une capture de photo | Formulaire conservé, photo antérieure inchangée | — |

## Avant la remise

- Exécuter flutter analyze et flutter test puis corriger les éventuels problèmes.
- Exécuter l'application sur un appareil Android.
- Enregistrer les captures réelles dans un dossier captures/ si souhaité.
- Exécuter flutter clean avant de compresser le code.
- Exclure android/local.properties et toutes les clés personnelles.
